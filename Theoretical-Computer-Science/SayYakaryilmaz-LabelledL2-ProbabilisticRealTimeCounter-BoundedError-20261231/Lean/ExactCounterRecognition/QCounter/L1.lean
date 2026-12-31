import QCounter.Counter
namespace QCounter
set_option linter.constructorNameAsVariable false
attribute [local instance] Classical.propDecidable

def weight0 : Sym→ℤ
| .z0 | .z4 => 1
| .z1 | .z3 => -1
| _ => 0

def weight2 : Sym→ℤ
| .z2 => -1
| .z5 => 1
| l => weight0 l

def check0 (z : ℤ) (l : Sym) := z+weight0 l

def check2 (s : Bool×Bool×ℤ) (l : Sym) : Bool×Bool×ℤ :=
  (s.1 || decide (l=.z2),s.2.1 || decide (l=.z5),s.2.2+weight2 l)

theorem check0_increment (z : ℤ) (l : Sym) :
    check0 z l-z=-1 ∨ check0 z l-z=0 ∨ check0 z l-z=1 := by
  cases l <;> simp [check0,weight0]

theorem check2_increment (s : Bool×Bool×ℤ) (l : Sym) :
    (check2 s l).2.2-s.2.2=-1 ∨ (check2 s l).2.2-s.2.2=0 ∨ (check2 s l).2.2-s.2.2=1 := by
  cases l <;> simp [check2,weight2,weight0]

theorem check0_run (w : Word) (z : ℤ) :
    w.foldl check0 z=z+d .A w-d .B w := by
  induction w generalizing z with
  | nil => simp [d]
  | cons l w ih => cases l <;> simp [List.foldl_cons,ih,check0,weight0,d] <;> omega

theorem check2_run (w : Word) (s : Bool×Bool×ℤ) :
    w.foldl check2 s=(s.1 || decide (.z2∈w),s.2.1 || decide (.z5∈w),
      s.2.2+d .A w-d .B w-e .A w+e .B w) := by
  induction w generalizing s with
  | nil => simp [d,e]
  | cons l w ih =>
    cases l <;> simp [List.foldl_cons,ih,check2,weight2,weight0,d,e] <;> omega

theorem source_D0_checker (w : Word) : w.foldl check0 0=0 ↔ D0 w := by
  rw [check0_run,D0]; omega

theorem source_D2_checker (w : Word) :
    let s := w.foldl check2 (false,false,0)
    s.1=true ∧ s.2.1=true ∧ s.2.2=0 ↔ D2 w := by
  rw [check2_run]
  simp only [Bool.false_or,decide_eq_true_eq,D2]
  have hA : Sym.z2∈w ↔ 0<e .A w := by simp [e,List.count_pos_iff]
  have hB : Sym.z5∈w ↔ 0<e .B w := by simp [e,List.count_pos_iff]
  rw [hA,hB]
  omega

inductive Branch
| A3 | B3 | D0 | D2
deriving DecidableEq, Fintype

def branchReject (b : Branch) (w : Word) : Prop :=
  match b with
  | .A3 => computeType .A w=.three
  | .B3 => computeType .B w=.three
  | .D0 => w.foldl check0 0=0
  | .D2 => let s := w.foldl check2 (false,false,0); s.1=true ∧ s.2.1=true ∧ s.2.2=0

theorem source_four_branches (w : Word) : ¬L1 w ↔ ∃ b,branchReject b w := by
  rw [source_L1_complement]
  have hA := (source_type_correct .A w).2.2
  have hB := (source_type_correct .B w).2.2
  have h0 := source_D0_checker w
  have h2 := source_D2_checker w
  constructor
  · rintro (h|h|h|h)
    · exact ⟨.A3,hA.mpr h⟩
    · exact ⟨.B3,hB.mpr h⟩
    · exact ⟨.D0,h0.mpr h⟩
    · exact ⟨.D2,h2.mpr h⟩
  · rintro ⟨b,h⟩
    cases b
    · exact Or.inl (hA.mp h)
    · exact Or.inr (Or.inl (hB.mp h))
    · exact Or.inr (Or.inr (Or.inl (h0.mp h)))
    · exact Or.inr (Or.inr (Or.inr (h2.mp h)))

noncomputable def L1Accept (w : Word) : ℚ :=
  (∑ b : Branch, if branchReject b w then (0:ℚ) else 1)/4

theorem branch_card : Fintype.card Branch=4 := by decide

theorem source_L1_probability (w : Word) :
    (L1 w → L1Accept w=1) ∧ (¬L1 w → L1Accept w≤3/4) := by
  classical
  constructor
  · intro hw
    have hh : ∀ b : Branch,¬branchReject b w := by intro b h; exact ((source_four_branches w).mpr ⟨b,h⟩) hw
    unfold L1Accept
    simp [hh,branch_card]
  · intro hw
    obtain ⟨b,hb⟩ := (source_four_branches w).mp hw
    unfold L1Accept
    have ha : (∑ b' : Branch, if branchReject b' w then (0:ℚ) else 1)≤
        ∑ b' : Branch, if b'=b then (0:ℚ) else 1 := by
      apply Finset.sum_le_sum
      intro b' _
      by_cases he : b'=b
      · subst b'; simp [hb]
      · simp [he]; split <;> norm_num
    have hc : (∑ b' : Branch, if b'=b then (0:ℚ) else 1)=3 := by
      rw [show (∑ b' : Branch, if b'=b then (0:ℚ) else 1) =
        ∑ b' : Branch, (1-(if b'=b then (1:ℚ) else 0)) by
          apply Finset.sum_congr rfl; intro i hi; split <;> simp]
      rw [Finset.sum_sub_distrib]
      norm_num [branch_card]
    rw [hc] at ha
    linarith

theorem source_L1_two_sided (w : Word) :
    (L1 w → (4/7:ℚ)*L1Accept w=4/7) ∧ (¬L1 w → (4/7:ℚ)*L1Accept w≤3/7) := by
  obtain ⟨h1,h2⟩ := source_L1_probability w
  constructor
  · intro h; rw [h1 h,mul_one]
  · intro h; have := h2 h; linarith


#print axioms QCounter.check0_increment
#print axioms QCounter.check2_increment
#print axioms QCounter.check0_run
#print axioms QCounter.check2_run
#print axioms QCounter.source_D0_checker
#print axioms QCounter.source_D2_checker
#print axioms QCounter.source_four_branches
#print axioms QCounter.branch_card
#print axioms QCounter.source_L1_probability
#print axioms QCounter.source_L1_two_sided

end QCounter
