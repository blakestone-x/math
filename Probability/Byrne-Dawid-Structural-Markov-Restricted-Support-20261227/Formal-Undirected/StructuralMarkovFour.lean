import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic
noncomputable section
open Finset
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace StructuralMarkovFour
abbrev V := Fin 4
abbrev S := Fin 16
abbrev G := Fin 4
def mem (A : S) (v : V) : Bool := A.val.testBit v.val
def adj (g : G) (u v : V) : Bool :=
  let a := min u.val v.val
  let b := max u.val v.val
  if g.val<2 then
    (a==0 && (b==1 || b==2)) || (g.val==1 && a==0 && b==3)
  else
    (a>=1 && a<b) || (g.val==3 && a==0 && b==3)
def cover (A B : S) : Prop := ∀ v : V,mem A v=true ∨ mem B v=true
def clique (g : G) (A : S) : Prop :=
  ∀ u v : V, u≠v → mem A u=true → mem A v=true → adj g u v=true
def decomposition (A B : S) (g : G) : Prop :=
  cover A B ∧
  (∀ u v : V,u≠v → mem A u=true → mem B u=true → mem A v=true → mem B v=true → adj g u v=true) ∧
  (∀ u v : V,mem A u=true → mem B u=false → mem A v=false → mem B v=true → adj g u v=false)
def samePiece (A : S) (g h : G) : Prop :=
  ∀ u v : V,mem A u=true → mem A v=true → adj g u v=adj h u v
instance (A B : S) : Decidable (cover A B) := Fintype.decidableForallFintype
instance (g : G) (A : S) : Decidable (clique g A) := Fintype.decidableForallFintype
instance (A B : S) (g : G) : Decidable (decomposition A B g) := by
  unfold decomposition
  exact instDecidableAnd (dp:=inferInstance) (dq:=instDecidableAnd (dp:=Fintype.decidableForallFintype) (dq:=Fintype.decidableForallFintype))
instance (A : S) (g h : G) : Decidable (samePiece A g h) := Fintype.decidableForallFintype
def pieceConstant (A B P : S) : Prop :=
  ∀ g h : G,decomposition A B g → decomposition A B h → samePiece P g h
instance (A B P : S) : Decidable (pieceConstant A B P) := Fintype.decidableForallFintype

/-- Every actual covering decomposition on this four-graph support has
one deterministic induced piece, for arbitrary positive weights. -/
theorem deterministic_factor (A B : S) :
    pieceConstant A B A ∨ pieceConstant A B B := by
  fin_cases A <;> fin_cases B <;> decide

def c (g : G) (A : S) : ℤ := if clique g A then 1 else 0
theorem completeness_parallelogram (A : S) :
    c 1 A+c 2 A=c 0 A+c 3 A := by fin_cases A <;> decide

/-- The four explicit positive probabilities. -/
def p (g : G) : ℝ := if g=1 then 2/5 else 1/5
theorem p_pos (g : G) : 0<p g := by fin_cases g <;> norm_num [p]
theorem p_sum : ∑ g : G,p g=1 := by simp [Fin.sum_univ_succ,p]; norm_num
theorem p_identity_fails : p 1*p 2≠p 0*p 3 := by
  have h21 : (2:G)≠1 := by decide
  have h31 : (3:G)≠1 := by decide
  have h01 : (0:G)≠1 := by decide
  norm_num [p,h21,h31,h01]

/-- The exact restricted clique-coordinate exponential formula, allowing
a normalizing factor on the four support graphs only. -/
theorem exponential_obstruction (a : S → ℝ) (z : ℝ) :
    ¬ (∀ g : G, p g=z*Real.exp (∑ A : S,a A*(c g A : ℝ))) := by
  intro h
  have he : (∑ A : S,a A*(c 1 A : ℝ))+(∑ A : S,a A*(c 2 A : ℝ)) =
      (∑ A : S,a A*(c 0 A : ℝ))+(∑ A : S,a A*(c 3 A : ℝ)) := by
    rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro A hA
    have hh := congrArg (fun i : ℤ=>(i : ℝ)) (completeness_parallelogram A)
    push_cast at hh
    linarith [congrArg (a A * ·) hh]
  apply p_identity_fails
  rw [h 1,h 2,h 0,h 3]
  calc
    _ = z*z*Real.exp ((∑ A : S,a A*(c 1 A : ℝ))+(∑ A : S,a A*(c 2 A : ℝ))) := by rw [Real.exp_add]; ring
    _ = _ := by rw [he,Real.exp_add]; ring


/-- Actual induced piece equality is an equivalence relation. -/
theorem samePiece_trans (A : S) {g h k : G} (h1 : samePiece A g h) (h2 : samePiece A h k) :
    samePiece A g k := by
  intro u v hu hv
  exact (h1 u v hu hv).trans (h2 u v hu hv)
theorem samePiece_symm (A : S) {g h : G} (hh : samePiece A g h) :
    samePiece A h g := fun u v hu hv=>(hh u v hu hv).symm
theorem samePiece_refl (A : S) (g : G) : samePiece A g g := fun _ _ _ _=>rfl

/-- A rectangular decomposition support, explicitly expressed by gluing
a left piece and a right piece within the same event. -/
theorem meta_support (A B : S) (g h : G) (hg : decomposition A B g) (hh : decomposition A B h) :
    ∃ k : G,decomposition A B k ∧ samePiece A k g ∧ samePiece B k h := by
  rcases deterministic_factor A B with hA|hB
  · exact ⟨h,hh,hA h g hh hg,samePiece_refl B h⟩
  · exact ⟨g,hg,samePiece_refl A g,hB g h hg hh⟩

def event (A B : S) : Finset G := univ.filter (decomposition A B)
def leftEvent (A B : S) (a : G) : Finset G := (event A B).filter (fun g=>samePiece A g a)
def rightEvent (A B : S) (b : G) : Finset G := (event A B).filter (fun g=>samePiece B g b)
def jointEvent (A B : S) (a b : G) : Finset G := (leftEvent A B a).filter (fun g=>samePiece B g b)
def mass (w : G → ℝ) (T : Finset G) : ℝ := ∑ g∈T,w g

theorem constant_leftEvent (A B : S) (a : G) (hA : pieceConstant A B A) :
    leftEvent A B a=∅ ∨ leftEvent A B a=event A B := by
  classical
  by_cases h : (leftEvent A B a).Nonempty
  · obtain ⟨g,hg⟩ := h
    have hg' := mem_filter.mp hg
    have hgD := (mem_filter.mp hg'.1).2
    right
    ext j
    simp only [leftEvent,mem_filter]
    constructor
    · exact And.left
    · intro hj
      exact ⟨hj,samePiece_trans A (hA j g ((mem_filter.mp hj).2) hgD) hg'.2⟩
  · exact Or.inl (not_nonempty_iff_eq_empty.mp h)

theorem constant_rightEvent (A B : S) (b : G) (hB : pieceConstant A B B) :
    rightEvent A B b=∅ ∨ rightEvent A B b=event A B := by
  classical
  by_cases h : (rightEvent A B b).Nonempty
  · obtain ⟨g,hg⟩ := h
    have hg' := mem_filter.mp hg
    have hgD := (mem_filter.mp hg'.1).2
    right
    ext j
    simp only [rightEvent,mem_filter]
    constructor
    · exact And.left
    · intro hj
      exact ⟨hj,samePiece_trans B (hB j g ((mem_filter.mp hj).2) hgD) hg'.2⟩
  · exact Or.inl (not_nonempty_iff_eq_empty.mp h)

theorem joint_alt (A B : S) (a b : G) :
    jointEvent A B a b=(rightEvent A B b).filter (fun g=>samePiece A g a) := by
  ext g
  simp [jointEvent,leftEvent,rightEvent,and_assoc,and_left_comm,and_comm]

/-- Actual finite conditional independence as unnormalized weighted
mass identity, valid for every real weight vector, hence positive laws. -/
theorem conditional_independence (w : G → ℝ) (A B : S) (a b : G) :
    mass w (jointEvent A B a b)*mass w (event A B)=
      mass w (leftEvent A B a)*mass w (rightEvent A B b) := by
  rcases deterministic_factor A B with hA|hB
  · rcases constant_leftEvent A B a hA with he|he
    · simp [jointEvent,he,mass]
    · simp [jointEvent,he,rightEvent,mul_comm]
  · rw [joint_alt]
    rcases constant_rightEvent A B b hB with he|he
    · simp [he,mass]
    · simp [he,leftEvent]

theorem masks_cover_all_subsets (f : V → Bool) : ∃ A : S,∀ v : V,mem A v=f v := by
  revert f
  decide

theorem adjacency_symmetric (g : G) (u v : V) : adj g u v=adj g v u := by
  fin_cases g <;> fin_cases u <;> fin_cases v <;> decide
theorem adjacency_loopless (g : G) (u : V) : adj g u u=false := by
  fin_cases g <;> fin_cases u <;> decide

/-- On four vertices chordality is exactly exclusion of an induced
four-cycle; this actual condition holds for all four graphs. -/
theorem no_induced_four_cycle (g : G) (a b c d : V) :
    a≠b → a≠c → a≠d → b≠c → b≠d → c≠d →
    adj g a b=true → adj g b c=true → adj g c d=true → adj g d a=true →
    adj g a c=true ∨ adj g b d=true := by
  revert a b c d
  fin_cases g <;> decide

def subset (A B : S) : Prop := ∀ v : V,mem A v=true → mem B v=true
instance (A B : S) : Decidable (subset A B) := Fintype.decidableForallFintype
def size (A : S) : ℕ := (univ.filter (fun v : V=>mem A v=true)).card
/-- Möbius inverse of the complete-subset coordinate vector. -/
def cliqueVector (g : G) (A : S) : ℤ :=
  ∑ B : S,if subset A B then (-1:ℤ)^(size B-size A)*c g B else 0

theorem cliqueVector_parallelogram (A : S) :
    cliqueVector 1 A+cliqueVector 2 A=cliqueVector 0 A+cliqueVector 3 A := by
  unfold cliqueVector
  rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro B hB
  split_ifs <;> simp_all only [←mul_add,completeness_parallelogram]

theorem source_clique_exponential_obstruction (a : S → ℝ) (z : ℝ) :
    ¬ (∀ g : G,p g=z*Real.exp (∑ A : S,a A*(cliqueVector g A : ℝ))) := by
  intro h
  have he : (∑ A : S,a A*(cliqueVector 1 A : ℝ))+(∑ A : S,a A*(cliqueVector 2 A : ℝ)) =
      (∑ A : S,a A*(cliqueVector 0 A : ℝ))+(∑ A : S,a A*(cliqueVector 3 A : ℝ)) := by
    rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro A hA
    have hh := congrArg (fun i : ℤ=>(i : ℝ)) (cliqueVector_parallelogram A)
    push_cast at hh
    linarith [congrArg (a A * ·) hh]
  apply p_identity_fails
  rw [h 1,h 2,h 0,h 3]
  calc
    _ = z*z*Real.exp ((∑ A : S,a A*(cliqueVector 1 A : ℝ))+(∑ A : S,a A*(cliqueVector 2 A : ℝ))) := by rw [Real.exp_add]; ring
    _ = _ := by rw [he,Real.exp_add]; ring

/-- The explicit probability vector is structurally Markov on its actual
support and not in the restricted clique exponential family. -/
theorem source_counterexample :
    (∀ g : G,0<p g) ∧ (∑ g : G,p g=1) ∧
    (∀ A B a b,mass p (jointEvent A B a b)*mass p (event A B)=
      mass p (leftEvent A B a)*mass p (rightEvent A B b)) ∧
    ¬∃ (a : S → ℝ) (z : ℝ),∀ g : G,p g=z*Real.exp (∑ A : S,a A*(cliqueVector g A : ℝ)) := by
  refine ⟨p_pos,p_sum,conditional_independence p,?_⟩
  rintro ⟨a,z,h⟩
  exact source_clique_exponential_obstruction a z h

#print axioms deterministic_factor
#print axioms completeness_parallelogram
#print axioms p_pos
#print axioms p_sum
#print axioms p_identity_fails
#print axioms exponential_obstruction
#print axioms samePiece_trans
#print axioms samePiece_symm
#print axioms samePiece_refl
#print axioms meta_support
#print axioms constant_leftEvent
#print axioms constant_rightEvent
#print axioms joint_alt
#print axioms conditional_independence
#print axioms masks_cover_all_subsets
#print axioms adjacency_symmetric
#print axioms adjacency_loopless
#print axioms no_induced_four_cycle
#print axioms cliqueVector_parallelogram
#print axioms source_clique_exponential_obstruction
#print axioms source_counterexample
end StructuralMarkovFour



