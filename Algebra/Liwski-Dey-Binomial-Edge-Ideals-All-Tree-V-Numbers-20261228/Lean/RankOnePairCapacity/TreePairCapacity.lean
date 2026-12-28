import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Ideal.Maps
import Mathlib.RingTheory.Ideal.Span
import Mathlib.Data.Finsupp.Weight
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Lean.Elab.Tactic.Omega

namespace TreePairCapacity
open MvPolynomial Finset
variable {I H K : Type*} [DecidableEq I] [DecidableEq H] [Field K]

abbrev Poly (I K : Type*) [Field K] := MvPolynomial (I × Fin 2) K

def blockWeight (j : I × Fin 2) : I → ℕ := fun i => if j.1=i then 1 else 0

def pairWeight (a b : I) : I → ℕ :=
  fun i => (if a=i then 1 else 0) + (if b=i then 1 else 0)

noncomputable def det (a b : I) : Poly I K :=
  X (a,0) * X (b,1) - X (a,1) * X (b,0)

theorem det_homogeneous (a b : I) :
    IsWeightedHomogeneous blockWeight (det a b : Poly I K) (pairWeight a b) := by
  unfold det
  have h (z w : Fin 2) : IsWeightedHomogeneous blockWeight
      ((X (a,z) : Poly I K) * X (b,w)) (pairWeight a b) := by
    exact (isWeightedHomogeneous_X K blockWeight (a,z)).mul (isWeightedHomogeneous_X K blockWeight (b,w))
  intro d hd
  rw [coeff_sub] at hd
  by_cases ha : coeff d ((X (a,0) : Poly I K) * X (b,1)) = 0
  · exact h 1 0 (fun hb => hd (by simp [ha,hb]))
  · exact h 0 1 ha

omit [DecidableEq I] in
@[simp] theorem det_self (a : I) : (det a a : Poly I K)=0 := by
  simp [det,mul_comm]

omit [DecidableEq I] in
theorem det_swap (a b : I) : (det a b : Poly I K)= -det b a := by
  simp [det,neg_sub,mul_comm]

def detGenerators (S : Finset I) : Set (Poly I K) :=
  {p | ∃ a ∈ S, ∃ b ∈ S, p = det a b}

noncomputable def detIdeal (S : Finset I) : Ideal (Poly I K) := Ideal.span (detGenerators S)

-- Multiplication by a homogeneous factor commutes with selecting the appropriate degree.
theorem component_mul_grade (p q : Poly I K) (a b c : I → ℕ)
    (hp : IsWeightedHomogeneous blockWeight p a) (hc : a+c=b) :
    weightedHomogeneousComponent blockWeight b (p*q) =
      p * weightedHomogeneousComponent blockWeight c q := by
  classical
  ext d
  rw [coeff_weightedHomogeneousComponent, coeff_mul, coeff_mul]
  by_cases hd : Finsupp.weight blockWeight d = b
  · rw [if_pos hd]
    apply Finset.sum_congr rfl
    intro e he
    rw [coeff_weightedHomogeneousComponent]
    by_cases hp0 : coeff e.1 p = 0
    · simp [hp0]
    · have h1 := hp hp0
      have h2 := Finset.mem_antidiagonal.mp he
      have h3 : Finsupp.weight blockWeight e.1 + Finsupp.weight blockWeight e.2 = b := by
        rw [← map_add,h2,hd]
      rw [h1,← hc] at h3
      have h4 : Finsupp.weight blockWeight e.2 = c := add_left_cancel h3
      simp [h4]
  · rw [if_neg hd]
    symm
    apply Finset.sum_eq_zero
    intro e he
    rw [coeff_weightedHomogeneousComponent]
    by_cases hp0 : coeff e.1 p = 0
    · simp [hp0]
    · have h1 := hp hp0
      have h2 := Finset.mem_antidiagonal.mp he
      have h4 : Finsupp.weight blockWeight e.2 ≠ c := by
        intro h
        apply hd
        rw [← h2,map_add,h1,h,hc]
      simp [h4]

theorem component_mul_impossible (p q : Poly I K) (a b : I → ℕ)
    (hp : IsWeightedHomogeneous blockWeight p a) (hab : ¬ a ≤ b) :
    weightedHomogeneousComponent blockWeight b (p*q) = 0 := by
  classical
  ext d
  rw [coeff_weightedHomogeneousComponent, coeff_zero]
  split
  · rename_i hd
    rw [coeff_mul]
    apply Finset.sum_eq_zero
    intro e he
    by_contra hne
    have h1 := hp (left_ne_zero_of_mul hne)
    have h2 := Finset.mem_antidiagonal.mp he
    have h3 : Finsupp.weight blockWeight e.1 + Finsupp.weight blockWeight e.2 = b := by
      rw [← map_add,h2,hd]
    rw [h1] at h3
    exact hab (fun i => by
      have hh := congrFun h3 i
      change a i + (Finsupp.weight blockWeight e.2) i = b i at hh
      change a i ≤ b i
      omega)
  · rfl

theorem component_det_pos (a b : I) (q : Poly I K) (d : I → ℕ) (h : pairWeight a b ≤ d) :
    weightedHomogeneousComponent blockWeight d (det a b*q) =
      det a b * weightedHomogeneousComponent blockWeight (d-pairWeight a b) q := by
  apply component_mul_grade _ _ _ _ _ (det_homogeneous a b)
  funext i
  have hi : pairWeight a b i ≤ d i := h i
  simp only [Pi.add_apply,Pi.sub_apply]
  omega

theorem component_det_neg (a b : I) (q : Poly I K) (d : I → ℕ) (h : ¬pairWeight a b ≤ d) :
    weightedHomogeneousComponent blockWeight d (det a b*q) = 0 :=
  component_mul_impossible _ _ _ _ (det_homogeneous a b) h

-- A homogeneous ideal member is represented by only pairs supported in positive degree.
theorem grade_pos_pair {a b : I} {d : I → ℕ} (h : pairWeight a b ≤ d) :
    0 < d a ∧ 0 < d b := by
  have ha := h a
  have hb := h b
  simp [pairWeight] at ha hb
  omega

theorem ideal_member_nonzero_pair {S : Finset I} {F : Poly I K} {d : I → ℕ}
    (hne : F ≠ 0) (hF : IsWeightedHomogeneous blockWeight F d) (hm : F ∈ detIdeal S) :
    ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ 0 < d a ∧ 0 < d b := by
  classical
  by_contra hno
  have hzero : ∀ a ∈ S, ∀ b ∈ S, ∀ q : Poly I K,
      weightedHomogeneousComponent blockWeight d (det a b*q) = 0 := by
    intro a ha b hb q
    by_cases h : pairWeight a b ≤ d
    · rw [component_det_pos _ _ _ _ h]
      have hpos := grade_pos_pair h
      have he : a=b := by
        by_contra hne
        exact hno ⟨a,ha,b,hb,hne,hpos⟩
      subst b
      simp
    · exact component_det_neg _ _ _ _ h
  have haux : ∀ P ∈ Ideal.span (detGenerators S), ∀ q : Poly I K,
      weightedHomogeneousComponent blockWeight d (P*q) = 0 := by
    intro P hP
    induction hP using Submodule.span_induction with
    | mem p hp =>
      obtain ⟨a,ha,b,hb,rfl⟩ := hp
      exact hzero a ha b hb
    | zero => simp
    | add p r _ _ ihp ihr =>
      intro q
      rw [add_mul,map_add,ihp q,ihr q,add_zero]
    | smul c p _ ih =>
      intro q
      rw [smul_eq_mul, mul_comm c p, mul_assoc]
      exact ih (c*q)
  exact hne (by simpa [hF.weightedHomogeneousComponent_same] using haux F hm 1)


theorem unique_pair_factor {S : Finset I} {F : Poly I K} {d : I → ℕ} {a b : I}
    (hF : IsWeightedHomogeneous blockWeight F d) (hm : F ∈ detIdeal S)
    (hab : a ≠ b) (ha : 0 < d a) (hb : 0 < d b)
    (hpair : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → 0 < d i → 0 < d j →
      (i=a ∧ j=b) ∨ (i=b ∧ j=a)) :
    ∃ Q : Poly I K, F = det a b*Q ∧
      IsWeightedHomogeneous blockWeight Q (d-pairWeight a b) := by
  classical
  let J : Ideal (Poly I K) := Ideal.span {det a b}
  have hdeg : pairWeight a b ≤ d := by
    intro i
    by_cases hia : i=a
    · subst i
      simpa [pairWeight,hab.symm] using ha
    · by_cases hib : i=b
      · subst i
        simpa [pairWeight,hab] using hb
      · simp [pairWeight, Ne.symm hia,Ne.symm hib]
  have hgen : ∀ i ∈ S, ∀ j ∈ S, ∀ q : Poly I K,
      weightedHomogeneousComponent blockWeight d (det i j*q) ∈ J := by
    intro i hi j hj q
    by_cases hd : pairWeight i j ≤ d
    · rw [component_det_pos _ _ _ _ hd]
      by_cases hij : i=j
      · subst j
        simp
      · obtain ⟨hpi,hpj⟩ := grade_pos_pair hd
        rcases hpair i hi j hj hij hpi hpj with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
        · exact J.mul_mem_right _ (Ideal.mem_span_singleton_self _)
        · rw [det_swap _ _,neg_mul]
          exact J.neg_mem (J.mul_mem_right _ (Ideal.mem_span_singleton_self _))
    · rw [component_det_neg _ _ _ _ hd]
      exact J.zero_mem
  have haux : ∀ P ∈ Ideal.span (detGenerators S), ∀ q : Poly I K,
      weightedHomogeneousComponent blockWeight d (P*q) ∈ J := by
    intro P hP
    induction hP using Submodule.span_induction with
    | mem p hp =>
      obtain ⟨i,hi,j,hj,rfl⟩ := hp
      exact hgen i hi j hj
    | zero => simp
    | add p r _ _ ihp ihr =>
      intro q
      rw [add_mul,map_add]
      exact J.add_mem (ihp q) (ihr q)
    | smul c p _ ih =>
      intro q
      rw [smul_eq_mul,mul_comm c p,mul_assoc]
      exact ih (c*q)
  have hJF : F ∈ J := by simpa [hF.weightedHomogeneousComponent_same] using haux F hm 1
  obtain ⟨q,hq⟩ := Ideal.mem_span_singleton.mp hJF
  let Q := weightedHomogeneousComponent blockWeight (d-pairWeight a b) q
  refine ⟨Q,?_,weightedHomogeneousComponent_isWeightedHomogeneous _ _⟩
  have he := component_det_pos a b q d hdeg
  rw [← hq,hF.weightedHomogeneousComponent_same] at he
  exact he

noncomputable def isolateEval (a : I) : I × Fin 2 → K :=
  fun z => if z.1=a then if z.2=1 then 1 else 0
    else if z.2=0 then 1 else 0

theorem det_isolate_eval_zero {S : Finset I} {a i j : I}
    (ha : a ∉ S) (hi : i ∈ S) (hj : j ∈ S) :
    eval (isolateEval a) (det i j : Poly I K) = 0 := by
  have hia : i ≠ a := fun h => ha (h ▸ hi)
  have hja : j ≠ a := fun h => ha (h ▸ hj)
  simp [det,isolateEval,hia,hja]

theorem det_isolate_eval_nonzero {a b : I} (hab : a ≠ b) :
    eval (isolateEval a) (det a b : Poly I K) ≠ 0 := by
  simp [det,isolateEval,hab.symm]

theorem det_private_not_mem {S : Finset I} {a b : I} (ha : a ∉ S) (hab : a ≠ b) :
    (det a b : Poly I K) ∉ detIdeal S := by
  intro h
  have hk : detIdeal S ≤ RingHom.ker (eval (isolateEval a) : Poly I K →+* K) := by
    apply Ideal.span_le.mpr
    rintro p ⟨i,hi,j,hj,rfl⟩
    exact det_isolate_eval_zero ha hi hj
  exact det_isolate_eval_nonzero hab (hk h)


section Forest
open SimpleGraph
variable {V : Type*} [Fintype V] [Nonempty V]

theorem acyclic_low_degree (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsAcyclic) :
    ∃ v : V, G.degree v ≤ 1 := by
  classical
  let C := G.connectedComponentMk (Classical.choice (inferInstance : Nonempty V))
  letI : Fintype C := Fintype.ofFinite C
  have htree := hG.isTree_connectedComponent C
  letI : DecidableRel C.toSimpleGraph.Adj := Classical.decRel _
  have hdeg (v : C) : C.toSimpleGraph.degree v = G.degree v.val := by
    rw [← C.toSimpleGraph.card_neighborSet_eq_degree,← G.card_neighborSet_eq_degree]
    apply Fintype.card_congr
    exact { toFun := fun w => ⟨w.val.val,w.property⟩
            invFun := fun w => ⟨⟨w.val,C.mem_supp_of_adj_mem_supp v.property w.property⟩,w.property⟩
            left_inv := fun _ => rfl
            right_inv := fun _ => rfl }
  by_cases hn : Nontrivial C
  · letI := hn
    obtain ⟨v,hv⟩ := htree.exists_vert_degree_one_of_nontrivial
    exact ⟨v.val,by rw [← hdeg v,hv]⟩
  · letI : Subsingleton C := not_nontrivial_iff_subsingleton.mp hn
    obtain ⟨v⟩ : Nonempty C := htree.connected.nonempty
    have hz : C.toSimpleGraph.degree v = 0 := by
      rw [degree_eq_zero]
      intro w
      rw [Subsingleton.elim w v]
      exact C.toSimpleGraph.loopless.irrefl v
    exact ⟨v.val,by rw [← hdeg v,hz]; decide⟩

end Forest

def incidence (N : H → Finset I) (S : Finset H) : SimpleGraph (H ⊕ I) where
  Adj u v := match u,v with
    | .inl h,.inr i => h ∈ S ∧ i ∈ N h
    | .inr i,.inl h => h ∈ S ∧ i ∈ N h
    | _,_ => False
  symm := by intro u v; cases u <;> cases v <;> simp
  loopless := ⟨fun u => by cases u <;> simp⟩

def shared (N : H → Finset I) (S : Finset H) (i : I) : Prop :=
  ∃ h ∈ S, ∃ k ∈ S, h ≠ k ∧ i ∈ N h ∧ i ∈ N k

def prunedVertices (N : H → Finset I) (S : Finset H) : Set (H ⊕ I) :=
  {v | match v with
    | .inl h => h ∈ S
    | .inr i => shared N S i}

def Private (N : H → Finset I) (S : Finset H) (h : H) (i : I) : Prop :=
  i ∈ N h ∧ ∀ k ∈ S, k ≠ h → i ∉ N k

def Leaf (N : H → Finset I) (S : Finset H) (h : H) : Prop :=
  ∀ i ∈ N h, ∀ j ∈ N h, shared N S i → shared N S j → i = j

omit [DecidableEq I] in
theorem private_iff_not_shared {N : H → Finset I} {S : Finset H} {h : H} {i : I}
    (hh : h ∈ S) (hi : i ∈ N h) : Private N S h i ↔ ¬shared N S i := by
  constructor
  · rintro ⟨_,hp⟩ ⟨k,hk,l,hl,hkl,hik,hil⟩
    by_cases hkh : k=h
    · exact hp l hl (fun h => hkl (hkh.trans h.symm)) hil
    · exact hp k hk hkh hik
  · intro hn
    refine ⟨hi,?_⟩
    intro k hk hkh hik
    exact hn ⟨h,hh,k,hk,Ne.symm hkh,hi,hik⟩

omit [DecidableEq I] [DecidableEq H] in
theorem incidence_mono {N : H → Finset I} {S R : Finset H} (hRS : R ⊆ S) :
    incidence N R ≤ incidence N S := by
  intro u v h
  cases u <;> cases v <;> simp [incidence] at h ⊢
  · exact ⟨hRS h.1,h.2⟩
  · exact ⟨hRS h.1,h.2⟩

theorem forest_leaf [Fintype H] [Fintype I] (N : H → Finset I) (S : Finset H)
    (hs : S.Nonempty) (hG : (incidence N S).IsAcyclic) :
    ∃ h ∈ S, Leaf N S h := by
  classical
  let T := prunedVertices N S
  let G := (incidence N S).induce T
  obtain ⟨r,hr⟩ := hs
  letI : Nonempty T := ⟨⟨Sum.inl r,hr⟩⟩
  letI : Fintype T := Fintype.ofFinite T
  letI : DecidableRel G.Adj := Classical.decRel _
  obtain ⟨v,hv⟩ := acyclic_low_degree G (hG.induce T)
  obtain ⟨v,hvt⟩ := v
  cases v with
  | inl h =>
    have hh : h ∈ S := hvt
    refine ⟨h,hh,?_⟩
    intro i hi j hj hsi hsj
    by_contra hij
    let a : T := ⟨Sum.inr i,hsi⟩
    let b : T := ⟨Sum.inr j,hsj⟩
    have ha : a ∈ G.neighborFinset ⟨Sum.inl h,hvt⟩ :=
      (G.mem_neighborFinset _ _).mpr ⟨hh,hi⟩
    have hb : b ∈ G.neighborFinset ⟨Sum.inl h,hvt⟩ :=
      (G.mem_neighborFinset _ _).mpr ⟨hh,hj⟩
    have hn : a ≠ b := fun he => hij (Sum.inr.inj (congrArg Subtype.val he))
    have hsub : {a,b} ⊆ G.neighborFinset ⟨Sum.inl h,hvt⟩ := by
      simp [Finset.insert_subset_iff,ha,hb]
    have htwo := Finset.card_le_card hsub
    rw [Finset.card_pair hn,G.card_neighborFinset_eq_degree] at htwo
    omega
  | inr i =>
    obtain ⟨h,hh,k,hk,hn,hi,hj⟩ := (show shared N S i from hvt)
    let a : T := ⟨Sum.inl h,hh⟩
    let b : T := ⟨Sum.inl k,hk⟩
    have ha : a ∈ G.neighborFinset ⟨Sum.inr i,hvt⟩ :=
      (G.mem_neighborFinset _ _).mpr ⟨hh,hi⟩
    have hb : b ∈ G.neighborFinset ⟨Sum.inr i,hvt⟩ :=
      (G.mem_neighborFinset _ _).mpr ⟨hk,hj⟩
    have hne : a ≠ b := fun he => hn (Sum.inl.inj (congrArg Subtype.val he))
    have hsub : {a,b} ⊆ G.neighborFinset ⟨Sum.inr i,hvt⟩ := by
      simp [Finset.insert_subset_iff,ha,hb]
    have htwo := Finset.card_le_card hsub
    rw [Finset.card_pair hne,G.card_neighborFinset_eq_degree] at htwo
    omega


def Selected (N : H → Finset I) (S : Finset H) (P : H → Finset I) : Prop :=
  ∀ h ∈ S, P h ⊆ N h ∧ (P h).card = 2

def useCount (S : Finset H) (P : H → Finset I) (i : I) : ℕ :=
  ∑ h ∈ S, if i ∈ P h then 1 else 0

def addPair (h : H) (a b : I) (P : H → Finset I) : H → Finset I :=
  fun k => if k=h then {a,b} else P k

theorem pair_use (a b i : I) (hne : a ≠ b) :
    (if i ∈ ({a,b} : Finset I) then 1 else 0) = pairWeight a b i := by
  by_cases ha : i=a
  · subst i
    simp [pairWeight,hne.symm]
  · by_cases hb : i=b
    · subst i
      simp [pairWeight,hne]
    · simp [pairWeight,ha,hb,Ne.symm ha,Ne.symm hb]

theorem addPair_selected {N : H → Finset I} {S : Finset H} {h : H} {a b : I}
    (_hh : h ∈ S) (ha : a ∈ N h) (hb : b ∈ N h) (hab : a ≠ b)
    {P : H → Finset I} (hP : Selected N (S.erase h) P) :
    Selected N S (addPair h a b P) := by
  intro k hk
  by_cases he : k=h
  · subst k
    simp [addPair,hab,Finset.insert_subset_iff,ha,hb]
  · simpa [addPair,he] using hP k (Finset.mem_erase.mpr ⟨he,hk⟩)

theorem addPair_count {S : Finset H} {h : H} {a b : I}
    (hh : h ∈ S) (hab : a ≠ b) (P : H → Finset I) (i : I) :
    useCount S (addPair h a b P) i =
      pairWeight a b i + useCount (S.erase h) P i := by
  unfold useCount
  nth_rw 1 [← Finset.insert_erase hh]
  rw [Finset.sum_insert (Finset.notMem_erase h S)]
  have he : addPair h a b P h = {a,b} := by simp [addPair]
  rw [he,pair_use _ _ _ hab]
  congr 1
  apply Finset.sum_congr rfl
  intro k hk
  simp [addPair,(Finset.mem_erase.mp hk).1]

theorem private_count_zero {N : H → Finset I} {S : Finset H} {h : H} {i : I}
    (hp : Private N S h i) {P : H → Finset I} (hP : Selected N (S.erase h) P) :
    useCount (S.erase h) P i = 0 := by
  unfold useCount
  apply Finset.sum_eq_zero
  intro k hk
  have hn : i ∉ N k := hp.2 k (Finset.mem_erase.mp hk).2 (Finset.mem_erase.mp hk).1
  exact if_neg (fun hi => hn ((hP k hk).1 hi))

theorem pairWeight_le {d : I → ℕ} {a b : I} (hab : a ≠ b)
    (ha : 0 < d a) (hb : 0 < d b) : pairWeight a b ≤ d := by
  intro i
  by_cases hi : i=a
  · subst i
    simpa [pairWeight,hab.symm] using ha
  · by_cases hj : i=b
    · subst i
      simpa [pairWeight,hab] using hb
    · simp [pairWeight,Ne.symm hi,Ne.symm hj]

omit [DecidableEq I] in
theorem leaf_private_pair {N : H → Finset I} {S : Finset H} {h : H}
    (hh : h ∈ S) (hleaf : Leaf N S h) {i j : I} (hi : i ∈ N h) (hj : j ∈ N h) (hne : i ≠ j) :
    Private N S h i ∨ Private N S h j := by
  classical
  rw [private_iff_not_shared hh hi,private_iff_not_shared hh hj]
  by_contra hn
  push Not at hn
  exact hne (hleaf i hi j hj hn.1 hn.2)

theorem leaf_unique_positive_pair {N : H → Finset I} {S : Finset H} {h : H} {d : I → ℕ}
    (hh : h ∈ S) (hleaf : Leaf N S h)
    (hno : ¬∃ a b : I, Private N S h a ∧ Private N S h b ∧ a ≠ b ∧ 0 < d a ∧ 0 < d b)
    {a b : I} (ha : Private N S h a) (hb : b ∈ N h) (hab : a ≠ b)
    (hda : 0 < d a) (hdb : 0 < d b) :
    ∀ i ∈ N h, ∀ j ∈ N h, i ≠ j → 0 < d i → 0 < d j →
      (i=a ∧ j=b) ∨ (i=b ∧ j=a) := by
  classical
  have hbs : shared N S b := by
    by_contra hn
    exact hno ⟨a,b,ha,(private_iff_not_shared hh hb).mpr hn,hab,hda,hdb⟩
  have hclass : ∀ i ∈ N h, 0 < d i → i=a ∨ i=b := by
    intro i hi hdi
    by_cases hs : shared N S i
    · exact Or.inr (hleaf i hi b hb hs hbs)
    · left
      by_contra hne
      exact hno ⟨i,a,(private_iff_not_shared hh hi).mpr hs,ha,hne,hdi,hda⟩
  intro i hi j hj hij hdi hdj
  rcases hclass i hi hdi with rfl|rfl <;> rcases hclass j hj hdj with rfl|rfl <;> simp_all

theorem acyclic_pair_capacity [Fintype H] [Fintype I] (N : H → Finset I)
    (S : Finset H) (hG : (incidence N S).IsAcyclic)
    (hprime : ∀ h ∈ S, (detIdeal (K:=K) (N h)).IsPrime)
    (F : Poly I K) (d : I → ℕ) (hne : F ≠ 0)
    (hF : IsWeightedHomogeneous blockWeight F d)
    (hm : ∀ h ∈ S, F ∈ detIdeal (N h)) :
    ∃ P : H → Finset I, Selected N S P ∧ ∀ i, useCount S P i ≤ d i := by
  classical
  induction S using Finset.strongInductionOn generalizing F d
  rename_i S ih
  by_cases hem : S = ∅
  · subst S
    exact ⟨fun _ => ∅,by simp [Selected],by simp [useCount]⟩
  obtain ⟨h,hh,hleaf⟩ := forest_leaf N S (Finset.nonempty_iff_ne_empty.mpr hem) hG
  let R := S.erase h
  have hRS : R ⊆ S := Finset.erase_subset _ _
  have hRlt : R ⊂ S := Finset.erase_ssubset hh
  have hRG : (incidence N R).IsAcyclic := hG.anti (incidence_mono hRS)
  have hRp : ∀ k ∈ R, (detIdeal (K:=K) (N k)).IsPrime := fun k hk => hprime k (hRS hk)
  by_cases htwo : ∃ a b : I, Private N S h a ∧ Private N S h b ∧ a ≠ b ∧ 0 < d a ∧ 0 < d b
  · obtain ⟨a,b,ha,hb,hab,hda,hdb⟩ := htwo
    obtain ⟨P,hP,hcap⟩ := ih R hRlt hRG hRp F d hne hF (fun k hk => hm k (hRS hk))
    refine ⟨addPair h a b P,addPair_selected hh ha.1 hb.1 hab hP,?_⟩
    intro i
    rw [addPair_count hh hab]
    by_cases hia : i=a
    · subst i
      rw [private_count_zero ha hP]
      simpa [pairWeight,hab.symm] using hda
    · by_cases hib : i=b
      · subst i
        rw [private_count_zero hb hP]
        simpa [pairWeight,hab] using hdb
      · simpa [pairWeight,Ne.symm hia,Ne.symm hib] using hcap i
  · obtain ⟨i,hi,j,hj,hij,hdi,hdj⟩ := ideal_member_nonzero_pair hne hF (hm h hh)
    have hpair : ∃ a b, Private N S h a ∧ b ∈ N h ∧ a ≠ b ∧ 0 < d a ∧ 0 < d b := by
      rcases leaf_private_pair hh hleaf hi hj hij with hpi|hpj
      · exact ⟨i,j,hpi,hj,hij,hdi,hdj⟩
      · exact ⟨j,i,hpj,hi,hij.symm,hdj,hdi⟩
    obtain ⟨a,b,ha,hb,hab,hda,hdb⟩ := hpair
    obtain ⟨Q,hQ,hQhom⟩ := unique_pair_factor hF (hm h hh) hab hda hdb
      (leaf_unique_positive_pair hh hleaf htwo ha hb hab hda hdb)
    have hQne : Q ≠ 0 := fun he => hne (by rw [hQ,he,mul_zero])
    have hQm : ∀ k ∈ R, Q ∈ detIdeal (N k) := by
      intro k hk
      have hka : a ∉ N k := ha.2 k (hRS hk) (Finset.mem_erase.mp hk).1
      have hdet := det_private_not_mem (K:=K) hka hab
      have hprod := hm k (hRS hk)
      rw [hQ] at hprod
      exact ((hRp k hk).mem_or_mem hprod).resolve_left hdet
    obtain ⟨P,hP,hcap⟩ := ih R hRlt hRG hRp Q (d-pairWeight a b) hQne hQhom hQm
    refine ⟨addPair h a b P,addPair_selected hh ha.1 hb hab hP,?_⟩
    intro i
    rw [addPair_count hh hab]
    have hd : pairWeight a b i ≤ d i := pairWeight_le hab hda hdb i
    have hc := hcap i
    change useCount (S.erase h) P i ≤ d i - pairWeight a b i at hc
    omega


theorem det_nonzero {a b : I} (hab : a ≠ b) : (det a b : Poly I K) ≠ 0 := by
  intro he
  apply det_isolate_eval_nonzero (K:=K) hab
  rw [he,map_zero]

omit [DecidableEq H] in
theorem count_pair_members {S : Finset H} {P : H → Finset I} {a b : H → I}
    (hpair : ∀ h ∈ S, P h = {a h,b h} ∧ a h ≠ b h) :
    (∑ h ∈ S, pairWeight (a h) (b h)) = useCount S P := by
  funext i
  unfold useCount
  rw [Finset.sum_apply]
  apply Finset.sum_congr rfl
  intro h hh
  rw [(hpair h hh).1]
  exact (pair_use _ _ _ (hpair h hh).2).symm

omit [DecidableEq H] in
theorem selected_polynomial [Fintype I] {N : H → Finset I} {S : Finset H} {d : I → ℕ}
    (P : H → Finset I) (hP : Selected N S P) (hcap : ∀ i, useCount S P i ≤ d i) :
    ∃ F : Poly I K, F ≠ 0 ∧ IsWeightedHomogeneous blockWeight F d ∧
      ∀ h ∈ S, F ∈ detIdeal (N h) := by
  classical
  have hpairs : ∀ h, h ∈ S → ∃ a b : I, P h = {a,b} ∧ a ≠ b := by
    intro h hh
    obtain ⟨a,b,hne,he⟩ := Finset.card_eq_two.mp (hP h hh).2
    exact ⟨a,b,he,hne⟩
  choose a b hpairs using hpairs
  -- Restrict to actual h∈S, so no nonempty block universe is needed.
  let D : Poly I K := ∏ h ∈ S.attach, det (a h.val h.property) (b h.val h.property)
  let R : Poly I K := ∏ i : I, X (i,0) ^ (d i-useCount S P i)
  have hDne : D ≠ 0 := by
    unfold D
    apply Finset.prod_ne_zero_iff.mpr
    intro h _
    exact det_nonzero (hpairs h.val h.property).2
  have hRne : R ≠ 0 := by
    unfold R
    exact Finset.prod_ne_zero_iff.mpr (fun i _ => pow_ne_zero _ (X_ne_zero _))
  refine ⟨D*R,mul_ne_zero hDne hRne,?_,?_⟩
  · have hDh : IsWeightedHomogeneous blockWeight D
        (∑ h ∈ S.attach, pairWeight (a h.val h.property) (b h.val h.property)) :=
      IsWeightedHomogeneous.prod _ _ _ (fun h _ => det_homogeneous _ _)
    have hRh : IsWeightedHomogeneous blockWeight R
        (∑ i : I, (d i-useCount S P i) • blockWeight (i,0)) :=
      IsWeightedHomogeneous.prod _ _ _ (fun i _ =>
        (isWeightedHomogeneous_X K blockWeight (i,0)).pow _)
    have he : (∑ h ∈ S.attach, pairWeight (a h.val h.property) (b h.val h.property)) +
        (∑ i : I, (d i-useCount S P i) • blockWeight (i,0)) = d := by
      funext i
      simp only [Pi.add_apply,Finset.sum_apply]
      change (∑ h ∈ S.attach, pairWeight (a h.val h.property) (b h.val h.property) i) +
        (∑ j : I, (d j-useCount S P j) * blockWeight (j,0) i) = d i
      have h1 : (∑ h ∈ S.attach, pairWeight (a h.val h.property) (b h.val h.property) i) =
          useCount S P i := by
        unfold useCount
        rw [← Finset.sum_attach S (fun h => if i ∈ P h then 1 else 0)]
        apply Finset.sum_congr rfl
        intro h _
        rw [(hpairs h.val h.property).1]
        exact (pair_use _ _ _ (hpairs h.val h.property).2).symm
      have h2 : (∑ j : I, (d j-useCount S P j) * blockWeight (j,0) i) =
          d i-useCount S P i := by
        rw [Finset.sum_eq_single i]
        · simp [blockWeight]
        · intro j _ hj
          simp [blockWeight,hj]
        · simp
      rw [h1,h2]
      exact Nat.add_sub_of_le (hcap i)
    exact he ▸ hDh.mul hRh
  · intro h hh
    let h' : S := ⟨h,hh⟩
    have hmem : h' ∈ S.attach := Finset.mem_attach _ _
    have hsub := (hP h hh).1
    have ha : a h hh ∈ N h := hsub (by rw [(hpairs h hh).1]; simp)
    have hb : b h hh ∈ N h := hsub (by rw [(hpairs h hh).1]; simp)
    have hg : (det (a h hh) (b h hh) : Poly I K) ∈ detIdeal (N h) :=
      Ideal.subset_span ⟨_,ha,_,hb,rfl⟩
    apply (detIdeal (N h)).mul_mem_right R
    unfold D
    rw [← Finset.mul_prod_erase _ _ hmem]
    exact (detIdeal (N h)).mul_mem_right _ hg

theorem acyclic_determinantal_iff [Fintype H] [Fintype I] (N : H → Finset I)
    (S : Finset H) (hG : (incidence N S).IsAcyclic)
    (hprime : ∀ h ∈ S, (detIdeal (K:=K) (N h)).IsPrime) (d : I → ℕ) :
    (∃ F : Poly I K, F ≠ 0 ∧ IsWeightedHomogeneous blockWeight F d ∧
      ∀ h ∈ S, F ∈ detIdeal (N h)) ↔
    (∃ P : H → Finset I, Selected N S P ∧ ∀ i, useCount S P i ≤ d i) := by
  constructor
  · rintro ⟨F,hne,hF,hm⟩
    exact acyclic_pair_capacity N S hG hprime F d hne hF hm
  · rintro ⟨P,hP,hcap⟩
    exact selected_polynomial P hP hcap

end TreePairCapacity

#print axioms TreePairCapacity.Poly
#print axioms TreePairCapacity.blockWeight
#print axioms TreePairCapacity.pairWeight
#print axioms TreePairCapacity.det
#print axioms TreePairCapacity.det_homogeneous
#print axioms TreePairCapacity.det_swap
#print axioms TreePairCapacity.detGenerators
#print axioms TreePairCapacity.detIdeal
#print axioms TreePairCapacity.component_mul_grade
#print axioms TreePairCapacity.component_mul_impossible
#print axioms TreePairCapacity.component_det_pos
#print axioms TreePairCapacity.component_det_neg
#print axioms TreePairCapacity.grade_pos_pair
#print axioms TreePairCapacity.ideal_member_nonzero_pair
#print axioms TreePairCapacity.unique_pair_factor
#print axioms TreePairCapacity.isolateEval
#print axioms TreePairCapacity.det_isolate_eval_zero
#print axioms TreePairCapacity.det_isolate_eval_nonzero
#print axioms TreePairCapacity.det_private_not_mem
#print axioms TreePairCapacity.acyclic_low_degree
#print axioms TreePairCapacity.incidence
#print axioms TreePairCapacity.shared
#print axioms TreePairCapacity.prunedVertices
#print axioms TreePairCapacity.Private
#print axioms TreePairCapacity.Leaf
#print axioms TreePairCapacity.private_iff_not_shared
#print axioms TreePairCapacity.incidence_mono
#print axioms TreePairCapacity.forest_leaf
#print axioms TreePairCapacity.Selected
#print axioms TreePairCapacity.useCount
#print axioms TreePairCapacity.addPair
#print axioms TreePairCapacity.pair_use
#print axioms TreePairCapacity.addPair_selected
#print axioms TreePairCapacity.addPair_count
#print axioms TreePairCapacity.private_count_zero
#print axioms TreePairCapacity.pairWeight_le
#print axioms TreePairCapacity.leaf_private_pair
#print axioms TreePairCapacity.leaf_unique_positive_pair
#print axioms TreePairCapacity.acyclic_pair_capacity
#print axioms TreePairCapacity.det_nonzero
#print axioms TreePairCapacity.count_pair_members
#print axioms TreePairCapacity.selected_polynomial
#print axioms TreePairCapacity.acyclic_determinantal_iff
