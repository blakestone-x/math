import Mathlib.Order.Fin.Tuple
import Mathlib.Order.PiLex
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
open scoped BigOperators
noncomputable section
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
namespace DyckFaithfulness
structure NCMatching (n : ℕ) where
  partner : Fin n → Fin n
  inv : Function.Involutive partner
  nofix : ∀ i, partner i ≠ i
  nocross : ∀ i j, i<j → j<partner i → partner i<partner j → False

def opening {n} (M : NCMatching n) (i : Fin n) : Bool := decide (i < M.partner i)

theorem open_partner {n} (M : NCMatching n) (i : Fin n) :
    opening M (M.partner i) = !(opening M i) := by
  unfold opening
  rw [M.inv i]
  have h := M.nofix i
  rcases lt_trichotomy i (M.partner i) with h' | h' | h'
  · simp [h',not_lt_of_ge h'.le]
  · exact False.elim (h h'.symm)
  · simp [h',not_lt_of_ge h'.le]

theorem partner_lt_of_not_open {n} (M : NCMatching n) (i : Fin n)
    (h : ¬ i < M.partner i) : M.partner i < i :=
  lt_of_le_of_ne (le_of_not_gt h) (M.nofix i)

theorem opening_injective {n} : Function.Injective (opening : NCMatching n → Fin n → Bool) := by
  classical
  intro M N h
  have ho : ∀ i, i<M.partner i ↔ i<N.partner i := by
    intro i
    have hh := congrFun h i
    simpa [opening] using hh
  have hpart : M.partner = N.partner := by
    by_contra hh
    obtain ⟨i,hi⟩ := Function.ne_iff.mp hh
    let S := (Finset.univ : Finset (Fin n)).filter (fun j => M.partner j<j ∧ M.partner j≠N.partner j)
    have hs : S.Nonempty := by
      by_cases hi' : M.partner i < i
      · exact ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hi',hi⟩⟩
      · have ho' : i<M.partner i := lt_of_le_of_ne (le_of_not_gt hi') (M.nofix i).symm
        refine ⟨M.partner i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩⟩
        rw [M.inv i]
        refine ⟨ho',?_⟩
        intro he
        apply hi
        exact ((congrArg N.partner he).trans (N.inv _)).symm
    let j := S.min' hs
    have hj := (Finset.mem_filter.mp (Finset.min'_mem S hs)).2
    have earlier (l : Fin n) (hl : l<j) (hc : M.partner l<l) : M.partner l=N.partner l := by
      by_contra hh
      have hm : l ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hc,hh⟩
      have hmin : j≤l := Finset.min'_le _ _ hm
      omega
    let a := M.partner j
    let b := N.partner j
    have ha : a<j := hj.1
    have hb : b<j := by
      apply partner_lt_of_not_open
      exact fun hb => (not_lt_of_ge ha.le) ((ho j).mpr hb)
    have hab : a≠b := hj.2
    have hma : M.partner a=j := M.inv j
    have hnb : N.partner b=j := N.inv j
    rcases lt_trichotomy a b with hab' | hab' | hab'
    · have hmbopen : b<M.partner b := (ho b).mpr (by rwa [hnb])
      have hmb : j<M.partner b := by
        by_contra hh
        have hle : M.partner b≤j := le_of_not_gt hh
        have hne : M.partner b≠j := fun he => hab (by
          calc a = M.partner j := rfl
               _ = M.partner (M.partner b) := by rw [he]
               _ = b := M.inv b)
        have hlt : M.partner b<j := lt_of_le_of_ne hle hne
        have hc : M.partner (M.partner b)<M.partner b := by rw [M.inv b]; exact hmbopen
        have he := earlier (M.partner b) hlt hc
        have he' : b=N.partner (M.partner b) := (M.inv b).symm.trans he
        have he'' : N.partner b=M.partner b := (congrArg N.partner he').trans (N.inv _)
        rw [hnb] at he''
        omega
      exact M.nocross a b hab' (by rwa [hma]) (by rwa [hma])
    · exact hab hab'
    · have hnaopen : a<N.partner a := (ho a).mp (by rwa [hma])
      have hna : j<N.partner a := by
        by_contra hh
        have hle : N.partner a≤j := le_of_not_gt hh
        have hne : N.partner a≠j := fun he => hab (by
          calc a = N.partner (N.partner a) := (N.inv a).symm
               _ = N.partner j := by rw [he]
               _ = b := rfl)
        have hlt : N.partner a<j := lt_of_le_of_ne hle hne
        have hcN : N.partner (N.partner a)<N.partner a := by rw [N.inv a]; exact hnaopen
        have hcM : M.partner (N.partner a)<N.partner a := by
          apply partner_lt_of_not_open
          exact fun hx => (not_lt_of_ge hcN.le) ((ho _).mp hx)
        have he := earlier (N.partner a) hlt hcM
        have he' : M.partner (N.partner a)=a := he.trans (N.inv a)
        have he'' : N.partner a=M.partner a := (M.inv _).symm.trans (congrArg M.partner he')
        rw [hma] at he''
        omega
      exact N.nocross b a hab' (by rwa [hnb]) (by rwa [hnb])
  cases M; cases N
  simp_all

def Compatible {n} (M : NCMatching n) (w : Fin n→Bool) : Prop :=
    ∀ i, w (M.partner i) = !(w i)

theorem opening_compatible {n} (M : NCMatching n) : Compatible M (opening M) :=
    open_partner M

theorem compatible_lex_le {n} (M : NCMatching n) (w : Fin n→Bool)
    (hw : Compatible M w) : toLex w ≤ toLex (opening M) := by
  classical
  by_contra hh
  have hgt := lt_of_not_ge hh
  change Pi.Lex (· < ·) (· < ·) (opening M) w at hgt
  obtain ⟨i,hi,hlt⟩ := hgt
  have hi0 : opening M i = false := by
    cases h : opening M i <;> cases h' : w i <;> simp_all <;> exact (by decide : ¬ true < false) hlt
  have hi1 : w i = true := by
    cases h : opening M i <;> cases h' : w i <;> simp_all <;> exact (by decide : ¬ true < false) hlt
  have hclose : M.partner i < i := partner_lt_of_not_open M i (by simpa [opening] using hi0)
  have he := hi _ hclose
  have ho := open_partner M i
  have hw' := hw i
  rw [hi0] at ho
  rw [hi1] at hw'
  simp_all


noncomputable def tensorCoord {n : ℕ} {K : Type*} [Field K] (a b : K)
    (M : NCMatching n) (w : Fin n→Bool) : K := by
  classical
  exact if Compatible M w then
    ∏ i ∈ (Finset.univ : Finset (Fin n)).filter (fun i => i<M.partner i), (if w i then a else b)
    else 0

theorem tensor_support {n : ℕ} {K : Type*} [Field K] (a b : K) (ha : a≠0) (hb : b≠0)
    (M : NCMatching n) (w : Fin n→Bool) :
    tensorCoord a b M w ≠ 0 ↔ Compatible M w := by
  classical
  unfold tensorCoord
  split_ifs with h
  · refine iff_of_true ?_ h
    apply Finset.prod_ne_zero_iff.mpr
    intro i _
    split_ifs <;> assumption
  · simp [h]

theorem tensor_leading_nonzero {n : ℕ} {K : Type*} [Field K] (a b : K) (ha : a≠0) (hb : b≠0)
    (M : NCMatching n) : tensorCoord a b M (opening M) ≠ 0 :=
    (tensor_support a b ha hb _ _).mpr (opening_compatible M)

theorem tensor_leading_unique {n : ℕ} {K : Type*} [Field K] (a b : K) (ha : a≠0) (hb : b≠0)
    (M N : NCMatching n) (h : toLex (opening N) < toLex (opening M)) :
    tensorCoord a b N (opening M) = 0 := by
  by_contra hn
  have hc := (tensor_support a b ha hb _ _).mp hn
  have hl := compatible_lex_le N (opening M) hc
  exact (not_lt_of_ge hl) h

theorem tensor_finite_independent {n : ℕ} {K : Type*} [Field K] (a b : K) (ha : a≠0) (hb : b≠0)
    (s : Finset (NCMatching n)) (c : NCMatching n→K)
    (hz : ∀ w : Fin n→Bool, (∑ M ∈ s, c M * tensorCoord a b M w) = 0) :
    ∀ M ∈ s, c M=0 := by
  classical
  by_contra! hex
  obtain ⟨M,hM,hc⟩ := hex
  let t := s.filter (fun N => c N≠0)
  have ht : t.Nonempty := ⟨M, Finset.mem_filter.mpr ⟨hM,hc⟩⟩
  let u := t.image (fun N => toLex (opening N))
  have hu : u.Nonempty := ht.image _
  let w := u.max' hu
  have hw : w∈u := Finset.max'_mem _ _
  obtain ⟨N,hN,hNW⟩ := Finset.mem_image.mp hw
  have hNs := (Finset.mem_filter.mp hN).1
  have hNc := (Finset.mem_filter.mp hN).2
  have hzN := hz (opening N)
  rw [Finset.sum_eq_single N] at hzN
  · exact (mul_ne_zero hNc (tensor_leading_nonzero a b ha hb N)) hzN
  · intro L hLs hLN
    by_cases hlc : c L=0
    · simp [hlc]
    · have hl : L∈t := Finset.mem_filter.mpr ⟨hLs,hlc⟩
      have hLu : toLex (opening L)∈u := Finset.mem_image.mpr ⟨L,hl,rfl⟩
      have hlo : toLex (opening L)≤w := Finset.le_max' u _ hLu
      have hne : toLex (opening L) ≠ toLex (opening N) := by
        intro he
        apply hLN
        apply opening_injective
        exact congrArg ofLex he
      have hlt : toLex (opening L)<toLex (opening N) := lt_of_le_of_ne (by rwa [hNW]) hne
      rw [tensor_leading_unique a b ha hb N L hlt,mul_zero]
  · exact fun hn => False.elim (hn hNs)

def cupMatrix {K : Type*} [Field K] (a b : K) : Matrix (Fin 2) (Fin 2) K :=
    !![0,a;b,0]
theorem cup_snake {K : Type*} [Field K] (a b : K) (hab : a*b=1) :
    cupMatrix a b * cupMatrix a b = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [cupMatrix,Matrix.mul_apply,Matrix.one_apply,Fin.sum_univ_succ,hab,mul_comm]
theorem cup_loop_zero {K : Type*} [Field K] (a b : K) (h : a^2+b^2=0) :
    (∑ i : Fin 2, ∑ j : Fin 2, cupMatrix a b i j * cupMatrix a b i j)=0 := by
  simp [cupMatrix,Fin.sum_univ_succ,← pow_two,h]

end DyckFaithfulness
#print axioms DyckFaithfulness.open_partner
#print axioms DyckFaithfulness.partner_lt_of_not_open
#print axioms DyckFaithfulness.opening_injective
#print axioms DyckFaithfulness.opening_compatible
#print axioms DyckFaithfulness.compatible_lex_le
#print axioms DyckFaithfulness.tensor_support
#print axioms DyckFaithfulness.tensor_leading_nonzero
#print axioms DyckFaithfulness.tensor_leading_unique
#print axioms DyckFaithfulness.tensor_finite_independent
#print axioms DyckFaithfulness.cup_snake
#print axioms DyckFaithfulness.cup_loop_zero
