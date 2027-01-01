import RowTotal
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
def radical (F:Type*) [Field F] (n:ℕ) : Submodule F (M F n) :=
  specht F n ⊓ (pairForm F n).orthogonal (specht F n)
theorem radical_affine {n:ℕ} (hn:3≤n) (z:M F n) :
    z∈radical F n ↔ (∃ u:Fin n→F,∃ eta:F,z=affinePair u eta ∧
      (∀ i,((n:F)-2)*u i+(∑ j,u j)+((n:F)-1)*eta=0) ∧
      ((n:F)-1)*(∑ j,u j)+(n.choose 2:F)*eta=0) := by
  unfold radical
  rw [Submodule.mem_inf,specht_constraints hn,orthogonal_iff_affinePair hn]
  constructor
  · rintro ⟨⟨hr,ht⟩,u,eta,rfl⟩
    refine ⟨u,eta,rfl,?_,?_⟩
    · intro i
      rw [← row_affine (by omega)]
      exact hr i
    · rw [← total_affine (by omega)]
      exact ht
  · rintro ⟨u,eta,rfl,hr,ht⟩
    exact ⟨⟨fun i=>by rw [row_affine (by omega)]; exact hr i,by rw [total_affine (by omega)]; exact ht⟩,u,eta,rfl⟩
theorem affinePair_const {n:ℕ} (c eta:F) (h:2*c+eta=0) :
    affinePair (fun _:Fin n=>c) eta=0 := by
  ext e
  obtain ⟨i,j,hij,rfl⟩:=edge_rep e
  rw [affinePair_edge]
  change c+c+eta=0
  linear_combination h
theorem const_from_rows {n:ℕ} (hn:1≤n) (u:Fin n→F) (eta:F) (h2:(n:F)-2≠0)
    (hr:∀ i,((n:F)-2)*u i+(∑ j,u j)+((n:F)-1)*eta=0) :
    ∃ c:F,u=(fun _=>c) := by
  let i0:Fin n:=⟨0,by omega⟩
  refine ⟨u i0,?_⟩
  funext i
  have H : (n:F)-2 ≠0 := h2
  have H' : ((n:F)-2)*(u i-u i0)=0 := by linear_combination hr i-hr i0
  exact sub_eq_zero.mp ((mul_eq_zero.mp H').resolve_left H)
theorem radical_good_odd {n:ℕ} (hn:3≤n) (h1:(n:F)≠1) (h2:(n:F)≠2) : radical F n=⊥ := by
  apply (Submodule.eq_bot_iff _).mpr
  intro z hz
  obtain ⟨u,eta,rfl,hr,_⟩:=(radical_affine hn z).mp hz
  obtain ⟨c,rfl⟩:=const_from_rows (by omega) u eta (sub_ne_zero.mpr h2) hr
  have H:=hr ⟨0,by omega⟩
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at H
  have Hp : ((n:F)-1)*(2*c+eta)=0 := by linear_combination H
  exact affinePair_const c eta ((mul_eq_zero.mp Hp).resolve_left (sub_ne_zero.mpr h1))
def plusminus {n:ℕ} (a b:Fin n) : Fin n→F := fun i=>if i=a then 1 else if i=b then -1 else 0
theorem plusminus_sum {n:ℕ} {a b:Fin n} (hab:a≠b) : ∑ i,plusminus (F:=F) a b i=0 := by
  have H: ∀ i:Fin n,plusminus (F:=F) a b i=(if i=a then 1 else 0)+(if i=b then -1 else 0) := by
    intro i
    by_cases ha:i=a <;> by_cases hb:i=b
    · exact False.elim (hab (ha.symm.trans hb))
    · simp [plusminus,ha,hab]
    · simp [plusminus,hb,hab.symm]
    · simp [plusminus,ha,hb]
  simp_rw [H,Finset.sum_add_distrib,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  ring
theorem radical_bad_two {n:ℕ} (hn:3≤n) (h2:(n:F)=2) : radical F n≠⊥ := by
  let a:Fin n:=⟨0,by omega⟩
  let b:Fin n:=⟨1,by omega⟩
  let c:Fin n:=⟨2,by omega⟩
  have hab:a≠b:=by intro h; have H:=congrArg Fin.val h; simp [a,b] at H
  have hac:a≠c:=by intro h; have H:=congrArg Fin.val h; simp [a,c] at H
  have hbc:b≠c:=by intro h; have H:=congrArg Fin.val h; simp [b,c] at H
  let u:Fin n→F:=plusminus a b
  have hsum:∑ i,u i=0 := plusminus_sum hab
  let z:=affinePair u 0
  have hz:z∈radical F n := (radical_affine hn z).mpr ⟨u,0,rfl,by intro i; simp [h2,hsum],by simp [hsum]⟩
  intro h
  have hzero:z=0 := by rwa [h,Submodule.mem_bot] at hz
  have H:=congrFun hzero (edge a c hac)
  change affinePair u 0 (edge a c hac)=0 at H
  rw [affinePair_edge] at H
  simp [u,plusminus,hac.symm,hbc.symm] at H
theorem radical_bad_ones {n:ℕ} (hn:3≤n) (h1:(n:F)=1) (hchoose:(n.choose 2:F)=0) : radical F n≠⊥ := by
  let z:M F n:=affinePair (fun _=>0) 1
  have hz:z∈radical F n := (radical_affine hn z).mpr ⟨fun _=>0,1,rfl,by intro i; simp [h1],by simp [hchoose]⟩
  intro h
  have hzero:z=0 := by rwa [h,Submodule.mem_bot] at hz
  let a:Fin n:=⟨0,by omega⟩
  let b:Fin n:=⟨1,by omega⟩
  have hab:a≠b:=by intro h; have H:=congrArg Fin.val h; simp [a,b] at H
  have H:=congrFun hzero (edge a b hab)
  change affinePair (fun _:Fin n=>0) 1 (edge a b hab)=0 at H
  rw [affinePair_edge] at H
  simp at H
theorem radical_odd_criterion {n:ℕ} (hn:3≤n) (hchar:(2:F)≠0) :
    radical F n=⊥ ↔ (n:F)≠1∧(n:F)≠2 := by
  constructor
  · intro h
    constructor
    · intro h1
      letI : NeZero (2:F) := ⟨hchar⟩
      have hc : (n.choose 2:F)=0 := by
        rw [Nat.cast_choose_two,h1]
        norm_num
      exact radical_bad_ones hn h1 hc h
    · intro h2
      exact radical_bad_two hn h2 h
  · intro ⟨h1,h2⟩
    exact radical_good_odd hn h1 h2
end
end H80

#print axioms H80.radical
#print axioms H80.radical_affine
#print axioms H80.affinePair_const
#print axioms H80.const_from_rows
#print axioms H80.radical_good_odd
#print axioms H80.plusminus
#print axioms H80.plusminus_sum
#print axioms H80.radical_bad_two
#print axioms H80.radical_bad_ones
#print axioms H80.radical_odd_criterion
