import DivisorReflection
open scoped Topology
open Finset Filter
namespace ErdosHall
noncomputable section
def HasIsolatedPrime (n : ℕ):Prop :=
  ∃ A p B : ℕ,n=A*p*B ∧ 0 < A ∧ 3 ≤ A.divisors.card ∧ p.Prime ∧ 0 < B ∧ A^3 < p ∧
    (∀ q : ℕ,q.Prime → q∣B → p^3 < q)
def HasCloseTriple (n : ℕ) (ε:ℝ):Prop :=
  ∃ k i : ℕ,divisorCount n=k+1 ∧ 4 ≤ k ∧ 2 ≤ i ∧ i+2 ≤ k ∧
    logDivisor n (i+1)-logDivisor n (i-1) < ε
def Separable (n : ℕ):Prop := ∃ m : ℕ,0 < m ∧ ConsecutiveInterlock m n
theorem separable_union_bound_set (n K : ℕ) (h : Separable n) :
    ¬HasIsolatedPrime n ∨ ¬HasCloseTriple n (Real.log (1+1/(K : ℝ))) ∨ K < n.minFac := by
  by_contra! H
  obtain ⟨⟨A,p,B,rfl,hA,hc,hp,hB,hsep,hlarge⟩,⟨k,i,hCount,hk,hi,hik,hclose⟩,hMin⟩ := H
  obtain ⟨m,hm,hcon⟩ := h
  exact isolated_and_close_triple_nonseparable A p B K k i hA hc hp hB hsep hlarge hCount hk hi hik hMin hclose m hm
    ((interlock_iff_consecutive m (A*p*B)).2 hcon)
def density (P : ℕ → Prop) (N : ℕ):ℝ := by
  classical
  exact ((Ioc 0 N).filter P).card/(N : ℝ)
theorem density_nonneg (P : ℕ → Prop) (N : ℕ):0 ≤ density P N := by unfold density; positivity
theorem density_mono (P Q : ℕ → Prop) (h:∀ n,P n → Q n) (N : ℕ):
    density P N ≤ density Q N := by
  classical
  unfold density
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast card_le_card (fun n hn=>mem_filter.2 ⟨(mem_filter.1 hn).1,h n (mem_filter.1 hn).2⟩)
theorem density_or (P Q : ℕ → Prop) (N : ℕ):
    density (fun n=>P n∨Q n) N ≤ density P N+density Q N := by
  classical
  unfold density
  rw [←add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  have H : (Ioc 0 N).filter (fun n=>P n∨Q n)=((Ioc 0 N).filter P)∪((Ioc 0 N).filter Q) := by ext n; simp; tauto
  have he : (((Ioc 0 N).filter (fun n=>P n∨Q n)).card : ℝ) ≤ 
      (((Ioc 0 N).filter P).card : ℝ)+(((Ioc 0 N).filter Q).card : ℝ) := by
    rw [H]
    exact_mod_cast card_union_le _ _
  convert he using 1
  congr 1
  apply congrArg Finset.card
  ext n
  simp
theorem density_upper (K N : ℕ) :
    density Separable N ≤ density (fun n=>¬HasIsolatedPrime n) N+
      density (fun n=>¬HasCloseTriple n (Real.log (1+1/(K : ℝ)))) N+
      density (fun n=>K < n.minFac) N := by
  calc
    _ ≤ density (fun n=>¬HasIsolatedPrime n∨¬HasCloseTriple n (Real.log (1+1/(K : ℝ)))∨K < n.minFac) N :=
      density_mono _ _ (fun n h=>separable_union_bound_set n K h) N
    _ ≤ _ := by
      have H:=density_or (fun n=>¬HasIsolatedPrime n) (fun n=>¬HasCloseTriple n (Real.log (1+1/(K : ℝ)))∨K < n.minFac) N
      have H':=density_or (fun n=>¬HasCloseTriple n (Real.log (1+1/(K : ℝ)))) (fun n=>K < n.minFac) N
      linarith
theorem density_zero_from_concentration_and_isolation
    (hIso : Tendsto (density (fun n=>¬HasIsolatedPrime n)) atTop (𝓝 0))
    (hConc:∀ ε:ℝ,0 < ε → Tendsto (density (fun n=>¬HasCloseTriple n ε)) atTop (𝓝 0))
    (hPrimeFree:∀ ε:ℝ,0 < ε → ∃ K : ℕ,0 < K ∧ ∀ᶠ N in atTop,density (fun n=>K < n.minFac) N < ε) :
    Tendsto (density Separable) atTop (𝓝 0) := by
  apply Metric.tendsto_atTop.2
  intro ε hε
  obtain ⟨K,hK,hTail⟩ := hPrimeFree (ε/3) (by positivity)
  have hK' : 0 < (K : ℝ) := by exact_mod_cast hK
  have hlog : 0 < Real.log (1+1/(K : ℝ)) := Real.log_pos (by linarith [one_div_pos.2 hK'])
  have hε3 : 0 < ε/3 := by linarith
  have hIso' : ∀ᶠ N in atTop,density (fun n=>¬HasIsolatedPrime n) N < ε/3 := hIso.eventually (gt_mem_nhds hε3)
  have hConc' : ∀ᶠ N in atTop,density (fun n=>¬HasCloseTriple n (Real.log (1+1/(K : ℝ)))) N < ε/3 :=
    (hConc _ hlog).eventually (gt_mem_nhds hε3)
  have H : ∀ᶠ N in atTop,dist (density Separable N) 0 < ε := by
    filter_upwards [hTail,hIso',hConc'] with N h1 h2 h3
    rw [Real.dist_eq,sub_zero,abs_of_nonneg (density_nonneg Separable N)]
    linarith [density_upper K N]
  exact eventually_atTop.1 H
def HasDenseInteriorBlock (n M : ℕ) : Prop :=
  ∃ k u : ℕ, divisorCount n=k+1 ∧ 4 ≤ k ∧ 1 ≤ u ∧ u+2*M+1 ≤ k ∧
    logDivisor n (u+2*M)-logDivisor n u ≤ 1
theorem dense_interior_block_gives_close_triple (n M : ℕ) (ε : ℝ)
    (h : HasDenseInteriorBlock n M) (hMe : 1 < (M : ℝ)*ε) :
    HasCloseTriple n ε := by
  obtain ⟨k,u,hcount,hk,hu,huk,hwidth⟩ := h
  by_contra! H
  have Hstep : ∀ j : ℕ,j ≤ M → (j : ℝ)*ε ≤ logDivisor n (u+2*j)-logDivisor n u := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      intro hj
      have hj' : j ≤ M := by omega
      have Hprev := ih hj'
      have Hspan : ε ≤ logDivisor n (u+2*j+2)-logDivisor n (u+2*j) := by
        by_contra! HH
        apply H
        refine ⟨k,u+2*j+1,hcount,hk,by omega,by omega,?_⟩
        simpa [show u+2*j+1+1=u+2*j+2 by omega,show u+2*j+1-1=u+2*j by omega] using HH
      rw [Nat.cast_succ]
      have he : u+2*(j+1)=u+2*j+2 := by omega
      rw [he]
      linarith
  exact (not_lt_of_ge (Hstep M le_rfl |>.trans hwidth)) hMe
theorem concentration_from_dense_blocks (h : ∀ M : ℕ,
    Tendsto (density (fun n=>¬HasDenseInteriorBlock n M)) atTop (𝓝 0)) :
    ∀ ε : ℝ,0 < ε → Tendsto (density (fun n=>¬HasCloseTriple n ε)) atTop (𝓝 0) := by
  intro ε hε
  obtain ⟨M,hM⟩ := exists_nat_gt (1/ε)
  have HM : 1 < (M : ℝ)*ε := (div_lt_iff₀ hε).1 hM
  have H : ∀ n,¬HasCloseTriple n ε → ¬HasDenseInteriorBlock n M :=
    fun n hn hblock=>hn (dense_interior_block_gives_close_triple n M ε hblock HM)
  exact squeeze_zero' (Filter.Eventually.of_forall fun N=>density_nonneg _ N)
    (Filter.Eventually.of_forall fun N=>density_mono _ _ H N) (h M)
def ConcentrationAtLeast (n H : ℕ) : Prop :=
  ∃ t : ℝ, H ≤ (n.divisors.filter (fun (d:ℕ)=>t ≤ Real.log (d : ℝ) ∧ Real.log (d : ℝ) ≤ t+1)).card
theorem concentration_gives_dense_block (n M : ℕ) (h : ConcentrationAtLeast n (2*M+5)) :
    HasDenseInteriorBlock n M := by
  classical
  obtain ⟨t,ht⟩ := h
  let S := (range (divisorCount n)).filter (fun i=>t ≤ logDivisor n i ∧ logDivisor n i ≤ t+1)
  have hImage : n.divisors.filter (fun (d:ℕ)=>t ≤ Real.log (d : ℝ)∧Real.log (d : ℝ) ≤ t+1)
      = S.image (divisorAt n) := by
    ext d
    constructor
    · intro hd
      obtain ⟨i,hi,he⟩ := divisorAt_surjective n d (mem_filter.1 hd).1
      refine mem_image.2 ⟨i,mem_filter.2 ⟨mem_range.2 hi,?_⟩,he⟩
      simpa [logDivisor,he] using (mem_filter.1 hd).2
    · intro hd
      obtain ⟨i,hi,rfl⟩ := mem_image.1 hd
      exact mem_filter.2 ⟨divisorAt_mem n i (mem_range.1 (mem_filter.1 hi).1),(mem_filter.1 hi).2⟩
  have hS : 2*M+5 ≤ S.card := by rw [hImage] at ht; exact ht.trans card_image_le
  have hs : S.Nonempty := card_pos.1 (by omega)
  let a := S.min' hs
  let b := S.max' hs
  have ha : a∈S := min'_mem _ _
  have hb : b∈S := max'_mem _ _
  have hSsub : S⊆Icc a b := by
    intro i hi
    exact mem_Icc.2 ⟨min'_le _ _ hi,le_max' _ _ hi⟩
  have hlen : 2*M+5 ≤ b+1-a := by
    have H := card_le_card hSsub
    rw [Nat.card_Icc] at H
    omega
  let k := divisorCount n-1
  let u := max 1 a
  have hbnd : b < divisorCount n := mem_range.1 (mem_filter.1 hb).1
  have hab : a ≤ u := le_max_right _ _
  have hu : 1 ≤ u := le_max_left _ _
  have hub : u+2*M ≤ b := by dsimp[u] at *; omega
  have huk : u+2*M+1 ≤ k := by dsimp[u,k] at *; omega
  have hk : 4 ≤ k := by dsimp[k] at *; omega
  have hc : divisorCount n=k+1 := by dsimp[k]; omega
  have hlogMono : ∀ i j : ℕ,i ≤ j → j < divisorCount n → logDivisor n i ≤ logDivisor n j := by
    intro i j hij hj
    rcases lt_or_eq_of_le hij with H|H
    · exact (logDivisor_strict n i j H hj).le
    · simp [H]
  refine ⟨k,u,hc,hk,hu,huk,?_⟩
  have H1 := hlogMono a u hab (by omega)
  have H2 := hlogMono (u+2*M) b hub hbnd
  linarith [(mem_filter.1 ha).2.1,(mem_filter.1 hb).2.2]
theorem close_triples_from_concentration (h : ∀ H : ℕ,
    Tendsto (density (fun n=>¬ConcentrationAtLeast n H)) atTop (𝓝 0)) :
    ∀ ε:ℝ,0 < ε → Tendsto (density (fun n=>¬HasCloseTriple n ε)) atTop (𝓝 0) := by
  apply concentration_from_dense_blocks
  intro M
  have H : ∀ n : ℕ,¬HasDenseInteriorBlock n M → ¬ConcentrationAtLeast n (2*M+5) := by
    intro n hn hc
    by_cases h0 : n=0
    · subst n
      obtain ⟨t,ht⟩ := hc
      simp at ht
    · exact hn (concentration_gives_dense_block n M hc)
  exact squeeze_zero' (Filter.Eventually.of_forall fun N=>density_nonneg _ N)
    (Filter.Eventually.of_forall fun N=>density_mono _ _ H N) (h (2*M+5))
theorem density_zero_from_FGK_and_isolation
    (hIso : Tendsto (density (fun n=>¬HasIsolatedPrime n)) atTop (𝓝 0))
    (hFGK:∀ H : ℕ,Tendsto (density (fun n=>¬ConcentrationAtLeast n H)) atTop (𝓝 0))
    (hPrimeFree:∀ ε:ℝ,0 < ε → ∃ K : ℕ,0 < K ∧ ∀ᶠ N in atTop,density (fun n=>K < n.minFac) N < ε) :
    Tendsto (density Separable) atTop (𝓝 0) :=
  density_zero_from_concentration_and_isolation hIso (close_triples_from_concentration hFGK) hPrimeFree
end
end ErdosHall

#print axioms ErdosHall.HasIsolatedPrime
#print axioms ErdosHall.HasCloseTriple
#print axioms ErdosHall.Separable
#print axioms ErdosHall.separable_union_bound_set
#print axioms ErdosHall.density
#print axioms ErdosHall.density_nonneg
#print axioms ErdosHall.density_mono
#print axioms ErdosHall.density_or
#print axioms ErdosHall.density_upper
#print axioms ErdosHall.density_zero_from_concentration_and_isolation
#print axioms ErdosHall.HasDenseInteriorBlock
#print axioms ErdosHall.dense_interior_block_gives_close_triple
#print axioms ErdosHall.concentration_from_dense_blocks
#print axioms ErdosHall.ConcentrationAtLeast
#print axioms ErdosHall.concentration_gives_dense_block
#print axioms ErdosHall.close_triples_from_concentration
#print axioms ErdosHall.density_zero_from_FGK_and_isolation
