import Mathlib.Tactic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Data.Nat.Factorization.Basic
open scoped BigOperators
namespace AbelianPatternSupport

variable {A : Type*} [AddCommGroup A]

def diag (c : A) (w : List A) : List A := w.map (c+·)
def headShift (c : A) : List A → List A
  | [] => []
  | a::w => (c+a)::w

theorem diag_zero (w : List A) : diag 0 w=w := by simp [diag]
theorem diag_add (c d : A) (w : List A) : diag c (diag d w)=diag (c+d) w := by
  simp [diag,List.map_map,Function.comp_def,add_assoc]
theorem diag_append (c : A) (u v : List A) : diag c (u++v)=diag c u++diag c v := by
  simp [diag,List.map_append]
theorem diag_cons (c a : A) (w : List A) : diag c (a::w)=(c+a)::diag c w := rfl
theorem head_zero (w : List A) : headShift 0 w=w := by cases w <;> simp [headShift]
theorem head_add (c d : A) (w : List A) :
    headShift c (headShift d w)=headShift (c+d) w := by cases w <;> simp [headShift,add_assoc]

def OrbitPositive (μ : List A → ℝ) (w : List A) : Prop := ∃ c : A, 0<μ (diag c w)

theorem orbit_diag (μ : List A → ℝ) (c : A) (w : List A) :
    OrbitPositive μ (diag c w) ↔ OrbitPositive μ w := by
  constructor
  · rintro ⟨d,hd⟩
    exact ⟨d+c,by rwa [← diag_add]⟩
  · rintro ⟨d,hd⟩
    exact ⟨d-c,by rwa [diag_add,sub_add_cancel]⟩

/-- The source support identity gives one-direction zero propagation.
    Finite additive order turns this into full translation invariance. -/
theorem one_direction_invariance [Finite A] (P : List A → Prop) (c : A)
    (hzero : ∀ w, ¬ P w → ¬ P (headShift (-c) w)) :
    ∀ w, P (headShift c w) ↔ P w := by
  have hforward (w : List A) (hw : P w) : P (headShift c w) := by
    by_contra h
    have hh := hzero (headShift c w) h
    rw [head_add,neg_add_cancel,head_zero] at hh
    exact hh hw
  have hiter (n : ℕ) (w : List A) (hw : P w) : P (headShift (n • c) w) := by
    induction n with
    | zero => simpa [head_zero] using hw
    | succ n ih =>
      have hh := hforward _ ih
      rw [head_add,add_comm c] at hh
      rw [succ_nsmul]
      exact hh
  intro w
  constructor
  · intro hw
    have hn := addOrderOf_pos c
    have hm := hiter (addOrderOf c-1) _ hw
    rw [head_add,← succ_nsmul,show addOrderOf c-1+1=addOrderOf c by omega,
      addOrderOf_nsmul_eq_zero,head_zero] at hm
    exact hm
  · exact hforward w

def stabilizer (P : List A → Prop) : AddSubgroup A where
  carrier := {c | ∀ w, P (headShift c w) ↔ P w}
  zero_mem' := by intro w; rw [head_zero]
  add_mem' := by
    intro c d hc hd w
    rw [← head_add,hc _,hd _]
  neg_mem' := by
    intro c hc w
    have hh := hc (headShift (-c) w)
    rw [head_add,add_neg_cancel,head_zero] at hh
    exact hh.symm

theorem invariance_generated [Finite A] (P : List A → Prop) (C : Set A)
    (hgen : AddSubgroup.closure C=⊤)
    (hzero : ∀ c∈C, ∀ w, ¬ P w → ¬ P (headShift (-c) w)) :
    ∀ c w, P (headShift c w) ↔ P w := by
  have hsub : C ⊆ ↑(stabilizer P) := by
    intro c hc
    exact one_direction_invariance P c (hzero c hc)
  have hclosed := (AddSubgroup.closure_le (stabilizer P)).2 hsub
  rw [hgen] at hclosed
  intro c w
  exact (hclosed (AddSubgroup.mem_top c)) w

/-- Finite cylinder weights with both marginal consistency identities,
    exactly what stationarity and probability provide. -/
structure CylinderWeights (A : Type*) [Fintype A] where
  μ : List A → ℝ
  nonneg : ∀ w, 0≤μ w
  empty : μ []=1
  left : ∀ w, μ w=∑ a : A, μ (a::w)
  right : ∀ w, μ w=∑ a : A, μ (w++[a])

variable [Fintype A]

omit [AddCommGroup A] in
theorem cons_mono (M : CylinderWeights A) (a : A) (w : List A) :
    M.μ (a::w)≤M.μ w := by
  classical
  rw [M.left w]
  exact Finset.single_le_sum (fun b _ => M.nonneg (b::w)) (Finset.mem_univ a)

omit [AddCommGroup A] in
theorem snoc_mono (M : CylinderWeights A) (a : A) (w : List A) :
    M.μ (w++[a])≤M.μ w := by
  classical
  rw [M.right w]
  exact Finset.single_le_sum (fun b _ => M.nonneg (w++[b])) (Finset.mem_univ a)

omit [AddCommGroup A] in
theorem prefix_mono (M : CylinderWeights A) (p w : List A) :
    M.μ (p++w)≤M.μ w := by
  induction p with
  | nil => simp
  | cons a p ih => exact (cons_mono M a _).trans ih

omit [AddCommGroup A] in
theorem suffix_mono (M : CylinderWeights A) (w q : List A) :
    M.μ (w++q)≤M.μ w := by
  induction q generalizing w with
  | nil => simp
  | cons a q ih =>
    calc
      M.μ (w++a::q)=M.μ ((w++[a])++q) := by simp [List.append_assoc]
      _≤M.μ (w++[a]) := ih _
      _≤M.μ w := snoc_mono M a w

omit [AddCommGroup A] in
theorem infix_mono (M : CylinderWeights A) (p w q : List A) :
    M.μ (p++w++q)≤M.μ w := by
  rw [List.append_assoc]
  exact (prefix_mono M p (w++q)).trans (suffix_mono M w q)

omit [AddCommGroup A] in
theorem left_positive (M : CylinderWeights A) (w : List A) (hw : 0<M.μ w) :
    ∃ a : A, 0<M.μ (a::w) := by
  by_contra hh
  push Not at hh
  rw [M.left w] at hw
  have h := Finset.sum_nonpos (s:=Finset.univ) (f:=fun a : A => M.μ (a::w)) fun a _ => hh a
  linarith

/-- Full diagonal-orbit support, by induction on word length. -/
theorem all_orbits_positive (M : CylinderWeights A) (C : Set A)
    (hgen : AddSubgroup.closure C=⊤)
    (hzero : ∀ c∈C, ∀ w, ¬ OrbitPositive M.μ w →
      ¬ OrbitPositive M.μ (headShift (-c) w)) :
    ∀ w : List A, OrbitPositive M.μ w := by
  have hinv := invariance_generated (OrbitPositive M.μ) C hgen hzero
  intro w
  induction w with
  | nil => exact ⟨0,by simp [diag,M.empty]⟩
  | cons a w ih =>
    obtain ⟨c,hc⟩ := ih
    obtain ⟨b,hb⟩ := left_positive M _ hc
    have hpos : OrbitPositive M.μ ((b-c)::w) := by
      refine ⟨c,?_⟩
      rwa [diag_cons,add_comm c,sub_add_cancel]
    have hh := (hinv (a-(b-c)) ((b-c)::w)).2 hpos
    simpa [headShift,sub_add_cancel] using hh

/-- Concatenating all diagonal translates recovers every individual word
    inside every diagonal translate of the concatenation. -/
def allTranslateWord (w : List A) (L : List A) : List A :=
  L.flatMap (fun c => diag c w)

omit [AddCommGroup A] [Fintype A] in
theorem flatMap_has_block {B : Type*} (f : B → List A) (L : List B) (b : B) (hb : b∈L) :
    ∃ p q, L.flatMap f=p++f b++q := by
  induction L with
  | nil => simp at hb
  | cons a L ih =>
    simp only [List.mem_cons] at hb
    rcases hb with rfl|hb
    · exact ⟨[],L.flatMap f,by simp [List.flatMap_cons]⟩
    · obtain ⟨p,q,h⟩ := ih hb
      exact ⟨f a++p,q,by simp [List.flatMap_cons,h,List.append_assoc]⟩

omit [Fintype A] in
theorem translate_contains_word (w : List A) (L : List A) (c : A) (hL : -c∈L) :
    ∃ p q, diag c (allTranslateWord w L)=p++w++q := by
  obtain ⟨p,q,h⟩ := flatMap_has_block (fun d => diag d w) L (-c) hL
  refine ⟨diag c p,diag c q,?_⟩
  rw [allTranslateWord,h,diag_append,diag_append,diag_add,add_neg_cancel,diag_zero]

/-- Actual support-induction conclusion from the source analytic zero-propagation
    premise, with nonnegative consistent finite cylinder weights. -/
theorem all_words_positive (M : CylinderWeights A) (C : Set A)
    (hgen : AddSubgroup.closure C=⊤)
    (hzero : ∀ c∈C, ∀ w, ¬ OrbitPositive M.μ w →
      ¬ OrbitPositive M.μ (headShift (-c) w)) :
    ∀ w : List A, 0<M.μ w := by
  classical
  intro w
  let L : List A := Finset.univ.toList
  obtain ⟨c,hc⟩ := all_orbits_positive M C hgen hzero (allTranslateWord w L)
  have hL : -c∈L := Finset.mem_toList.mpr (Finset.mem_univ _)
  obtain ⟨p,q,h⟩ := translate_contains_word w L c hL
  rw [h] at hc
  exact hc.trans_le (infix_mono M p w q)

section Arithmetic
variable (h : ℕ → ℕ → A)

/-- The actual prime-power additive function, with no completely-additive assumption. -/
noncomputable def F (n : ℕ) : A := n.factorization.sum h

omit [Fintype A] in
theorem local_increment (f : ℕ →₀ ℕ) (p : ℕ) (h0 : ∀ q, h q 0=0) :
    (f+Finsupp.single p 1).sum h=f.sum h+h p (f p+1)-h p (f p) := by
  classical
  let S := insert p f.support
  have hp : p∈S := Finset.mem_insert_self _ _
  have h1 : f.support⊆S := Finset.subset_insert _ _
  have h2 : (f+Finsupp.single p 1).support⊆S := by
    apply Finsupp.support_add.trans
    rw [Finsupp.support_single_ne_zero p (by decide : (1:ℕ)≠0)]
    intro q hq
    simp [S] at hq ⊢
    tauto
  rw [Finsupp.sum_of_support_subset _ h1 h (fun q _ => h0 q),
    Finsupp.sum_of_support_subset _ h2 h (fun q _ => h0 q)]
  have ha := Finset.sum_erase_add S (fun q => h q (f q)) hp
  have hb := Finset.sum_erase_add S (fun q => h q ((f+Finsupp.single p 1 : ℕ →₀ ℕ) q)) hp
  have hc : (∑ q ∈ S.erase p, h q ((f+Finsupp.single p 1 : ℕ →₀ ℕ) q)) =
      ∑ q ∈ S.erase p, h q (f q) := by
    apply Finset.sum_congr rfl
    intro q hq
    have hn : q≠p := (Finset.mem_erase.mp hq).1
    simp [Finsupp.add_apply,Ne.symm hn]
  rw [hc] at hb
  simp only [Finsupp.add_apply,Finsupp.single_eq_same] at hb
  simp only [Finsupp.add_apply]
  rw [← ha,← hb]
  abel

omit [Fintype A] in
theorem prime_multiply (n p : ℕ) (hn : n≠0) (hp : Nat.Prime p) (h0 : ∀ q, h q 0=0) :
    F h (n*p)=F h n+h p (n.factorization p+1)-h p (n.factorization p) := by
  unfold F
  rw [Nat.factorization_mul hn hp.ne_zero,hp.factorization]
  exact local_increment h n.factorization p h0

omit [Fintype A] in
theorem prime_multiply_coprime (n p : ℕ) (hn : n≠0) (hp : Nat.Prime p)
    (hd : ¬p∣n) (h0 : ∀ q, h q 0=0) :
    F h (p*n)=F h n+h p 1 := by
  rw [Nat.mul_comm,prime_multiply h n p hn hp h0,Nat.factorization_eq_zero_of_not_dvd hd,
    zero_add,h0 p,sub_zero]

def defect (p : ℕ) : A := h p 2-(h p 1+h p 1)

omit [Fintype A] in
theorem prime_multiply_valuation_one (n p : ℕ) (hn : n≠0) (hp : Nat.Prime p)
    (hv : n.factorization p=1) (h0 : ∀ q, h q 0=0) :
    F h (p*n)=F h n+h p 1+defect h p := by
  rw [Nat.mul_comm,prime_multiply h n p hn hp h0,hv]
  unfold defect
  abel

theorem shifted_nondivisible (p n q j : ℕ) (hp : Nat.Prime p) (hpn : p∣n)
    (hq : ¬p∣q) (hj : 0<j) (hjp : j<p) : ¬p∣n+q*j := by
  intro hdiv
  have hmul : p∣q*j := (Nat.dvd_add_iff_right hpn).mpr hdiv
  rcases hp.dvd_mul.mp hmul with h|h
  · exact hq h
  · exact (not_le_of_gt hjp) (Nat.le_of_dvd hj h)

omit [Fintype A] in
theorem shifted_prime_multiplier (n p q j : ℕ) (hn : n≠0) (hp : Nat.Prime p)
    (hpn : p∣n) (hq : ¬p∣q) (hj : 0<j) (hjp : j<p) (h0 : ∀ q, h q 0=0) :
    F h (p*(n+q*j))=F h (n+q*j)+h p 1 :=
  prime_multiply_coprime h _ p (by omega) hp (shifted_nondivisible p n q j hp hpn hq hj hjp) h0

omit [Fintype A] in
/-- Literal local word identity at valuation-one origin: the multiplier acts
    by a common diagonal translation plus the single prime-square defect. -/
theorem local_word_defect (n p q k : ℕ) (hn : n≠0) (hp : Nat.Prime p) (hv : n.factorization p=1)
    (hpn : p∣n) (hq : ¬p∣q) (hk : k≤p) (h0 : ∀ q, h q 0=0) :
    ∀ j<k, F h (p*(n+q*j)) =
      (h p 1+F h (n+q*j))+(if j=0 then defect h p else 0) := by
  intro j hj
  by_cases hz : j=0
  · subst j
    simp only [Nat.mul_zero,Nat.add_zero]
    rw [prime_multiply_valuation_one h n p hn hp hv h0]
    abel
  · rw [if_neg hz,add_zero,shifted_prime_multiplier h n p q j hn hp hpn hq (by omega) (by omega) h0]
    exact add_comm _ _

end Arithmetic

section Characters
variable {G : Type*} [CommGroup G]

omit [Fintype A] in
/-- Character monomial cancellation under a common diagonal translation
    and a single defect at coordinate zero. -/
theorem character_defect {k : ℕ} (χ : Fin (k+1) → Multiplicative A →* G)
    (x : Fin (k+1) → A) (c d : A)
    (hdiag : ∏ j, χ j (Multiplicative.ofAdd c)=1) :
    (∏ j, χ j (Multiplicative.ofAdd (c+x j+(if j=0 then d else 0)))) =
      χ 0 (Multiplicative.ofAdd d)*(∏ j, χ j (Multiplicative.ofAdd (x j))) := by
  classical
  have hterm (j : Fin (k+1)) : χ j (Multiplicative.ofAdd (c+x j+(if j=0 then d else 0))) =
      χ j (Multiplicative.ofAdd c)*χ j (Multiplicative.ofAdd (x j))*
        (if j=0 then χ j (Multiplicative.ofAdd d) else 1) := by
    by_cases hj : j=0
    · simp only [hj,if_true]
      exact (map_mul _ _ _).trans (congrArg (fun z => z*χ 0 (Multiplicative.ofAdd d)) (map_mul _ _ _))
    · simp only [hj,if_false,add_zero,mul_one]
      exact map_mul _ _ _
  simp_rw [hterm,Finset.prod_mul_distrib]
  rw [hdiag,one_mul]
  have hh : (∏ j : Fin (k+1), if j=0 then χ j (Multiplicative.ofAdd d) else 1)=
      χ 0 (Multiplicative.ofAdd d) := by
    rw [Finset.prod_eq_single 0]
    · simp
    · intro j _ hj; simp [hj]
    · simp
  rw [hh,mul_comm]

omit [Fintype A] in
theorem local_character_defect (h : ℕ → ℕ → A)
    (n p q k : ℕ) (hn : n≠0) (hp : Nat.Prime p) (hv : n.factorization p=1)
    (hpn : p∣n) (hq : ¬p∣q) (hk : k+1≤p) (h0 : ∀ q, h q 0=0)
    (χ : Fin (k+1) → Multiplicative A →* G)
    (hdiag : ∏ j, χ j (Multiplicative.ofAdd (h p 1))=1) :
    (∏ j : Fin (k+1), χ j (Multiplicative.ofAdd (F h (p*(n+q*j.val))))) =
      χ 0 (Multiplicative.ofAdd (defect h p))*
        ∏ j : Fin (k+1), χ j (Multiplicative.ofAdd (F h (n+q*j.val))) := by
  have hlocal (j : Fin (k+1)) : F h (p*(n+q*j.val))=
      (h p 1+F h (n+q*j.val))+(if j=0 then defect h p else 0) := by
    have hh := local_word_defect h n p q (k+1) hn hp hv hpn hq hk h0 j.val j.isLt
    rw [hh]
    by_cases hj : j=0
    · simp [hj]
    · have hj' : j.val≠0 := fun h => hj (Fin.ext h)
      simp [hj,hj']
  simp_rw [hlocal]
  exact character_defect χ (fun j => F h (n+q*j.val)) (h p 1) (defect h p) hdiag

end Characters
#print axioms diag_zero
#print axioms diag_add
#print axioms diag_append
#print axioms diag_cons
#print axioms head_zero
#print axioms head_add
#print axioms orbit_diag
#print axioms one_direction_invariance
#print axioms invariance_generated
#print axioms cons_mono
#print axioms snoc_mono
#print axioms prefix_mono
#print axioms suffix_mono
#print axioms infix_mono
#print axioms left_positive
#print axioms all_orbits_positive
#print axioms flatMap_has_block
#print axioms translate_contains_word
#print axioms all_words_positive
#print axioms local_increment
#print axioms prime_multiply
#print axioms prime_multiply_coprime
#print axioms prime_multiply_valuation_one
#print axioms shifted_nondivisible
#print axioms shifted_prime_multiplier
#print axioms local_word_defect
#print axioms character_defect
#print axioms local_character_defect
end AbelianPatternSupport
