import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.MetricSpace.Isometry
import Mathlib.Analysis.Convex.Topology
import Mathlib.Data.Countable.Basic

noncomputable section
namespace MegreCounterexample
open FreeGroup
abbrev Letter := Bool × Bool
abbrev G := FreeGroup Bool
abbrev M := Option G

def letterWeight (a : Letter) : ℝ := if a.1 then 1 else 0

def endpointWeight (a : Option Letter) : ℝ := a.elim 0 letterWeight

def firstWeight (w : List Letter) : ℝ := endpointWeight w.head?

def lastWeight (w : List Letter) : ℝ := endpointWeight w.getLast?

def wordCost (w : List Letter) : ℝ := if w = [] then 0 else 1 + (firstWeight w + lastWeight w) / 2

lemma endpoint_bounds (a : Option Letter) : 0 ≤ endpointWeight a ∧ endpointWeight a ≤ 1 := by
  cases a with
  | none => simp [endpointWeight]
  | some a => rcases a with ⟨a,b⟩; cases a <;> norm_num [endpointWeight,letterWeight]
#print axioms endpoint_bounds

lemma wordCost_bounds (w : List Letter) : 0 ≤ wordCost w ∧ wordCost w ≤ 2 := by
  have h1:=endpoint_bounds w.head?
  have h2:=endpoint_bounds w.getLast?
  unfold wordCost firstWeight lastWeight
  split <;> constructor <;> linarith
#print axioms wordCost_bounds

lemma wordCost_nonempty (w : List Letter) (h:w≠[]) : 1≤wordCost w := by
  have h1:=endpoint_bounds w.head?
  have h2:=endpoint_bounds w.getLast?
  simp only [wordCost,if_neg h,firstWeight,lastWeight]
  linarith
#print axioms wordCost_nonempty

lemma endpoint_flip (a : Option Letter) : endpointWeight (a.map fun x=>(x.1,!x.2))=endpointWeight a := by
  cases a <;> rfl

lemma wordCost_invRev (w : List Letter) : wordCost (invRev w)=wordCost w := by
  have h1:firstWeight (invRev w)=lastWeight w := by
    unfold firstWeight lastWeight invRev
    rw [List.head?_reverse,List.getLast?_map,endpoint_flip]
  have h2:lastWeight (invRev w)=firstWeight w := by
    unfold firstWeight lastWeight invRev
    rw [List.getLast?_reverse,List.head?_map,endpoint_flip]
  have he:invRev w=[]↔w=[] := by
    constructor
    · intro h; exact invRev_injective (h.trans invRev_empty.symm)
    · intro h; subst w; exact invRev_empty
  simp only [wordCost,he,h1,h2]
  split <;> ring
#print axioms wordCost_invRev

def groupDist (x y : G) : ℝ := wordCost (x⁻¹*y).toWord

def mdist : M → M → ℝ
  | none,none => 0
  | none,some _ => 2
  | some _,none => 2
  | some x,some y => groupDist x y

lemma groupDist_self (x:G) : groupDist x x=0 := by simp [groupDist,wordCost]
lemma groupDist_comm (x y:G) : groupDist x y=groupDist y x := by
  change wordCost (x⁻¹*y).toWord=wordCost (y⁻¹*x).toWord
  rw [show y⁻¹*x=(x⁻¹*y)⁻¹ by simp, toWord_inv,wordCost_invRev]
lemma groupDist_bounds (x y:G) : 0≤groupDist x y ∧ groupDist x y≤2 := wordCost_bounds _
lemma groupDist_separated (x y:G) (h:x≠y) : 1≤groupDist x y := by
  apply wordCost_nonempty
  intro hz
  apply h
  have hh : x⁻¹*y=1 := toWord_eq_nil_iff.mp hz
  exact inv_mul_eq_one.mp hh

lemma mdist_self (x:M) : mdist x x=0 := by cases x <;> simp [mdist,groupDist_self]
lemma mdist_comm (x y:M) : mdist x y=mdist y x := by cases x <;> cases y <;> simp [mdist,groupDist_comm]
lemma mdist_bounds (x y:M) : 0≤mdist x y ∧ mdist x y≤2 := by
  cases x <;> cases y <;> simp [mdist,groupDist_bounds]
lemma mdist_separated (x y:M) (h:x≠y) : 1≤mdist x y := by
  cases x <;> cases y <;> simp [mdist] at h ⊢
  exact groupDist_separated _ _ h
lemma mdist_triangle (x y z:M) : mdist x z≤mdist x y+mdist y z := by
  by_cases hxy:x=y
  · subst y; rw [mdist_self,zero_add]
  by_cases hyz:y=z
  · subst z; rw [mdist_self,add_zero]
  have h1:=mdist_separated x y hxy
  have h2:=mdist_separated y z hyz
  have h3:=(mdist_bounds x z).2
  linarith

noncomputable instance : MetricSpace M where
  dist:=mdist
  dist_self:=mdist_self
  dist_comm:=mdist_comm
  dist_triangle:=mdist_triangle
  eq_of_dist_eq_zero:=by intro x y h; by_contra hne; have hh:=mdist_separated x y hne; linarith

lemma metric_bounds (x y:M) : 0≤dist x y ∧ dist x y≤2 := mdist_bounds x y
lemma metric_separated {x y:M} (h:x≠y) : 1≤dist x y := mdist_separated _ _ h
#print axioms metric_bounds
#print axioms metric_separated

instance : MulAction G M where
  smul g x := x.map (g*·)
  one_smul x := by change x.map ((1:G)*·)=x; cases x <;> simp
  mul_smul g h x := by change x.map ((g*h)*·)=(x.map (h*·)).map (g*·); cases x <;> simp [mul_assoc]

lemma smul_none (g:G) : g • (none:M)=none := rfl
lemma smul_some (g x:G) : g • (some x:M)=some (g*x) := rfl
lemma groupDist_left (g x y:G) : groupDist (g*x) (g*y)=groupDist x y := by
  unfold groupDist
  rw [show (g*x)⁻¹*(g*y)=x⁻¹*y by simp [mul_assoc]]
lemma metric_action (g:G) : Isometry (fun x:M=>g•x) := by
  apply Isometry.of_dist_eq
  intro x y
  change mdist (g•x) (g•y)=mdist x y
  cases x <;> cases y <;> simp [smul_none,smul_some,mdist,groupDist_left]
#print axioms metric_action
end MegreCounterexample
