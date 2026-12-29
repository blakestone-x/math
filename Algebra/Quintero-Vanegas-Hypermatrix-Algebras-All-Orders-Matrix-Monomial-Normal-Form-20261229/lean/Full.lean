import Mathlib.Tactic
open scoped BigOperators
namespace HypermatrixCutFormal
variable {R K : Type*} [CommRing R] [Fintype K] [DecidableEq K] {n : ℕ}
def delta (a b : K) : R := if a=b then 1 else 0
def epsilon (v : K→R) : R := ∑ a,v a
def markedSlot (base : K) (S : Finset (Fin n)) (a : Fin n→K) (i : Fin n) (z : K) : R :=
  if i∈S then delta z (a i)-delta z base else delta z base
theorem epsilon_delta (a : K) : epsilon (fun z => (delta z a:R))=1 := by
  simp [epsilon,delta]
theorem epsilon_marked (base : K) (S : Finset (Fin n)) (a : Fin n→K) (i : Fin n) :
    epsilon (markedSlot base S a i : K→R)=if i∈S then 0 else 1 := by
  by_cases hi:i∈S
  · simp only [markedSlot,hi,if_true,epsilon,Finset.sum_sub_distrib,delta]
    simp
  · simp [markedSlot,hi,epsilon,delta]
def tensor (x : Fin n→K→R) (z : Fin n→K) : R := ∏ i,x i (z i)
def posCut (x y : Fin n→K→R) (t : ℕ) (z : Fin n→K) : R :=
  ∏ i : Fin n, if i.val<t then x i (z i)*epsilon (y i) else epsilon (x i)*y i (z i)
def negCut (base : K) (x y : Fin n→K→R) (t : ℕ) (z : Fin n→K) : R :=
  ∏ i : Fin n, if i.val<t then x i (z i)*epsilon (y i) else
    if i.val=t then epsilon (x i)*epsilon (y i)*delta (z i) base else epsilon (x i)*y i (z i)
def rawPos (x y : Fin n→K→R) (t : ℕ) (z : Fin n→K) : R :=
  ∑ w : Fin n→K×K, ∏ i : Fin n,
    x i (w i).1*y i (w i).2*delta (z i) (if i.val<t then (w i).1 else (w i).2)
def rawNeg (base : K) (x y : Fin n→K→R) (t : ℕ) (z : Fin n→K) : R :=
  ∑ w : Fin n→K×K, ∏ i : Fin n,
    x i (w i).1*y i (w i).2*delta (z i)
      (if i.val<t then (w i).1 else if i.val=t then base else (w i).2)
theorem sum_delta_mul (a : K) (v : K→R) : (∑ k, v k*delta a k)=v a := by
  simp [delta, mul_ite,Finset.sum_ite_eq]
theorem rawPos_eq (x y : Fin n→K→R) (t : ℕ) (z : Fin n→K) :
    rawPos x y t z=posCut x y t z := by
  unfold rawPos posCut
  rw [← Fintype.prod_sum (fun (i : Fin n) (w : K×K) => x i w.1*y i w.2*delta (z i) (if i.val<t then w.1 else w.2))]
  apply Finset.prod_congr rfl
  intro i _
  rw [Fintype.sum_prod_type]
  by_cases hi:i.val<t
  · simp only [hi,if_true]
    calc
      _ = ∑ a : K, (x i a*delta (z i) a)*epsilon (y i) := by
        unfold epsilon
        apply Finset.sum_congr rfl
        intro a _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro b _
        ring
      _ = _ := by rw [←Finset.sum_mul,sum_delta_mul]
  · simp only [hi,if_false,mul_assoc]
    simp only [←Finset.mul_sum,sum_delta_mul,←Finset.sum_mul,epsilon]
theorem rawNeg_eq (base : K) (x y : Fin n→K→R) (t : ℕ) (z : Fin n→K) :
    rawNeg base x y t z=negCut base x y t z := by
  unfold rawNeg negCut
  rw [← Fintype.prod_sum (fun (i : Fin n) (w : K×K) => x i w.1*y i w.2*delta (z i) (if i.val<t then w.1 else if i.val=t then base else w.2))]
  apply Finset.prod_congr rfl
  intro i _
  rw [Fintype.sum_prod_type]
  by_cases hi:i.val<t
  · simp only [hi,if_true]
    calc
      _ = ∑ a : K, (x i a*delta (z i) a)*epsilon (y i) := by
        unfold epsilon
        apply Finset.sum_congr rfl
        intro a _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro b _
        ring
      _ = _ := by rw [←Finset.sum_mul,sum_delta_mul]
  · by_cases he:i.val=t
    · simp only [he,lt_irrefl,if_false,if_true]
      unfold epsilon
      simp only [Finset.sum_mul,Finset.mul_sum]
      exact Finset.sum_comm
    · simp only [hi,he,if_false,mul_assoc]
      simp only [←Finset.mul_sum,sum_delta_mul,←Finset.sum_mul,epsilon]
def mergeLetters (S : Finset (Fin n)) (a b : Fin n→K) (i : Fin n) : K :=
  if i∈S then a i else b i
def merged (base : K) (S T : Finset (Fin n)) (a b : Fin n→K) (z : Fin n→K) : R :=
  tensor (markedSlot base (S∪T) (mergeLetters S a b)) z
def posOK (S T : Finset (Fin n)) (t : ℕ) : Prop :=
  (∀ i∈S,i.val<t) ∧ (∀ i∈T,t ≤ i.val)
def negOK (S T : Finset (Fin n)) (t : ℕ) : Prop :=
  (∀ i∈S,i.val<t) ∧ (∀ i∈T,t < i.val)
instance (S T : Finset (Fin n)) (t : ℕ) : Decidable (posOK S T t) := by unfold posOK; infer_instance
instance (S T : Finset (Fin n)) (t : ℕ) : Decidable (negOK S T t) := by unfold negOK; infer_instance
theorem pos_marked (base : K) (S T : Finset (Fin n)) (a b : Fin n→K) (t : ℕ) (z : Fin n→K) :
    posCut (markedSlot base S a) (markedSlot base T b) t z =
      (if posOK S T t then merged base S T a b z else 0 : R) := by
  classical
  by_cases h:posOK S T t
  · rw [if_pos h]
    unfold posCut merged tensor
    apply Finset.prod_congr rfl
    intro i _
    by_cases hi:i.val<t
    · have ht : i∉T := fun hm => (not_le_of_gt hi) (h.2 i hm)
      rw [if_pos hi,epsilon_marked,if_neg ht,mul_one]
      by_cases hs:i∈S <;> simp [markedSlot,mergeLetters,hs,ht]
    · have hs : i∉S := fun hm => hi (h.1 i hm)
      rw [if_neg hi,epsilon_marked,if_neg hs,one_mul]
      by_cases ht:i∈T <;> simp [markedSlot,mergeLetters,hs,ht]
  · rw [if_neg h]
    unfold posOK at h
    rw [not_and_or] at h
    push Not at h
    unfold posCut
    rcases h with ⟨i,hi,ht⟩|⟨i,hi,ht⟩
    · apply Finset.prod_eq_zero (Finset.mem_univ i)
      rw [if_neg (not_lt.mpr ht),epsilon_marked,if_pos hi,zero_mul]
    · apply Finset.prod_eq_zero (Finset.mem_univ i)
      rw [if_pos ht,epsilon_marked,if_pos hi,mul_zero]
theorem neg_marked (base : K) (S T : Finset (Fin n)) (a b : Fin n→K) (t : ℕ) (z : Fin n→K) :
    negCut base (markedSlot base S a) (markedSlot base T b) t z =
      (if negOK S T t then merged base S T a b z else 0 : R) := by
  classical
  by_cases h:negOK S T t
  · rw [if_pos h]
    unfold negCut merged tensor
    apply Finset.prod_congr rfl
    intro i _
    by_cases hi:i.val<t
    · have ht : i∉T := fun hm => (not_lt_of_ge (Nat.le_of_lt hi)) (h.2 i hm)
      rw [if_pos hi,epsilon_marked,if_neg ht,mul_one]
      by_cases hs:i∈S <;> simp [markedSlot,mergeLetters,hs,ht]
    · have hs : i∉S := fun hm => hi (h.1 i hm)
      by_cases he:i.val=t
      · have ht : i∉T := fun hm => (not_lt_of_ge (by omega : i.val≤t)) (h.2 i hm)
        rw [if_neg hi,if_pos he,epsilon_marked,epsilon_marked,if_neg hs,if_neg ht,one_mul,one_mul]
        simp [markedSlot,hs,ht]
      · rw [if_neg hi,if_neg he,epsilon_marked,if_neg hs,one_mul]
        by_cases ht:i∈T <;> simp [markedSlot,mergeLetters,hs,ht]
  · rw [if_neg h]
    unfold negOK at h
    rw [not_and_or] at h
    push Not at h
    unfold negCut
    rcases h with ⟨i,hi,ht⟩|⟨i,hi,ht⟩
    · apply Finset.prod_eq_zero (Finset.mem_univ i)
      rw [if_neg (not_lt.mpr ht)]
      split <;> simp [epsilon_marked,hi]
    · apply Finset.prod_eq_zero (Finset.mem_univ i)
      rcases lt_or_eq_of_le ht with hl|he
      · rw [if_pos hl,epsilon_marked,if_pos hi,mul_zero]
      · rw [if_neg (by omega : ¬i.val<t),if_pos he,epsilon_marked,epsilon_marked,if_pos hi,mul_zero,zero_mul]
def lowerCut (S : Finset (Fin n)) : ℕ :=
  (insert 0 (S.image fun i => i.val+1)).max' ⟨0,Finset.mem_insert_self _ _⟩
def upperCut (T : Finset (Fin n)) : ℕ :=
  (insert n (T.image fun i => i.val)).min' ⟨n,Finset.mem_insert_self _ _⟩
theorem lower_iff (S : Finset (Fin n)) (t : ℕ) : lowerCut S≤t ↔ ∀ i∈S,i.val<t := by
  classical
  constructor
  · intro h i hi
    have hh : i.val+1∈insert 0 (S.image fun i => i.val+1) := Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hi)
    have h2 := Finset.le_max' _ _ hh
    change i.val+1≤lowerCut S at h2
    omega
  · intro h
    apply Finset.max'_le
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl|hj
    · omega
    · obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hj
      have hh := h i hi
      omega
theorem upper_iff (T : Finset (Fin n)) (t : ℕ) :
    t≤upperCut T ↔ t≤n ∧ (∀ i∈T,t ≤ i.val) := by
  classical
  constructor
  · intro h
    constructor
    · exact h.trans (Finset.min'_le _ _ (Finset.mem_insert_self _ _))
    · intro i hi
      have hh : i.val∈insert n (T.image fun i => i.val) := Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hi)
      exact h.trans (Finset.min'_le _ _ hh)
  · rintro ⟨hn,h⟩
    apply Finset.le_min'
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl|hj
    · exact hn
    · obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hj
      exact h i hi
theorem strict_upper_iff (T : Finset (Fin n)) (t : ℕ) :
    t<upperCut T ↔ t<n ∧ (∀ i∈T,t < i.val) := by
  rw [← Nat.succ_le_iff,upper_iff]
  simp only [Nat.succ_le_iff]
theorem pos_threshold (S T : Finset (Fin n)) {t : ℕ} (ht : t≤n) :
    posOK S T t ↔ lowerCut S≤t ∧ t≤upperCut T := by
  unfold posOK
  rw [lower_iff,upper_iff]
  tauto
theorem neg_threshold (S T : Finset (Fin n)) {t : ℕ} (ht : t<n) :
    negOK S T t ↔ lowerCut S≤t ∧ t<upperCut T := by
  unfold negOK
  rw [lower_iff,strict_upper_iff]
  tauto
def actualCornerProduct (base : K) (x y : Fin n→K→R) (z : Fin n→K) : R :=
  (∑ t∈Finset.range (n+1), rawPos x y t z) -
  (∑ t∈Finset.range n, rawNeg base x y t z)
theorem exact_corner_monomial (base : K) (S T : Finset (Fin n)) (a b : Fin n→K) (z : Fin n→K) :
    actualCornerProduct base (markedSlot base S a) (markedSlot base T b) z =
      (if lowerCut S≤upperCut T then merged base S T a b z else 0 : R) := by
  classical
  unfold actualCornerProduct
  simp only [rawPos_eq,rawNeg_eq,pos_marked,neg_marked]
  rw [←Finset.sum_filter,←Finset.sum_filter]
  have hupper : upperCut T≤n := Finset.min'_le _ _ (Finset.mem_insert_self _ _)
  have hpos : (Finset.range (n+1)).filter (posOK S T) = Finset.Ico (lowerCut S) (upperCut T+1) := by
    ext t
    simp only [Finset.mem_filter,Finset.mem_range,Finset.mem_Ico]
    constructor
    · rintro ⟨ht,hh⟩
      have he := (pos_threshold S T (by omega : t≤n)).mp hh
      omega
    · intro hh
      have ht : t≤n := by omega
      exact ⟨by omega,(pos_threshold S T ht).mpr (by omega)⟩
  have hneg : (Finset.range n).filter (negOK S T) = Finset.Ico (lowerCut S) (upperCut T) := by
    ext t
    simp only [Finset.mem_filter,Finset.mem_range,Finset.mem_Ico]
    constructor
    · rintro ⟨ht,hh⟩
      exact (neg_threshold S T ht).mp hh
    · intro hh
      have ht : t<n := by omega
      exact ⟨ht,(neg_threshold S T ht).mpr hh⟩
  rw [hpos,hneg]
  simp only [Finset.sum_const,Nat.card_Ico,nsmul_eq_mul]
  by_cases h:lowerCut S≤upperCut T
  · rw [if_pos h,show upperCut T+1-lowerCut S=(upperCut T-lowerCut S)+1 by omega]
    push_cast
    ring
  · rw [if_neg h,show upperCut T+1-lowerCut S=0 by omega,show upperCut T-lowerCut S=0 by omega]
    simp
def standardTensor (a : Fin n→K) : Fin n→K→R := fun i z => delta z (a i)
@[simp] theorem epsilon_standard (a : Fin n→K) (i : Fin n) : epsilon (standardTensor a i : K→R)=1 := epsilon_delta _
theorem standard_pos (a b z : Fin n→K) (t : ℕ) :
    rawPos (standardTensor a : Fin n→K→R) (standardTensor b) t z =
    ∏ i : Fin n, delta (z i) (if i.val<t then a i else b i) := by
  rw [rawPos_eq]
  unfold posCut
  apply Finset.prod_congr rfl
  intro i _
  by_cases hi:i.val<t <;> simp [standardTensor,hi]
theorem standard_neg (base : K) (a b z : Fin n→K) (t : ℕ) :
    rawNeg base (standardTensor a : Fin n→K→R) (standardTensor b) t z =
    ∏ i : Fin n, delta (z i) (if i.val<t then a i else if i.val=t then base else b i) := by
  rw [rawNeg_eq]
  unfold negCut
  apply Finset.prod_congr rfl
  intro i _
  by_cases hi:i.val<t
  · simp [standardTensor,hi]
  · by_cases he:i.val=t
    · simp [he]
    · simp [standardTensor,hi,he]
theorem left_unit_cut (base : K) (y : Fin n→K→R) (z : Fin n→K) (t : ℕ) :
    rawPos (standardTensor (fun _ => base)) y (t+1) z =
      rawNeg base (standardTensor (fun _ => base)) y t z := by
  rw [rawPos_eq,rawNeg_eq]
  unfold posCut negCut
  apply Finset.prod_congr rfl
  intro i _
  rcases lt_trichotomy i.val t with h|h|h
  · simp [standardTensor,h,show i.val<t+1 by omega]
  · simp [standardTensor,h,mul_comm]
  · have hn : ¬i.val<t+1 := by omega
    simp [hn,show ¬i.val<t by omega,show i.val≠t by omega]
theorem right_unit_cut (base : K) (x : Fin n→K→R) (z : Fin n→K) (t : ℕ) :
    rawPos x (standardTensor (fun _ => base)) t z =
      rawNeg base x (standardTensor (fun _ => base)) t z := by
  rw [rawPos_eq,rawNeg_eq]
  unfold posCut negCut
  apply Finset.prod_congr rfl
  intro i _
  rcases lt_trichotomy i.val t with h|h|h
  · simp [h]
  · simp [standardTensor,h]
  · simp [standardTensor,show ¬i.val<t by omega,show i.val≠t by omega]
theorem actual_left_corner_unit (base : K) (y : Fin n→K→R) (z : Fin n→K) :
    actualCornerProduct base (standardTensor (fun _ => base)) y z=tensor y z := by
  unfold actualCornerProduct
  rw [show n+1=1+n by omega,Finset.sum_range_add]
  simp only [Finset.sum_range_one]
  have hh : ∀ t,rawPos (standardTensor (fun _ => base)) y (1+t) z =
      rawNeg base (standardTensor (fun _ => base)) y t z := by
    intro t
    rw [Nat.add_comm]
    exact left_unit_cut base y z t
  simp only [hh,add_sub_cancel_right]
  rw [rawPos_eq]
  simp [posCut,tensor]
theorem actual_right_corner_unit (base : K) (x : Fin n→K→R) (z : Fin n→K) :
    actualCornerProduct base x (standardTensor (fun _ => base)) z=tensor x z := by
  unfold actualCornerProduct
  rw [Finset.sum_range_succ]
  have hh : ∀ t,rawNeg base x (standardTensor (fun _ => base)) t z =
      rawPos x (standardTensor (fun _ => base)) t z := by
    intro t; exact (right_unit_cut base x z t).symm
  simp only [hh,add_comm,add_sub_cancel_right]
  rw [rawPos_eq]
  unfold posCut tensor
  apply Finset.prod_congr rfl
  intro i _
  simp [i.isLt]
#print axioms epsilon_marked
#print axioms rawPos_eq
#print axioms rawNeg_eq
#print axioms pos_marked
#print axioms neg_marked
#print axioms lower_iff
#print axioms upper_iff
#print axioms strict_upper_iff
#print axioms pos_threshold
#print axioms neg_threshold
#print axioms exact_corner_monomial
#print axioms standard_pos
#print axioms standard_neg
#print axioms left_unit_cut
#print axioms right_unit_cut
#print axioms actual_left_corner_unit
#print axioms actual_right_corner_unit
end HypermatrixCutFormal
