import Mathlib
import DualDPFullFormal
namespace DualDP
theorem potential_positive (h k d : Nat) (hh : 0<h) : 0 < potential h k d := by
  induction k generalizing d with
  | zero => simp [potential]
  | succ k ih =>
    unfold potential
    split
    next hd =>
      have hd0 : (0:Int) ≤ (d:Int) := by omega
      have hc : (0:Int) < 2*(h:Int)-2*(d:Int) := by omega
      have H₁ := Int.mul_nonneg hd0 (potential_nonneg h k d)
      have H₂ := Int.mul_pos hc (ih (d+1))
      omega
    next hd =>
      exact Int.pow_pos (by omega)

theorem potential_strict_adj (h k d : Nat) (hh : 0<h) (hk : 0<k) (hd : d<h) :
  potential h k (d+1) < potential h k d := by
  cases k with
  | zero => omega
  | succ k =>
    rw [potential_step h k d (by omega),potential_step h k (d+1) (by omega)]
    have H₁ := Int.mul_le_mul_of_nonneg_left (potential_adj h k d) (show (0:Int) ≤ (d:Int) by omega)
    have H₂ := Int.mul_le_mul_of_nonneg_left (potential_adj h k (d+1)) (show (0:Int) ≤ 2*(h:Int)-2*((d+1:Nat):Int) by omega)
    have H₃ := potential_positive h k (d+1) hh
    simp only [Int.ofNat_add,Int.ofNat_one] at *
    simp only [Int.mul_add,Int.add_mul,Int.sub_mul,Int.mul_one,Int.one_mul] at *
    omega

theorem potential_step_strict_over (h k d : Nat) (hh : 0<h) (hd : h<d) :
  (d:Int)*potential h k d + (2*(h:Int)-2*(d:Int))*potential h k (d+1) < potential h (k+1) d := by
  rw [potential_cap h (k+1) d (by omega),potential_cap h k d (by omega),potential_cap h k (d+1) (by omega)]
  have H := Int.mul_lt_mul_of_pos_right (show 2*(h:Int)-(d:Int) < (h:Int) by omega) (Int.pow_pos (m:=k) (show (0:Int)<(h:Int) by omega))
  rw [Int.pow_succ,Int.mul_comm ((h:Int)^k)]
  simp only [Int.sub_mul,Int.mul_assoc] at H ⊢
  omega

theorem local_update_strict_small (h k d w b : Nat) (hh : 0<h) (hk : 0<k)
  (hd : d<h) (hb : b<d) :
    (2*(h:Int)-(w:Int)-(b:Int))*potential h k (d+1)+(b:Int)*potential h k d <
      potential h (k+1) d + corr (potential h k) d w := by
  have M := Int.mul_lt_mul_of_pos_right (show (b:Int)<(d:Int) by omega)
    (show 0 < potential h k d-potential h k (d+1) by
      have H := potential_strict_adj h k d hh hk hd
      omega)
  have P := potential_step_bound h k d
  unfold corr
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc] at M P ⊢
  omega

theorem local_update_strict_over (h k d w b : Nat) (hh : 0<h) (hd : h<d) (hb : b≤d) :
    (2*(h:Int)-(w:Int)-(b:Int))*potential h k (d+1)+(b:Int)*potential h k d <
      potential h (k+1) d + corr (potential h k) d w := by
  have M := Int.mul_le_mul_of_nonneg_right (show (b:Int) ≤ (d:Int) by omega)
    (show 0 ≤ potential h k d - potential h k (d+1) by have H := potential_adj h k d; omega)
  have P := potential_step_strict_over h k d hh hd
  unfold corr
  simp only [Int.mul_sub,Int.sub_mul,Int.mul_assoc] at M P ⊢
  omega

theorem corr_pair_strict (h k d e : Nat) (hh : 0<h) (hk : 0<k)
    (hd : d+1<h) (he : d<e) :
    corr (potential h k) d e + corr (potential h k) e d < 0 := by
  have H₁ : potential h k (d+2) < potential h k (d+1) := by
    simpa [Nat.add_assoc] using potential_strict_adj h k (d+1) hh hk hd
  have H₂ := potential_anti h k (d+2) (e+1) (by omega)
  have H := Int.mul_neg_of_neg_of_pos (show (d:Int)-(e:Int)<0 by omega)
    (show 0<potential h k (d+1)-potential h k (e+1) by omega)
  unfold corr
  simp only [Int.mul_sub,Int.sub_mul] at H ⊢
  omega
end DualDP
#print axioms DualDP.potential_positive
#print axioms DualDP.potential_strict_adj
#print axioms DualDP.potential_step_strict_over
#print axioms DualDP.local_update_strict_small
#print axioms DualDP.local_update_strict_over
#print axioms DualDP.corr_pair_strict
namespace DualDP

theorem row_col_strict (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d) (d e : Nat)
    (ds : List Nat) (he : e ∈ ds) (hs : corr g d e + corr g e d < 0) :
    rowSum g d ds + colSum g d ds < 0 := by
  induction ds with
  | nil => simp at he
  | cons a ds ih =>
    rw [rowSum,colSum]
    rcases List.mem_cons.mp he with h | h
    · subst a
      have H := row_col_nonpos g hg d ds
      omega
    · have H := corr_pair_nonpos g hg d a
      have H' := ih h
      omega

theorem total_correction_strict (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d)
    (d e : Nat) (ds : List Nat) (hd : d ∈ ds) (he : e ∈ ds)
    (hs : corr g d e + corr g e d < 0) : doubleSum g ds ds < 0 := by
  induction ds with
  | nil => simp at hd
  | cons a ds ih =>
    rw [doubleSum,rowSum,doubleSum_cons_right]
    have H0 : corr g a a = 0 := by simp [corr]
    rw [H0]
    rcases List.mem_cons.mp hd with h | h
    · subst a
      have hn : e ≠ d := by intro heq; subst e; simp [corr] at hs
      have he' : e ∈ ds := by rcases List.mem_cons.mp he with H|H; exact False.elim (hn H); exact H
      have H := row_col_strict g hg d e ds he' hs
      have H' := total_correction_nonpos g hg ds
      omega
    · rcases List.mem_cons.mp he with h' | h'
      · subst a
        have hs' : corr g e d + corr g d e < 0 := by omega
        have H := row_col_strict g hg e d ds h hs'
        have H' := total_correction_nonpos g hg ds
        omega
      · have H := row_col_nonpos g hg a ds
        have H' := ih h h'
        omega
end DualDP
#print axioms DualDP.row_col_strict
#print axioms DualDP.total_correction_strict

namespace DualDP

theorem sum_first_bounds_strict (f g : Nat → Int) (allDS ds : List Nat)
    (C K S : Int)
    (H : ∀ w ∈ ds, (K-1)*C ≤ S-f w+colSum g w allDS)
    (Hs : ∃ w ∈ ds, (K-1)*C < S-f w+colSum g w allDS) :
    (ds.length:Int)*((K-1)*C) < (ds.length:Int)*S-sumF f ds+sumColumns g allDS ds := by
  induction ds with
  | nil => simp at Hs
  | cons w ws ih =>
    obtain ⟨v,hv,hstrict⟩ := Hs
    have Hw := H w (by simp)
    have Hws : ∀ x ∈ ws, (K-1)*C ≤ S-f x+colSum g x allDS := by
      intro x hx
      exact H x (List.mem_cons_of_mem w hx)
    rcases List.mem_cons.mp hv with he|hv'
    · subst v
      have Htail := sum_first_bounds f g allDS ws C K S Hws
      simp only [List.length_cons, Int.ofNat_succ, Int.add_mul, Int.one_mul, sumF, sumColumns] at *
      omega
    · have Htail := ih Hws ⟨v,hv',hstrict⟩
      simp only [List.length_cons, Int.ofNat_succ, Int.add_mul, Int.one_mul, sumF, sumColumns] at *
      omega

theorem averaging_equality (f g : Nat → Int) (ds : List Nat) (C : Int)
    (hlen : 2 ≤ ds.length)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d)
    (H : ∀ w ∈ ds, ((ds.length:Int)-1)*C ≤
      sumF f ds-f w+colSum g w ds)
    (Heq : (ds.length:Int)*C = sumF f ds) :
    doubleSum g ds ds = 0 ∧ ∀ w ∈ ds, ((ds.length:Int)-1)*C =
      sumF f ds-f w+colSum g w ds := by
  have HS := sum_first_bounds f g ds ds C (ds.length:Int) (sumF f ds) H
  rw [sumColumns_eq_double] at HS
  have HC := total_correction_nonpos g hg ds
  have Hzero : doubleSum g ds ds = 0 := by
    rw [← Heq] at HS
    simp only [Int.sub_mul,Int.mul_sub,Int.one_mul] at HS
    rw [Int.mul_comm (ds.length:Int) C] at HS
    simp only [← Int.mul_assoc] at HS
    -- Normalize the remaining product with distributivity.
    rw [Int.mul_comm C (ds.length:Int)] at HS
    omega
  refine ⟨Hzero,?_⟩
  intro w hw
  have Hw := H w hw
  by_cases He : ((ds.length:Int)-1)*C = sumF f ds-f w+colSum g w ds
  · exact He
  exfalso
  have Hstrict : ((ds.length:Int)-1)*C < sumF f ds-f w+colSum g w ds := by omega
  have HH := sum_first_bounds_strict f g ds ds C (ds.length:Int) (sumF f ds) H ⟨w,hw,Hstrict⟩
  rw [sumColumns_eq_double,Hzero,← Heq] at HH
  simp only [Int.sub_mul,Int.mul_sub,Int.one_mul] at HH
  omega

end DualDP
#print axioms DualDP.sum_first_bounds_strict
#print axioms DualDP.averaging_equality


namespace DualDPRigidity
open DualDP CoverCount

def forbiddenSize {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) : Nat :=
  (blockedList C S.blocked v).length

def allowed {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) : List Nat :=
  C.pal.filter (fun a => !S.blocked v a)

theorem erase_absent (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices) :
    v ∉ S.vertices.erase v :=
  (List.nodup_cons.mp ((List.perm_cons_erase hv).nodup_iff.mp S.nd)).1

def cols {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices) : List Column :=
  concreteColumns C S.blocked v (S.vertices.erase v) (erase_absent S v hv)

def eqState {h} (C : ConcreteCover h) (S : ConcreteState) : Prop :=
  (S.vertices.length:Int)*concreteCount C S = sumF (potential h S.vertices.length) (concreteSizes C S)

def firstBound {h} (C : ConcreteCover h) (S : ConcreteState) (w : Nat) : Int :=
  sumF (potential h S.vertices.length) (concreteSizes C S) -
    potential h S.vertices.length w +
    colSum (potential h (S.vertices.length-1)) w (concreteSizes C S)

theorem allowed_nd {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) :
    (allowed C S v).Nodup := filter_nodup_nat _ _ C.pal_nd

theorem forbidden_le_pal {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) :
    forbiddenSize C S v ≤ 2*h := by
  unfold forbiddenSize blockedList
  rw [← C.pal_len]
  exact List.length_filter_le _ _

theorem allowed_len {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) :
    (allowed C S v).length = 2*h - forbiddenSize C S v := by
  have H := filter_complement_length (S.blocked v) C.pal
  have H' := C.pal_len
  unfold allowed forbiddenSize blockedList
  omega

theorem cols_len {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices) :
    (cols C S v hv).length = S.vertices.length-1 := by
  have H := concreteColumns_sizes C S.blocked v (S.vertices.erase v) (erase_absent S v hv)
  have H' := congrArg List.length H
  simp only [columnSizes,List.length_map,List.length_erase_of_mem hv] at H'
  exact H'

theorem child_len {h} (C : ConcreteCover h) (S : ConcreteState) (v a : Nat) (hv : v ∈ S.vertices) :
    (childState S C v a).vertices.length = S.vertices.length-1 := by
  simp [childState,List.length_erase_of_mem hv]

theorem child_sizes {h} (C : ConcreteCover h) (S : ConcreteState) (v a : Nat)
    (hv : v ∈ S.vertices) (ha : a ∈ allowed C S v) :
    concreteSizes C (childState S C v a) = updatedSizes (cols C S v hv) a := by
  exact (concreteColumns_update C S.blocked v a (List.mem_filter.mp ha).1 _ (erase_absent S v hv)).symm

theorem first_count {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices) :
    concreteCount C S = sumCount (concreteCount C) (childState S C v) (allowed C S v) := by
  unfold concreteCount
  rw [cover_perm C.pal S.blocked C.bad (List.perm_cons_erase hv) S.nd,
    cover_branch C.pal _ S.blocked C.bad C.symmetric v (erase_absent S v hv), tsum_filter_blocked]
  exact int_tsum_eq_sumCount (allowed C S v) (fun st => coverCount C.pal st.vertices st.blocked C.bad) (childState S C v)

theorem sumF_perm (f : Nat → Int) {l m : List Nat} (p : l.Perm m) :
    sumF f l = sumF f m := by
  induction p with
  | nil => rfl
  | cons a p ih => simp [sumF,ih]
  | swap a b l => simp only [sumF]; omega
  | trans p q ihp ihq => exact ihp.trans ihq

theorem sizes_perm {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices) :
    (concreteSizes C S).Perm (forbiddenSize C S v :: columnSizes (cols C S v hv)) := by
  have H := (List.perm_cons_erase hv).map (fun w => forbiddenSize C S w)
  unfold concreteSizes forbiddenSize at H ⊢
  rw [show columnSizes (cols C S v hv) = _ by exact concreteColumns_sizes C S.blocked v _ (erase_absent S v hv)]
  exact H

theorem first_columns_upper {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices)
    (hn : 2 ≤ S.vertices.length) :
    columnPotential (potential h (S.vertices.length-1)) (allowed C S v) (cols C S v hv)
      ≤ firstBound C S (forbiddenSize C S v) := by
  have HC := columnPotential_bound h (S.vertices.length-1) (forbiddenSize C S v)
    (allowed C S v) (cols C S v hv) (allowed_nd C S v) (forbidden_le_pal C S v) (allowed_len C S v)
  rw [show S.vertices.length-1+1=S.vertices.length by omega] at HC
  have P := sizes_perm C S v hv
  have HF := sumF_perm (potential h S.vertices.length) P
  have HG := sumF_perm (fun d => corr (potential h (S.vertices.length-1)) d (forbiddenSize C S v)) P
  rw [← colSum_as_sumF,← colSum_as_sumF] at HG
  simp only [colSum,corr,sub_self,zero_mul,zero_add] at HG
  simp only [sumF] at HF
  unfold firstBound
  omega

theorem first_branches_lower {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices)
    (hn : 2 ≤ S.vertices.length) :
    ((S.vertices.length:Int)-1)*concreteCount C S ≤
      branchPotential (potential h (S.vertices.length-1)) (cols C S v hv) (allowed C S v) := by
  have H : ∀ a ∈ allowed C S v, ((S.vertices.length:Int)-1)*concreteCount C (childState S C v a) ≤
      sumF (potential h (S.vertices.length-1)) (updatedSizes (cols C S v hv) a) := by
    intro a ha
    have H := concrete_cover_upper C (childState S C v a) (by rw [child_len C S v a hv]; omega)
    rw [child_len C S v a hv,child_sizes C S v a hv ha,Int.ofNat_sub (show 1 ≤ S.vertices.length by omega),Int.ofNat_one] at H
    exact H
  rw [first_count C S v hv]
  exact sum_branch_counts (concreteCount C) _ _ _ _ _ H

theorem first_upper {h} (C : ConcreteCover h) (S : ConcreteState) (w : Nat) (hw : w ∈ concreteSizes C S)
    (hn : 2 ≤ S.vertices.length) :
    ((S.vertices.length:Int)-1)*concreteCount C S ≤ firstBound C S w := by
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw
  have H := first_branches_lower C S v hv hn
  rw [branchPotential_eq_columnPotential] at H
  exact H.trans (first_columns_upper C S v hv hn)

end DualDPRigidity

namespace DualDPRigidity
open DualDP CoverCount

theorem branch_eq_each {α : Type} (count : α → Int) (child : Nat → α)
    (g : Nat → Int) (cols : List Column) (allowed : List Nat) (K : Int)
    (H : ∀ a ∈ allowed, K*count (child a) ≤ sumF g (updatedSizes cols a))
    (Heq : K*sumCount count child allowed = branchPotential g cols allowed) :
    ∀ a ∈ allowed, K*count (child a) = sumF g (updatedSizes cols a) := by
  induction allowed with
  | nil => simp
  | cons b bs ih =>
    have Hb := H b (by simp)
    have Htail : ∀ a ∈ bs, K*count (child a) ≤ sumF g (updatedSizes cols a) :=
      fun a ha => H a (by simp [ha])
    have HtailSum := sum_branch_counts count child g cols bs K Htail
    simp only [sumCount,branchPotential,Int.mul_add] at Heq
    have Eb : K*count (child b) = sumF g (updatedSizes cols b) := by omega
    have Etail : K*sumCount count child bs = branchPotential g cols bs := by omega
    intro a ha
    rcases List.mem_cons.mp ha with h|h
    · subst a; exact Eb
    · exact ih Htail Etail a h

theorem columns_eq_each (h k w : Nat) (allowed : List Nat) (cols : List Column)
    (ha : allowed.Nodup) (hw : w ≤ 2*h) (hl : allowed.length = 2*h-w)
    (Heq : columnPotential (potential h k) allowed cols =
      sumF (potential h (k+1)) (columnSizes cols) + colSum (potential h k) w (columnSizes cols)) :
    ∀ c ∈ cols, sumUpdated (potential h k) c.forbidden (allowed.map c.matchLabel) =
      potential h (k+1) c.forbidden.length + corr (potential h k) c.forbidden.length w := by
  induction cols with
  | nil => simp
  | cons c cs ih =>
    have Hhead := matching_update_bound h k w c.matchLabel allowed c.forbidden c.injective ha hw hl
    have Htail := columnPotential_bound h k w allowed cs ha hw hl
    unfold columnSizes at Htail
    simp only [columnPotential,columnSizes,List.map_cons,sumF,colSum] at Heq
    have Ehead : sumUpdated (potential h k) c.forbidden (allowed.map c.matchLabel) =
      potential h (k+1) c.forbidden.length + corr (potential h k) c.forbidden.length w := by omega
    have Etail : columnPotential (potential h k) allowed cs =
      sumF (potential h (k+1)) (columnSizes cs) + colSum (potential h k) w (columnSizes cs) := by
      unfold columnSizes
      omega
    intro d hd
    rcases List.mem_cons.mp hd with h|h
    · subst d; exact Ehead
    · exact ih Etail d h

theorem matching_update_expression (h k w : Nat) (allowed forbidden : List Nat) (f : Nat → Nat)
    (hw : w ≤ 2*h) (hl : allowed.length = 2*h-w) :
    sumUpdated (potential h k) forbidden (allowed.map f) =
      (2*(h:Int)-(w:Int)-(hitCount (allowed.map f) forbidden:Int))*potential h k (forbidden.length+1) +
      (hitCount (allowed.map f) forbidden:Int)*potential h k forbidden.length := by
  rw [sumUpdated_identity, List.length_map,hl,Int.ofNat_sub hw]
  push_cast
  rfl

theorem column_exists {h} (C : ConcreteCover h) (B : Nat → Nat → Bool)
    (v : Nat) (vs : List Nat) (hv : v ∉ vs) (w : Nat) (hw : w ∈ vs) :
    ∃ c ∈ concreteColumns C B v vs hv, c.forbidden = blockedList C B w ∧ c.matchLabel = C.matchLabel v w := by
  induction vs with
  | nil => simp at hw
  | cons a as ih =>
    simp only [concreteColumns,List.mem_cons]
    rcases List.mem_cons.mp hw with h|h
    · subst a
      exact ⟨_,Or.inl rfl,rfl,rfl⟩
    · obtain ⟨c,hc,hf,hm⟩ := ih (by intro H; apply hv; simp [H]) h
      exact ⟨c,Or.inr hc,hf,hm⟩

theorem other_vertex (S : ConcreteState) (v : Nat) (hv : v ∈ S.vertices)
    (hn : 2 ≤ S.vertices.length) :
    ∃ w ∈ S.vertices, w ≠ v := by
  have Hlen := List.length_erase_of_mem hv
  have Hnon : S.vertices.erase v ≠ [] := by
    intro H
    rw [H] at Hlen
    simp at Hlen
    omega
  obtain ⟨w,hw⟩ := List.exists_mem_of_ne_nil _ Hnon
  have Hne : w ≠ v := by
    intro H
    subst w
    exact erase_absent S v hv hw
  exact ⟨w,(List.mem_erase_of_ne Hne).mp hw,Hne⟩

end DualDPRigidity

namespace DualDPRigidity
open DualDP CoverCount

theorem state_averaging_eq {h} (C : ConcreteCover h) (S : ConcreteState)
    (hn : 2 ≤ S.vertices.length) (he : eqState C S) :
    doubleSum (potential h (S.vertices.length-1)) (concreteSizes C S) (concreteSizes C S)=0 ∧
      ∀ w ∈ concreteSizes C S, ((S.vertices.length:Int)-1)*concreteCount C S = firstBound C S w := by
  have Hlen : (concreteSizes C S).length = S.vertices.length := List.length_map _
  have H := averaging_equality (potential h S.vertices.length) (potential h (S.vertices.length-1))
      (concreteSizes C S) (concreteCount C S) (by omega) (potential_anti h (S.vertices.length-1))
      (by intro w hw; rw [Hlen]; exact first_upper C S w hw hn)
      (by rw [Hlen]; exact he)
  simpa [Hlen,firstBound] using H

theorem first_expression_eq {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat)
    (hv : v ∈ S.vertices) :
    sumF (potential h S.vertices.length) (columnSizes (cols C S v hv)) +
      colSum (potential h (S.vertices.length-1)) (forbiddenSize C S v) (columnSizes (cols C S v hv)) =
    firstBound C S (forbiddenSize C S v) := by
  have P := sizes_perm C S v hv
  have HF := sumF_perm (potential h S.vertices.length) P
  have HG := sumF_perm (fun d => corr (potential h (S.vertices.length-1)) d (forbiddenSize C S v)) P
  rw [← colSum_as_sumF,← colSum_as_sumF] at HG
  simp only [colSum,corr,sub_self,zero_mul,zero_add] at HG
  simp only [sumF] at HF
  unfold firstBound
  omega

theorem branch_tight {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat)
    (hv : v ∈ S.vertices) (hn : 2 ≤ S.vertices.length) (he : eqState C S) :
    ( (S.vertices.length:Int)-1)*concreteCount C S =
      branchPotential (potential h (S.vertices.length-1)) (cols C S v hv) (allowed C S v) ∧
    columnPotential (potential h (S.vertices.length-1)) (allowed C S v) (cols C S v hv) =
      firstBound C S (forbiddenSize C S v) := by
  have Hlow := first_branches_lower C S v hv hn
  have Hup := first_columns_upper C S v hv hn
  have Hmem : forbiddenSize C S v ∈ concreteSizes C S := List.mem_map.mpr ⟨v,hv,rfl⟩
  have Heq := (state_averaging_eq C S hn he).2 _ Hmem
  rw [branchPotential_eq_columnPotential] at Hlow ⊢
  omega

theorem child_eq_state {h} (C : ConcreteCover h) (S : ConcreteState) (v a : Nat)
    (hv : v ∈ S.vertices) (ha : a ∈ allowed C S v)
    (hn : 2 ≤ S.vertices.length) (he : eqState C S) :
    eqState C (childState S C v a) := by
  have H : ∀ b ∈ allowed C S v, ((S.vertices.length:Int)-1)*concreteCount C (childState S C v b) ≤
      sumF (potential h (S.vertices.length-1)) (updatedSizes (cols C S v hv) b) := by
    intro b hb
    have H := concrete_cover_upper C (childState S C v b) (by rw [child_len C S v b hv]; omega)
    rw [child_len C S v b hv,child_sizes C S v b hv hb,Int.ofNat_sub (show 1 ≤ S.vertices.length by omega),Int.ofNat_one] at H
    exact H
  have E := (branch_tight C S v hv hn he).1
  rw [first_count C S v hv] at E
  have Ha := branch_eq_each (concreteCount C) _ _ _ _ _ H E a ha
  unfold eqState
  rw [child_len C S v a hv,child_sizes C S v a hv ha,Int.ofNat_sub (show 1 ≤ S.vertices.length by omega),Int.ofNat_one]
  exact Ha

theorem edge_update_tight {h} (C : ConcreteCover h) (S : ConcreteState) (v w : Nat)
    (hv : v ∈ S.vertices) (hw : w ∈ S.vertices) (hne : w ≠ v)
    (hn : 2 ≤ S.vertices.length) (he : eqState C S) :
    sumUpdated (potential h (S.vertices.length-1)) (blockedList C S.blocked w)
      ((allowed C S v).map (C.matchLabel v w)) =
      potential h S.vertices.length (forbiddenSize C S w) +
      corr (potential h (S.vertices.length-1)) (forbiddenSize C S w) (forbiddenSize C S v) := by
  have E := (branch_tight C S v hv hn he).2
  rw [← first_expression_eq C S v hv] at E
  have hn' : S.vertices.length-1+1=S.vertices.length := by omega
  have E' : columnPotential (potential h (S.vertices.length-1)) (allowed C S v) (cols C S v hv) =
      sumF (potential h (S.vertices.length-1+1)) (columnSizes (cols C S v hv)) +
      colSum (potential h (S.vertices.length-1)) (forbiddenSize C S v) (columnSizes (cols C S v hv)) := by
    rw [hn']; exact E
  obtain ⟨c,hc,hf,hm⟩ := column_exists C S.blocked v (S.vertices.erase v) (erase_absent S v hv) w
      ((List.mem_erase_of_ne hne).mpr hw)
  have H := columns_eq_each h (S.vertices.length-1) (forbiddenSize C S v) (allowed C S v) (cols C S v hv)
    (allowed_nd C S v) (forbidden_le_pal C S v) (allowed_len C S v) E' c hc
  rw [hf,hm,hn'] at H
  exact H

theorem edge_hit_tight {h} (C : ConcreteCover h) (S : ConcreteState) (v w : Nat)
    (hv : v ∈ S.vertices) (hw : w ∈ S.vertices) (hne : w ≠ v)
    (hh : 0<h) (hn : 2 ≤ S.vertices.length) (he : eqState C S)
    (hd : forbiddenSize C S w < h) :
    hitCount ((allowed C S v).map (C.matchLabel v w)) (blockedList C S.blocked w) =
      forbiddenSize C S w := by
  have H := edge_update_tight C S v w hv hw hne hn he
  rw [matching_update_expression h (S.vertices.length-1) (forbiddenSize C S v) _ _ _
    (forbidden_le_pal C S v) (allowed_len C S v)] at H
  have HB := hitCount_le ((allowed C S v).map (C.matchLabel v w)) (blockedList C S.blocked w)
      (injective_map_nodup_nat _ _ (C.injective v w hne.symm) (allowed_nd C S v))
  by_contra HH
  have HS := local_update_strict_small h (S.vertices.length-1) (forbiddenSize C S w) (forbiddenSize C S v)
    (hitCount ((allowed C S v).map (C.matchLabel v w)) (blockedList C S.blocked w))
    hh (by omega) hd (by change _ < (blockedList C S.blocked w).length; unfold forbiddenSize at HH; omega)
  rw [show S.vertices.length-1+1=S.vertices.length by omega] at HS
  exact (ne_of_lt HS) H

theorem singleton_eq_size {h} (C : ConcreteCover h) (S : ConcreteState) (v : Nat)
    (HS : S.vertices=[v]) (he : eqState C S) (hh : 0<h) :
    forbiddenSize C S v ≤ h := by
  have HC : concreteCount C S = (allowed C S v).length := by
    unfold concreteCount allowed
    rw [HS, cover_singleton_count]
  unfold eqState at he
  have hsz : concreteSizes C S=[forbiddenSize C S v] := by simp [concreteSizes,HS,forbiddenSize]
  rw [HS,hsz,HC,allowed_len C S v] at he
  simp only [List.length_singleton,Int.ofNat_one,Int.one_mul,sumF,add_zero] at he
  by_contra H
  have Hp := potential_cap h 1 (forbiddenSize C S v) (by omega)
  rw [Hp,pow_one,Int.ofNat_sub (forbidden_le_pal C S v),Int.ofNat_mul] at he
  omega

theorem no_over {h} (C : ConcreteCover h) (S : ConcreteState) (w : Nat) (hw : w ∈ S.vertices)
    (hh : 0<h) (he : eqState C S) : forbiddenSize C S w ≤ h := by
  by_cases hn : 2 ≤ S.vertices.length
  · obtain ⟨v,hv,hne⟩ := other_vertex S w hw hn
    by_contra HH
    have E := edge_update_tight C S v w hv hw hne.symm hn he
    rw [matching_update_expression h (S.vertices.length-1) (forbiddenSize C S v) _ _ _
      (forbidden_le_pal C S v) (allowed_len C S v)] at E
    have HB := hitCount_le ((allowed C S v).map (C.matchLabel v w)) (blockedList C S.blocked w)
      (injective_map_nodup_nat _ _ (C.injective v w hne) (allowed_nd C S v))
    have H := local_update_strict_over h (S.vertices.length-1) (forbiddenSize C S w) (forbiddenSize C S v)
      (hitCount ((allowed C S v).map (C.matchLabel v w)) (blockedList C S.blocked w))
      hh (by omega) HB
    rw [show S.vertices.length-1+1=S.vertices.length by omega] at H
    exact (ne_of_lt H) E
  · have H : S.vertices.length=1 := by
      have H := List.length_pos_of_mem hw
      omega
    have HS : S.vertices=[w] := by
      obtain ⟨u,hu⟩ := List.length_eq_one.mp H
      rw [hu] at hw
      simp at hw
      simpa [hw] using hu
    exact singleton_eq_size C S w HS he hh

end DualDPRigidity

namespace DualDPRigidity
open DualDP CoverCount

theorem child_mem {h} (C : ConcreteCover h) (S : ConcreteState) (v a w : Nat)
    (hw : w ∈ S.vertices) (hne : w ≠ v) :
    w ∈ (childState S C v a).vertices := by
  exact (List.mem_erase_of_ne hne).mpr hw

theorem child_forbidden_size {h} (C : ConcreteCover h) (S : ConcreteState) (v w a : Nat)
    (hne : v ≠ w) (ha : a ∈ C.pal) :
    forbiddenSize C (childState S C v a) w =
      if S.blocked w (C.matchLabel v w a) then forbiddenSize C S w else forbiddenSize C S w+1 := by
  exact filter_or_singleton_length (S.blocked w) C.pal (C.matchLabel v w a) C.pal_nd
    (C.mapsPalette v w a hne ha)

theorem allowed_member {h} (C : ConcreteCover h) (S : ConcreteState) (v a : Nat) :
    a ∈ allowed C S v ↔ a ∈ C.pal ∧ S.blocked v a = false := by
  simp [allowed,List.mem_filter]

theorem positive_hit_exists {h} (C : ConcreteCover h) (S : ConcreteState) (v w : Nat)
    (H : 0 < hitCount ((allowed C S v).map (C.matchLabel v w)) (blockedList C S.blocked w)) :
    ∃ a ∈ allowed C S v, S.blocked w (C.matchLabel v w a)=true := by
  unfold hitCount at H
  obtain ⟨x,hx⟩ := List.exists_mem_of_ne_nil _ (List.ne_nil_of_length_pos H)
  obtain ⟨hmap,hcontains⟩ := List.mem_filter.mp hx
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hmap
  exact ⟨a,ha,(List.mem_filter.mp (List.contains_iff_mem.mp hcontains)).2⟩

theorem mixed_small_impossible {h} (C : ConcreteCover h) (S : ConcreteState) (v w : Nat)
    (hv : v ∈ S.vertices) (hw : w ∈ S.vertices)
    (hn : 2 ≤ S.vertices.length) (he : eqState C S) (hh : 3≤h)
    (h1 : forbiddenSize C S v=1) (h2 : forbiddenSize C S w=2) : False := by
  have HD := (state_averaging_eq C S hn he).1
  have hmv : 1 ∈ concreteSizes C S := List.mem_map.mpr ⟨v,hv,h1⟩
  have hmw : 2 ∈ concreteSizes C S := List.mem_map.mpr ⟨w,hw,h2⟩
  have H := total_correction_strict (potential h (S.vertices.length-1))
    (potential_anti h (S.vertices.length-1)) 1 2 _ hmv hmw
    (corr_pair_strict h (S.vertices.length-1) 1 2 (by omega) (by omega) (by omega) (by omega))
  omega

theorem third_vertex (S : ConcreteState) (i j : Nat) (hi : i ∈ S.vertices) (hj : j ∈ S.vertices)
    (hne : i ≠ j) (hn : 3 ≤ S.vertices.length) :
    ∃ w ∈ S.vertices, w ≠ i ∧ w ≠ j := by
  have Hji : j ∈ S.vertices.erase i := (List.mem_erase_of_ne hne.symm).mpr hj
  have Hlen := List.length_erase_of_mem hi
  have Hlen' := List.length_erase_of_mem Hji
  have Hnon : (S.vertices.erase i).erase j ≠ [] := by
    intro H
    rw [H] at Hlen'
    simp at Hlen'
    omega
  obtain ⟨w,hw⟩ := List.exists_mem_of_ne_nil _ Hnon
  have HneJ : w ≠ j := by
    intro H
    subst w
    have Hnd := S.nd.erase i
    exact (List.nodup_cons.mp ((List.perm_cons_erase Hji).nodup_iff.mp Hnd)).1 hw
  have Hwi := (List.mem_erase_of_ne HneJ).mp hw
  have HneI : w ≠ i := by
    intro H
    subst w
    exact erase_absent S i hi Hwi
  exact ⟨w,(List.mem_erase_of_ne HneI).mp Hwi,HneI,HneJ⟩

theorem two_sizes_perm {h} (C : ConcreteCover h) (S : ConcreteState) (v w : Nat)
    (hv : v ∈ S.vertices) (hw : w ∈ S.vertices) (hne : v ≠ w) (hn : S.vertices.length=2) :
    (concreteSizes C S).Perm [forbiddenSize C S v,forbiddenSize C S w] := by
  have Hmem : w ∈ S.vertices.erase v := (List.mem_erase_of_ne hne.symm).mpr hw
  have Hlen : (S.vertices.erase v).length=1 := by rw [List.length_erase_of_mem hv,hn]
  have Hlist : S.vertices.erase v=[w] := by
    obtain ⟨a,ha⟩ := List.length_eq_one_iff.mp Hlen
    rw [ha] at Hmem
    simp at Hmem
    simpa [Hmem] using ha
  have P := List.perm_cons_erase hv
  rw [Hlist] at P
  exact P.map (fun a => forbiddenSize C S a)

theorem four_palette_mixed_impossible (C : ConcreteCover 2) (S : ConcreteState)
    (i j : Nat) (hi : i ∈ S.vertices) (hj : j ∈ S.vertices)
    (hn : 2 ≤ S.vertices.length) (he : eqState C S)
    (h1 : forbiddenSize C S i=1) (h2 : forbiddenSize C S j=2) : False := by
  generalize Hn : S.vertices.length=n at *
  induction n using Nat.strongRecOn generalizing S i j with
  | ind n ih =>
    have hne : i ≠ j := by intro H; subst j; omega
    by_cases htwo : n=2
    · have P := two_sizes_perm C S i j hi hj hne (by omega)
      rw [h1,h2] at P
      have HF := sumF_perm (potential 2 2) P
      have Hnum : sumF (potential 2 2) [1,2]=11 := by decide
      rw [Hnum] at HF
      unfold eqState at he
      rw [Hn,htwo] at he
      omega
    · obtain ⟨w,hw,hwi,hwj⟩ := third_vertex S i j hi hj hne (by omega)
      have H := edge_hit_tight C S w i hw hi hwi.symm (by omega) (by omega) he (by omega)
      obtain ⟨a,ha,Hhit⟩ := positive_hit_exists C S w i (by omega)
      let T := childState S C w a
      have Ht := child_eq_state C S w a hw ha (by omega) he
      have Hti : i ∈ T.vertices := child_mem C S w a i hi hwi.symm
      have Htj : j ∈ T.vertices := child_mem C S w a j hj hwj.symm
      have Hti' : forbiddenSize C T i=1 := by
        unfold T
        rw [child_forbidden_size C S w i a hwi (List.mem_filter.mp ha).1,Hhit]
        simp [h1]
      have Htj' : forbiddenSize C T j=2 := by
        have Hcap := no_over C T j Htj (by omega) Ht
        have Hchange := child_forbidden_size C S w j a hwj (List.mem_filter.mp ha).1
        change forbiddenSize C T j = _ at Hchange
        rw [h2] at Hchange
        split at Hchange <;> omega
      have Hlen : T.vertices.length=n-1 := by
        unfold T
        rw [child_len C S w a hw,Hn]
      exact ih (n-1) (by omega) T i j Hti Htj Ht Hti' Htj' Hlen (by omega)

end DualDPRigidity

namespace DualDPRigidity
open DualDP CoverCount

def initialState (vs : List Nat) (hnd : vs.Nodup) : ConcreteState :=
  ⟨vs,hnd,fun _ _ => false⟩

def maximizer {h} (C : ConcreteCover h) (vs : List Nat) : Prop :=
  coverCount C.pal vs (fun _ _ => false) C.bad =
    coverCount (antipodalFullCover h).pal vs (fun _ _ => false) (antipodalFullCover h).bad

theorem initial_size {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup) (v : Nat) :
    forbiddenSize C (initialState vs hnd) v=0 := by
  unfold forbiddenSize blockedList initialState
  simp

theorem initial_allowed {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup) (v : Nat) :
    allowed C (initialState vs hnd) v=C.pal := by simp [allowed,initialState]

theorem initial_eq_state {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (he : maximizer C vs) : eqState C (initialState vs hnd) := by
  have HC : concreteCount C (initialState vs hnd) = potential h vs.length 0 := by
    unfold concreteCount initialState
    change (coverCount C.pal vs (fun _ _ => false) C.bad:Int)=_
    rw [he]
    exact antipodal_attains h vs hnd
  have Hsizes : concreteSizes C (initialState vs hnd) = List.replicate vs.length 0 := by
    simp [concreteSizes,blockedList,initialState,List.map_const]
  unfold eqState
  rw [HC,Hsizes,sumF_replicate]
  rfl

theorem first_child_size_one {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (v w x : Nat) (hne : v ≠ w) (hx : x ∈ C.pal) :
    forbiddenSize C (childState (initialState vs hnd) C v x) w=1 := by
  rw [child_forbidden_size C (initialState vs hnd) v w x hne hx]
  rw [initial_size C vs hnd w]
  rfl

theorem first_child_blocked_eq {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (v w x a : Nat) :
    (childState (initialState vs hnd) C v x).blocked w a = true ↔ C.matchLabel v w x=a := by
  simp [childState,initialState,addBlocked,ConcreteCover.bad]

theorem first_child_allowed_eq {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (v w x a : Nat) :
    a ∈ allowed C (childState (initialState vs hnd) C v x) w ↔
      a ∈ C.pal ∧ C.matchLabel v w x≠a := by
  simp [allowed,childState,initialState,addBlocked,ConcreteCover.bad,List.mem_filter]

theorem match_inverse {h} (C : ConcreteCover h) (v w a : Nat) :
    C.matchLabel w v (C.matchLabel v w a)=a := by
  have H := C.symmetric v w a (C.matchLabel v w a)
  simpa using H.symm

theorem triangle_no_fix {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 3 ≤ vs.length) (he : maximizer C vs)
    (v w i x : Nat) (hv : v ∈ vs) (hw : w ∈ vs) (hi : i ∈ vs)
    (hvw : v≠w) (hvi : v≠i) (hwi : w≠i) (hx : x ∈ C.pal) :
    C.matchLabel w i (C.matchLabel v w x) ≠ C.matchLabel v i x := by
  let S := initialState vs hnd
  let T := childState S C v x
  have Hv : v ∈ S.vertices := hv
  have Hw : w ∈ T.vertices := child_mem C S v x w hw hvw.symm
  have Hi : i ∈ T.vertices := child_mem C S v x i hi hvi.symm
  have Hlen : 2 ≤ T.vertices.length := by
    unfold T
    rw [child_len C S v x Hv]
    change 2 ≤ vs.length-1
    omega
  have He := initial_eq_state C vs hnd he
  have Ht : eqState C T := child_eq_state C S v x Hv
    (by change x ∈ allowed C (initialState vs hnd) v; rwa [initial_allowed C vs hnd v]) (by exact le_trans (by decide : 2≤3) hn) He
  have Hwi0 : forbiddenSize C T w=1 := first_child_size_one C vs hnd v w x hvw hx
  have Hii0 : forbiddenSize C T i=1 := first_child_size_one C vs hnd v i x hvi hx
  intro Hfix
  by_cases Hh : 1<h
  · have Hhit := edge_hit_tight C T w i Hw Hi hwi.symm hh Hlen Ht (by omega)
    obtain ⟨a,ha,Hab⟩ := positive_hit_exists C T w i (by omega)
    have Hblocked : C.matchLabel v i x=C.matchLabel w i a :=
      (first_child_blocked_eq C vs hnd v i x (C.matchLabel w i a)).mp Hab
    have Hneq : C.matchLabel v w x≠a :=
      ((first_child_allowed_eq C vs hnd v w x a).mp ha).2
    exact Hneq (C.injective w i hwi _ _ (Hfix.trans Hblocked))
  · have Hale : (allowed C T w).length=1 := by
      rw [allowed_len C T w,Hwi0]
      omega
    have Han : allowed C T w ≠ [] := by intro H; rw [H] at Hale; simp at Hale
    obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil _ Han
    let U := childState T C w a
    have Hu : eqState C U := child_eq_state C T w a Hw ha Hlen Ht
    have Hiu : i ∈ U.vertices := child_mem C T w a i Hi hwi.symm
    have Hcap := no_over C U i Hiu hh Hu
    have Hap := ((first_child_allowed_eq C vs hnd v w x a).mp ha).1
    have Hneq := ((first_child_allowed_eq C vs hnd v w x a).mp ha).2
    have Hno : T.blocked i (C.matchLabel w i a)=false := by
      cases HT : T.blocked i (C.matchLabel w i a) with
      | false => rfl
      | true =>
        exfalso
        have Hblocked := (first_child_blocked_eq C vs hnd v i x (C.matchLabel w i a)).mp HT
        exact Hneq (C.injective w i hwi _ _ (Hfix.trans Hblocked))
    have Hsize : forbiddenSize C U i=2 := by
      unfold U
      rw [child_forbidden_size C T w i a hwi Hap,Hno,Hii0]
      rfl
    omega

end DualDPRigidity

namespace DualDPRigidity
open DualDP CoverCount

theorem quadrangle_flat {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4 ≤ vs.length) (he : maximizer C vs)
    (v w i j x : Nat) (hv : v ∈ vs) (hw : w ∈ vs) (hi : i ∈ vs) (hj : j ∈ vs)
    (hvw : v≠w) (hvi : v≠i) (hvj : v≠j) (hwi : w≠i) (hwj : w≠j) (hij : i≠j)
    (hx : x ∈ C.pal) :
    C.matchLabel i w (C.matchLabel v i x) =
      C.matchLabel j w (C.matchLabel v j x) := by
  let S := initialState vs hnd
  let T := childState S C v x
  let y := C.matchLabel i w (C.matchLabel v i x)
  let U := childState T C w y
  have Hy : y ∈ C.pal := C.mapsPalette i w _ hwi.symm (C.mapsPalette v i x hvi hx)
  have Hmatch : C.matchLabel w i y=C.matchLabel v i x :=
    match_inverse C i w (C.matchLabel v i x)
  have Hneq : C.matchLabel v w x≠y := by
    intro H
    apply triangle_no_fix C vs hnd hh (by omega) he v w i x hv hw hi hvw hvi hwi hx
    rw [H,Hmatch]
  have Hallowed : y ∈ allowed C T w :=
    (first_child_allowed_eq C vs hnd v w x y).mpr ⟨Hy,Hneq⟩
  have Hv : v ∈ S.vertices := hv
  have Hw : w ∈ T.vertices := child_mem C S v x w hw hvw.symm
  have Hi : i ∈ T.vertices := child_mem C S v x i hi hvi.symm
  have Hj : j ∈ T.vertices := child_mem C S v x j hj hvj.symm
  have Htlen : 3 ≤ T.vertices.length := by
    unfold T
    rw [child_len C S v x Hv]
    change 3 ≤ vs.length-1; omega
  have Hulen : 2 ≤ U.vertices.length := by
    unfold U
    rw [child_len C T w y Hw]; omega
  have Hs := initial_eq_state C vs hnd he
  have Ht : eqState C T := child_eq_state C S v x Hv
    (by change x ∈ allowed C (initialState vs hnd) v; rwa [initial_allowed C vs hnd v])
    (by exact le_trans (by decide : 2≤4) hn) Hs
  have Hu : eqState C U := child_eq_state C T w y Hw Hallowed (by omega) Ht
  have Hiu : i ∈ U.vertices := child_mem C T w y i Hi hwi.symm
  have Hju : j ∈ U.vertices := child_mem C T w y j Hj hwj.symm
  have Hi1 : forbiddenSize C T i=1 := first_child_size_one C vs hnd v i x hvi hx
  have Hj1 : forbiddenSize C T j=1 := first_child_size_one C vs hnd v j x hvj hx
  have HblockedI : T.blocked i (C.matchLabel w i y)=true :=
    (first_child_blocked_eq C vs hnd v i x _).mpr Hmatch.symm
  have Hiu1 : forbiddenSize C U i=1 := by
    unfold U
    rw [child_forbidden_size C T w i y hwi Hy,HblockedI,Hi1]
    rfl
  have HblockedJ : T.blocked j (C.matchLabel w j y)=true := by
    cases Hblock : T.blocked j (C.matchLabel w j y) with
    | true => rfl
    | false =>
      exfalso
      have Hju2 : forbiddenSize C U j=2 := by
        unfold U
        rw [child_forbidden_size C T w j y hwj Hy,Hblock,Hj1]
        rfl
      by_cases h1 : h=1
      · have H := no_over C U j Hju hh Hu
        omega
      · by_cases h2 : h=2
        · subst h
          exact four_palette_mixed_impossible C U i j Hiu Hju Hulen Hu Hiu1 Hju2
        · exact mixed_small_impossible C U i j Hiu Hju Hulen Hu (by omega) Hiu1 Hju2
  have HmatchJ := (first_child_blocked_eq C vs hnd v j x _).mp HblockedJ
  change y = C.matchLabel j w (C.matchLabel v j x)
  rw [HmatchJ,match_inverse]

end DualDPRigidity

namespace DualDPRigidity
open DualDP CoverCount

def gauge {h} (C : ConcreteCover h) (r v a : Nat) : Nat :=
  if v=r then a else C.matchLabel r v a

def ungauge {h} (C : ConcreteCover h) (r v a : Nat) : Nat :=
  if v=r then a else C.matchLabel v r a

def gaugedEdge {h} (C : ConcreteCover h) (r v w a : Nat) : Nat :=
  ungauge C r w (C.matchLabel v w (gauge C r v a))

theorem gauge_map {h} (C : ConcreteCover h) (r v a : Nat) (ha : a ∈ C.pal) :
    gauge C r v a ∈ C.pal := by
  unfold gauge
  split
  · exact ha
  · exact C.mapsPalette r v a (by tauto) ha

theorem ungauge_map {h} (C : ConcreteCover h) (r v a : Nat) (ha : a ∈ C.pal) :
    ungauge C r v a ∈ C.pal := by
  unfold ungauge
  split
  · exact ha
  · exact C.mapsPalette v r a (by assumption) ha

theorem gauge_ungauge {h} (C : ConcreteCover h) (r v a : Nat) :
    gauge C r v (ungauge C r v a)=a := by
  by_cases H : v=r
  · simp [gauge,ungauge,H]
  · simp [gauge,ungauge,H,match_inverse]

theorem ungauge_gauge {h} (C : ConcreteCover h) (r v a : Nat) :
    ungauge C r v (gauge C r v a)=a := by
  by_cases H : v=r
  · simp [gauge,ungauge,H]
  · simp [gauge,ungauge,H,match_inverse]

theorem gauged_map {h} (C : ConcreteCover h) (r v w a : Nat) (hvw : v≠w) (ha : a ∈ C.pal) :
    gaugedEdge C r v w a ∈ C.pal := by
  exact ungauge_map C r w _ (C.mapsPalette v w _ hvw (gauge_map C r v _ ha))

theorem gauged_inverse {h} (C : ConcreteCover h) (r v w a : Nat) :
    gaugedEdge C r w v (gaugedEdge C r v w a)=a := by
  unfold gaugedEdge
  rw [gauge_ungauge,match_inverse,ungauge_gauge]

theorem gauged_transport {h} (C : ConcreteCover h) (r v w a : Nat) :
    gauge C r w (gaugedEdge C r v w a)= C.matchLabel v w (gauge C r v a) := by
  unfold gaugedEdge
  rw [gauge_ungauge]

theorem gauged_to_base {h} (C : ConcreteCover h) (r v a : Nat) (hv : v≠r) :
    gaugedEdge C r v r a=a := by
  simp [gaugedEdge,gauge,ungauge,hv,match_inverse]

theorem gauged_from_base {h} (C : ConcreteCover h) (r v a : Nat) (hv : v≠r) :
    gaugedEdge C r r v a=a := by
  simp [gaugedEdge,gauge,ungauge,hv,match_inverse]

theorem gauged_path_eq {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length) (he : maximizer C vs) (r v w i j a : Nat)
    (hv : v∈vs) (hw : w∈vs) (hi : i∈vs) (hj : j∈vs)
    (hvw : v≠w) (hvi : v≠i) (hvj : v≠j) (hwi : w≠i) (hwj : w≠j) (hij : i≠j)
    (ha : a∈C.pal) :
    gaugedEdge C r i w (gaugedEdge C r v i a) =
      gaugedEdge C r j w (gaugedEdge C r v j a) := by
  have H := quadrangle_flat C vs hnd hh hn he v w i j (gauge C r v a)
    hv hw hi hj hvw hvi hvj hwi hwj hij (gauge_map C r v a ha)
  unfold gaugedEdge
  rw [gauge_ungauge,gauge_ungauge,H]

theorem gauged_incoming_eq {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length) (he : maximizer C vs)
    (r u v w a : Nat) (hr : r∈vs) (hu : u∈vs) (hv : v∈vs) (hw : w∈vs)
    (hur : u≠r) (hvr : v≠r) (hwr : w≠r) (huw : u≠w) (hvw : v≠w)
    (ha : a∈C.pal) :
    gaugedEdge C r u w a = gaugedEdge C r v w a := by
  by_cases huv : u=v
  · subst v; rfl
  · have H := gauged_path_eq C vs hnd hh hn he r u v r w a hu hv hr hw
      huv hur huw hvr hvw hwr.symm ha
    rw [gauged_to_base C r u a hur,gauged_from_base C r v a hvr] at H
    have H' := congrArg (gaugedEdge C r v w) H
    rw [gauged_inverse] at H'
    exact H'.symm

theorem gauged_outgoing_eq {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length) (he : maximizer C vs)
    (r u v w a : Nat) (hr : r∈vs) (hu : u∈vs) (hv : v∈vs) (hw : w∈vs)
    (hur : u≠r) (hvr : v≠r) (hwr : w≠r) (huv : u≠v) (huw : u≠w)
    (ha : a∈C.pal) :
    gaugedEdge C r u v a = gaugedEdge C r u w a := by
  let b := gaugedEdge C r u v a
  have Hb : b ∈ C.pal := gauged_map C r u v a huv ha
  have H := gauged_incoming_eq C vs hnd hh hn he r v w u b hr hv hw hu
    hvr hwr hur huv.symm huw.symm Hb
  have Hinv : gaugedEdge C r v u b=a := gauged_inverse C r u v a
  rw [Hinv] at H
  have H' := congrArg (gaugedEdge C r u w) H
  rw [gauged_inverse] at H'
  exact H'.symm

theorem gauged_reverse_eq {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length) (he : maximizer C vs)
    (r u v a : Nat) (hr : r∈vs) (hu : u∈vs) (hv : v∈vs)
    (hur : u≠r) (hvr : v≠r) (huv : u≠v) (ha : a∈C.pal) :
    gaugedEdge C r u v a = gaugedEdge C r v u a := by
  let S : ConcreteState := ⟨vs.erase r,hnd.erase r,fun _ _ => false⟩
  have Hus : u ∈ S.vertices := (List.mem_erase_of_ne hur).mpr hu
  have Hvs : v ∈ S.vertices := (List.mem_erase_of_ne hvr).mpr hv
  have Hlen : 3 ≤ S.vertices.length := by
    change 3 ≤ (vs.erase r).length
    rw [List.length_erase_of_mem hr]; omega
  obtain ⟨w,Hws,hwu,hwv⟩ := third_vertex S u v Hus Hvs huv Hlen
  have hwr : w≠r := by
    intro H
    subst w
    have Hnot : r ∉ vs.erase r :=
      (List.nodup_cons.mp ((List.perm_cons_erase hr).nodup_iff.mp hnd)).1
    exact Hnot Hws
  have hw := (List.mem_erase_of_ne hwr).mp Hws
  calc
    gaugedEdge C r u v a = gaugedEdge C r w v a :=
      gauged_incoming_eq C vs hnd hh hn he r u w v a hr hu hw hv hur hwr hvr huv hwv ha
    _ = gaugedEdge C r w u a :=
      gauged_outgoing_eq C vs hnd hh hn he r w v u a hr hw hv hu hwr hvr hur hwv hwu ha
    _ = gaugedEdge C r v u a :=
      gauged_incoming_eq C vs hnd hh hn he r w v u a hr hw hv hu hwr hvr hur hwu huv.symm ha

theorem gauged_all_same {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length) (he : maximizer C vs)
    (r u v p q a : Nat) (hr : r∈vs) (hu : u∈vs) (hv : v∈vs) (hp : p∈vs) (hq : q∈vs)
    (hur : u≠r) (hvr : v≠r) (hpr : p≠r) (hqr : q≠r) (huv : u≠v) (hpq : p≠q)
    (ha : a∈C.pal) :
    gaugedEdge C r u v a = gaugedEdge C r p q a := by
  by_cases H : p=v
  · subst p
    rw [gauged_reverse_eq C vs hnd hh hn he r u v a hr hu hv hur hvr huv ha]
    exact gauged_outgoing_eq C vs hnd hh hn he r v u q a hr hv hu hq hvr hur hqr huv.symm hpq ha
  · calc
      gaugedEdge C r u v a = gaugedEdge C r p v a :=
        gauged_incoming_eq C vs hnd hh hn he r u p v a hr hu hp hv hur hpr hvr huv H ha
      _ = gaugedEdge C r p q a :=
        gauged_outgoing_eq C vs hnd hh hn he r p v q a hr hp hv hq hpr hvr hqr H hpq ha

theorem gauged_no_fix {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length) (he : maximizer C vs)
    (r u v a : Nat) (hr : r∈vs) (hu : u∈vs) (hv : v∈vs)
    (hur : u≠r) (hvr : v≠r) (huv : u≠v) (ha : a∈C.pal) :
    gaugedEdge C r u v a≠a := by
  intro H
  have H' := gauged_transport C r u v a
  rw [H] at H'
  simp only [gauge,if_neg hur,if_neg hvr] at H'
  exact triangle_no_fix C vs hnd hh (by omega) he r u v a hr hu hv hur.symm hvr.symm huv ha H'.symm

end DualDPRigidity

namespace DualDPRigidity
open DualDP

/-- Full equality rigidity on every positive even palette and every complete
    graph of order at least four.  Each relabeling is a palette bijection,
    and the single resulting matching is a fixed-point-free involution.
    In particular this theorem includes the two-color and four-color cases. -/
theorem even_rigidity {h} (C : ConcreteCover h) (vs : List Nat) (hnd : vs.Nodup)
    (hh : 0<h) (hn : 4≤vs.length) (he : maximizer C vs) :
    ∃ (op : Nat→Nat) (rel : Nat→Nat→Nat),
      (∀ a∈C.pal, op a∈C.pal ∧ op (op a)=a ∧ op a≠a) ∧
      (∀ v∈vs, ∀ a∈C.pal, rel v a∈C.pal) ∧
      (∀ v∈vs, ∀ a∈C.pal, ∀ b∈C.pal, rel v a=rel v b → a=b) ∧
      (∀ v∈vs, ∀ b∈C.pal, ∃ a∈C.pal, rel v a=b) ∧
      (∀ v∈vs, ∀ w∈vs, v≠w → ∀ a∈C.pal,
        C.matchLabel v w (rel v a)=rel w (op a)) := by
  let S := initialState vs hnd
  have Hnon : vs ≠ [] := by intro H; rw [H] at hn; simp at hn
  obtain ⟨r,hr⟩ := List.exists_mem_of_ne_nil _ Hnon
  obtain ⟨p,hp,hpr⟩ := other_vertex S r hr (by exact le_trans (by decide : 2≤4) hn)
  obtain ⟨q,hq,hqr,hqp⟩ := third_vertex S r p hr hp hpr.symm (by exact le_trans (by decide : 3≤4) hn)
  let op := gaugedEdge C r p q
  let rel := fun v a => if v=r then op a else gauge C r v a
  have Hmap : ∀ a∈C.pal, op a∈C.pal := fun a ha => gauged_map C r p q a hqp.symm ha
  have Hinv : ∀ a∈C.pal, op (op a)=a := by
    intro a ha
    have Hrev := gauged_reverse_eq C vs hnd hh hn he r p q (op a) hr hp hq hpr hqr hqp.symm (Hmap a ha)
    change op (op a) = gaugedEdge C r q p (op a) at Hrev
    exact Hrev.trans (gauged_inverse C r p q a)
  have Hfix : ∀ a∈C.pal, op a≠a :=
    fun a ha => gauged_no_fix C vs hnd hh hn he r p q a hr hp hq hpr hqr hqp.symm ha
  have Hsame : ∀ u∈vs, ∀ v∈vs, u≠r → v≠r → u≠v → ∀ a∈C.pal,
      gaugedEdge C r u v a=op a := by
    intro u hu v hv hur hvr huv a ha
    exact gauged_all_same C vs hnd hh hn he r u v p q a hr hu hv hp hq hur hvr hpr hqr huv hqp.symm ha
  refine ⟨op,rel,?_,?_,?_,?_,?_⟩
  · exact fun a ha => ⟨Hmap a ha,Hinv a ha,Hfix a ha⟩
  · intro v hv a ha
    unfold rel
    split
    · exact Hmap a ha
    · exact gauge_map C r v a ha
  · intro v hv a hpa b hpb H
    unfold rel at H
    by_cases hv : v=r
    · simp only [if_pos hv] at H
      have H' := congrArg op H
      rw [Hinv a hpa,Hinv b hpb] at H'
      exact H'
    · simp only [if_neg hv] at H
      have H' := congrArg (ungauge C r v) H
      rw [ungauge_gauge,ungauge_gauge] at H'
      exact H'
  · intro v hv b hb
    by_cases hv : v=r
    · refine ⟨op b,Hmap b hb,?_⟩
      unfold rel
      rw [if_pos hv,Hinv b hb]
    · refine ⟨ungauge C r v b,ungauge_map C r v b hb,?_⟩
      unfold rel
      rw [if_neg hv,gauge_ungauge]
  · intro v hv w hw hvw a ha
    unfold rel
    by_cases Hvr : v=r
    · subst v
      simp [gauge,hvw.symm]
    · by_cases Hwr : w=r
      · subst w
        simp [gauge,Hvr,match_inverse,Hinv a ha]
      · simp only [if_neg Hvr,if_neg Hwr]
        rw [← Hsame v hv w hw Hvr Hwr hvw a ha,gauged_transport]

end DualDPRigidity
#print axioms DualDPRigidity.triangle_no_fix
#print axioms DualDPRigidity.quadrangle_flat
#print axioms DualDPRigidity.gauged_all_same
#print axioms DualDPRigidity.even_rigidity
