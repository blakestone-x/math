import FiniteClassification
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
variable {ι : Type*}

def NoThree (a : ι→V) : Prop :=
  ∀ i j k,i≠j→i≠k→j≠k→a k∉plane (a i) (a j)

theorem pairing_unique (a : ι→V) (h3:NoThree a) (b : V) (hb:∀ i,b∉line (a i))
    (i j k : ι) (hj:b∈plane (a i) (a j)) (hk:b∈plane (a i) (a k)) : j=k := by
  have hij : i≠j := by
    rintro rfl
    exact hb i (by simpa using hj)
  have hik : i≠k := by
    rintro rfl
    exact hb i (by simpa using hk)
  have he := plane_eq_of_mem_not_line _ _ _ hj (hb i)
  have he' := plane_eq_of_mem_not_line _ _ _ hk (hb i)
  by_contra hjk
  apply h3 i j k hij hik hjk
  rw [← he,he']
  exact mem_plane_right _ _

theorem new_candidate_pairing (a : ι→V) (h3:NoThree a) (b : V)
    (hb:∀ i,b∉line (a i)) (hc:∀i,∃j,b∈plane (a i) (a j)) :
    ∃ f : ι→ι,Function.Involutive f ∧ (∀ i,f i≠i) ∧ (∀ i,b∈plane (a i) (a (f i))) := by
  classical
  choose f hf using hc
  have hfixed (i : ι) : f i≠i := by
    intro he
    have h:=hf i
    rw [he] at h
    change b∈line (a i) ⊔ line (a i) at h
    rw [sup_idem] at h
    exact hb i h
  refine ⟨f,?_,hfixed,hf⟩
  intro i
  apply pairing_unique a h3 b hb (f i) (f (f i)) i (hf (f i))
  simpa [plane,sup_comm] using hf i

theorem even_card_involutive {ι : Type*} [Fintype ι] (f : ι→ι)
    (hi:Function.Involutive f) (hf:∀i,f i≠i) : Even (Fintype.card ι) := by
  classical
  have h (s : Finset ι) : (∀ i∈s,f i∈s)→Even s.card := by
    induction s using Finset.strongInductionOn with
    | _ s ih=>
      intro hstable
      by_cases hs:s.Nonempty
      · obtain ⟨i,hi'⟩:=hs
        have hfi:=hstable i hi'
        let t:Finset ι:=(s.erase i).erase (f i)
        have hmem : f i∈s.erase i:=Finset.mem_erase.mpr ⟨hf i,hfi⟩
        have hsub : t⊂s := (Finset.erase_subset _ _).trans_ssubset (Finset.erase_ssubset hi')
        have ht : ∀ j∈t,f j∈t := by
          intro j hj
          obtain ⟨hjne,hj'⟩:=Finset.mem_erase.mp hj
          obtain ⟨hjne',hjs⟩:=Finset.mem_erase.mp hj'
          have hn1 : f j≠f i:=fun he=>hjne' (hi.injective he)
          have hn2 : f j≠i:=fun he=>hjne (by rw [← he,hi j])
          exact Finset.mem_erase.mpr ⟨hn1,Finset.mem_erase.mpr ⟨hn2,hstable j hjs⟩⟩
        obtain ⟨k,hk⟩:=ih t hsub ht
        refine ⟨k+1,?_⟩
        have hcard : t.card+2=s.card := by
          change ((s.erase i).erase (f i)).card+2=s.card
          rw [Finset.card_erase_of_mem hmem,Finset.card_erase_of_mem hi']
          have hpos:=Finset.card_pos.mpr ⟨f i,hmem⟩
          rw [Finset.card_erase_of_mem hi'] at hpos
          omega
        omega
      · have hzero : s=∅ := Finset.not_nonempty_iff_eq_empty.mp hs
        simp [hzero]
  simpa using h Finset.univ (by simp)

theorem odd_no_new_candidate [Fintype ι] (a : ι→V) (h3:NoThree a)
    (ho:Odd (Fintype.card ι)) (b : V) (hc:∀i,∃j,b∈plane (a i) (a j)) :
    ∃i,b∈line (a i) := by
  classical
  by_contra! hb
  obtain ⟨f,hi,hf,_⟩:=new_candidate_pairing a h3 b hb hc
  have he:=even_card_involutive f hi hf
  exact (Nat.not_even_iff_odd.mpr ho) he

theorem odd_positive_generator_rigidity {κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (hs:∀ k,0≤s k)
    (h3:NoThree a) (ho:Odd (Fintype.card ι))
    (he:∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f)
    (k : κ) (hk:0<s k) :
    ∃ i,b k∈line (a i) := by
  apply odd_no_new_candidate a h3 ho (b k)
  intro i
  exact support_equator_candidate a b w s hs i k hk (he i)

end ZCap
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
variable {ι : Type*} [Fintype ι]

def DistinctLines (a : ι→V) : Prop := ∀ i j,i≠j→a j∉line (a i)

theorem isolated_coeff {a : ι→V} (h3:NoThree a) (w : ι→ℝ)
    (i j : ι) (hij:i≠j) (f : Module.Dual ℝ V) (hf:f (a i)=0) :
    planeCoeff a w (plane (a i) (a j)) f=w j*|f (a j)| := by
  classical
  unfold planeCoeff
  rw [← Finset.sum_erase_add Finset.univ _ (Finset.mem_univ j)]
  rw [if_pos (mem_plane_right _ _)]
  have hz : (∑ k∈Finset.univ.erase j,if a k∈plane (a i) (a j) then w k*|f (a k)| else 0)=0 := by
    apply Finset.sum_eq_zero
    intro k hk
    have hkj:=Finset.ne_of_mem_erase hk
    by_cases hki:k=i
    · subst k; simp [hf]
    · simp [h3 i j k hij (Ne.symm hki) hkj.symm]
  rw [hz,zero_add]

theorem same_generators_equator_iff (a : ι→V) (h3:NoThree a) (h2:DistinctLines a)
    (w s : ι→ℝ) (i : ι) :
    (∀ f : Module.Dual ℝ V,f (a i)=0→supportSum a w f=supportSum a s f) ↔
    (∀ j,j≠i→w j=s j) := by
  classical
  constructor
  · intro he j hj
    obtain ⟨f,hfj,hf⟩:=dual_separate (line (a i)) (a j) (h2 i j hj.symm)
    have hfi:=hf _ (Submodule.mem_span_singleton_self (a i))
    have h:=support_equator_plane_coeff a a w s (a i) he (plane (a i) (a j)) (mem_plane_left _ _) f hfi
    rw [isolated_coeff h3 w i j hj.symm f hfi,isolated_coeff h3 s i j hj.symm f hfi] at h
    exact mul_right_cancel₀ (abs_ne_zero.mpr hfj) h
  · intro he f hf
    unfold supportSum
    apply Finset.sum_congr rfl
    intro j _
    by_cases hj:j=i
    · subst j; simp [hf]
    · rw [he j hj]

theorem same_generators_all_equators_rigid (a : ι→V) (h3:NoThree a) (h2:DistinctLines a)
    (hm:1<Fintype.card ι) (w s : ι→ℝ)
    (he:∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum a s f) : w=s := by
  classical
  funext j
  have h : ∃ i : ι,i≠j := by
    by_contra! hn
    haveI : Subsingleton ι:=⟨fun i k=>(hn i).trans (hn k).symm⟩
    exact (not_lt_of_ge (Fintype.card_le_one_iff_subsingleton.mpr inferInstance)) hm
  obtain ⟨i,hi⟩:=h
  exact (same_generators_equator_iff a h3 h2 w s i).mp (he i) j hi.symm

def aggregate {κ : Type*} [Fintype κ] (p : κ→ι) (r s : κ→ℝ) (i : ι) : ℝ :=
  ∑ k,if p k=i then s k*|r k| else 0

theorem support_aggregate {κ : Type*} [Fintype κ] (a : ι→V) (b : κ→V)
    (s : κ→ℝ) (p : κ→ι) (r : κ→ℝ) (h:∀ k,0<s k→b k=r k • a (p k))
    (hs:∀ k,0≤s k) (f : Module.Dual ℝ V) :
    supportSum b s f=supportSum a (aggregate p r s) f := by
  classical
  unfold supportSum aggregate
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  by_cases hk:0<s k
  · rw [h k hk,LinearMap.map_smul,smul_eq_mul,abs_mul,← mul_assoc]
    calc
      _ = ∑ j:ι,if p k=j then s k*|r k| * |f (a (p k))| else 0 := by simp
      _ = _ := by
        apply Finset.sum_congr rfl
        intro j _
        by_cases hj:p k=j <;> simp [hj]
  · have hzero : s k=0 := le_antisymm (le_of_not_gt hk) (hs k)
    simp [hzero]

theorem odd_all_equators_rigid {κ : Type*} [Fintype κ] (a : ι→V) (b : κ→V)
    (w : ι→ℝ) (s : κ→ℝ) (hs:∀ k,0≤s k) (h3:NoThree a) (h2:DistinctLines a)
    (hm:1<Fintype.card ι) (ho:Odd (Fintype.card ι))
    (he:∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f) :
    ∀ f : Module.Dual ℝ V,supportSum a w f=supportSum b s f := by
  classical
  have hn : Nonempty ι:=Fintype.card_pos_iff.mp (by omega)
  obtain ⟨i₀⟩:=hn
  have h (k : κ) : ∃ i : ι,∃ r : ℝ,0<s k→b k=r • a i := by
    by_cases hk:0<s k
    · obtain ⟨i,hi⟩:=odd_positive_generator_rigidity a b w s hs h3 ho he k hk
      obtain ⟨r,hr⟩:=Submodule.mem_span_singleton.mp hi
      exact ⟨i,r,fun _=>hr.symm⟩
    · exact ⟨i₀,0,fun h=>False.elim (hk h)⟩
  choose p r hp using h
  have hagg:=support_aggregate a b s p r hp hs
  have hw := same_generators_all_equators_rigid a h3 h2 hm w (aggregate p r s) (fun i f hf=>(he i f hf).trans (hagg f))
  intro f
  rw [hagg f,hw]

end ZCap
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

theorem disjoint_planes_of_independent_four (a b c d : V)
    (h:LinearIndependent ℝ (![a,b,c,d]:Fin 4→V)) : Disjoint (plane a b) (plane c d) := by
  rw [Submodule.disjoint_def]
  intro x hx hx'
  obtain ⟨r,s,hrs⟩:=(plane_mem_iff a b x).mp hx
  obtain ⟨u,v,huv⟩:=(plane_mem_iff c d x).mp hx'
  have he : ∑ i:Fin 4,(![r,s,-u,-v]:Fin 4→ℝ) i • (![a,b,c,d]:Fin 4→V) i=0 := by
    rw [Fin.sum_univ_four]
    change r • a+s • b+(-u) • c+(-v) • d=0
    rw [neg_smul,neg_smul]
    calc
      _ = (r • a+s • b)-(u • c+v • d) := by abel
      _ = 0 := by rw [hrs,huv,sub_self]
  have hz:=Fintype.linearIndependent_iff.mp h _ he
  have hr : r=0:=hz 0
  have hs : s=0:=hz 1
  rw [← hrs,hr,hs,zero_smul,zero_smul,add_zero]

def NoFour (a : ι→V) : Prop :=
  ∀ i j k l,i≠j→i≠k→i≠l→j≠k→j≠l→k≠l→
    LinearIndependent ℝ (![a i,a j,a k,a l]:Fin 4→V)

theorem nofour_no_new_candidate {ι : Type*} [Fintype ι] (a : ι→V) (h3:NoThree a)
    (h4:NoFour a) (hm:4≤Fintype.card ι) (b : V)
    (hc:∀i,∃j,b∈plane (a i) (a j)) : ∃i,b∈line (a i) := by
  classical
  by_contra! hb
  obtain ⟨f,hi,hf,hfc⟩:=new_candidate_pairing a h3 b hb hc
  have hnon : Nonempty ι:=Fintype.card_pos_iff.mp (by omega)
  obtain ⟨i⟩:=hnon
  let j:=f i
  have hij:i≠j:=(hf i).symm
  have hks : ∃ k : ι,k≠i ∧ k≠j := by
    by_contra! h
    have hset : (Finset.univ : Finset ι)⊆{i,j} := by
      intro k _
      have hk:=h k
      by_cases hki:k=i
      · simp [hki]
      · simp [hk hki]
    have hcard := (Finset.card_le_card hset).trans Finset.card_le_two
    rw [Finset.card_univ] at hcard
    omega
  obtain ⟨k,hki,hkj⟩:=hks
  let l:=f k
  have hil:i≠l := by
    intro he
    have he':f i=f l:=congrArg f he
    change j=f (f k) at he'
    rw [hi k] at he'
    exact hkj he'.symm
  have hjl:j≠l := by
    intro he
    exact hki (hi.injective he).symm
  have hkl:k≠l:=(hf k).symm
  have hdis:=disjoint_planes_of_independent_four _ _ _ _
    (h4 i j k l hij hki.symm hil hkj.symm hjl hkl)
  have hz:=Submodule.disjoint_def.mp hdis b (hfc i) (hfc k)
  exact hb i (hz ▸ (line (a i)).zero_mem)

theorem nofour_all_equators_rigid {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (hs:∀ k,0≤s k)
    (h3:NoThree a) (h2:DistinctLines a) (h4:NoFour a) (hm:4≤Fintype.card ι)
    (he:∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f) :
    ∀ f : Module.Dual ℝ V,supportSum a w f=supportSum b s f := by
  classical
  have hn : Nonempty ι:=Fintype.card_pos_iff.mp (by omega)
  obtain ⟨i₀⟩:=hn
  have h (k : κ) : ∃ i : ι,∃ r : ℝ,0<s k→b k=r • a i := by
    by_cases hk:0<s k
    · have hc (i : ι) : ∃ j,b k∈plane (a i) (a j):=
        support_equator_candidate a b w s hs i k hk (he i)
      obtain ⟨i,hi⟩:=nofour_no_new_candidate a h3 h4 hm (b k) hc
      obtain ⟨r,hr⟩:=Submodule.mem_span_singleton.mp hi
      exact ⟨i,r,fun _=>hr.symm⟩
    · exact ⟨i₀,0,fun h=>False.elim (hk h)⟩
  choose p r hp using h
  have hagg:=support_aggregate a b s p r hp hs
  have hw := same_generators_all_equators_rigid a h3 h2 (by omega) w (aggregate p r s) (fun i f hf=>(he i f hf).trans (hagg f))
  intro f
  rw [hagg f,hw]

end ZCap

#print axioms ZCap.NoThree
#print axioms ZCap.pairing_unique
#print axioms ZCap.new_candidate_pairing
#print axioms ZCap.even_card_involutive
#print axioms ZCap.odd_no_new_candidate
#print axioms ZCap.odd_positive_generator_rigidity
#print axioms ZCap.DistinctLines
#print axioms ZCap.isolated_coeff
#print axioms ZCap.same_generators_equator_iff
#print axioms ZCap.same_generators_all_equators_rigid
#print axioms ZCap.aggregate
#print axioms ZCap.support_aggregate
#print axioms ZCap.odd_all_equators_rigid
#print axioms ZCap.disjoint_planes_of_independent_four
#print axioms ZCap.NoFour
#print axioms ZCap.nofour_no_new_candidate
#print axioms ZCap.nofour_all_equators_rigid
