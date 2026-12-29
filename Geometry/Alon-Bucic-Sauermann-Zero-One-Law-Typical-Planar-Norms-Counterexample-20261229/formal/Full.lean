import Mathlib.Tactic
import Mathlib.Analysis.Convex.StrictConvexSpace
namespace PatchGraph
abbrev Vertex := Fin 15
def p (i j : Fin 3) : Vertex := ⟨3*i.val+j.val,by omega⟩
def q (i : Fin 4) (j : Fin 2) : Vertex :=
 match i.val,j.val with
 | 0,0=>0 | 0,1=>9 | 1,0=>10 | 1,1=>11
 | 2,0=>12 | 2,1=>13 | 3,0=>8 | _,_=>14
def edgeKey (a b : Vertex) : Vertex×Vertex := (min a b,max a b)
def gridEdge {A B : ℕ} (u v : Fin A×Fin B) : Prop :=
 (u.1.val+1=v.1.val ∧ u.2=v.2) ∨
 (v.1.val+1=u.1.val ∧ u.2=v.2) ∨
 (u.1=v.1 ∧ u.2.val+1=v.2.val) ∨
 (u.1=v.1 ∧ v.2.val+1=u.2.val) ∨
 (u.1.val+1=v.1.val ∧ v.2.val+1=u.2.val) ∨
 (v.1.val+1=u.1.val ∧ u.2.val+1=v.2.val)
instance {A B : ℕ} : DecidableRel (@gridEdge A B) := fun u v => by unfold gridEdge; infer_instance
def pEdges : Finset (Vertex×Vertex) :=
 (Finset.univ : Finset ((Fin 3×Fin 3)×(Fin 3×Fin 3))).filter
  (fun x=>gridEdge x.1 x.2) |>.image (fun x=>edgeKey (p x.1.1 x.1.2) (p x.2.1 x.2.2))
def qEdges : Finset (Vertex×Vertex) :=
 (Finset.univ : Finset ((Fin 4×Fin 2)×(Fin 4×Fin 2))).filter
  (fun x=>gridEdge x.1 x.2) |>.image (fun x=>edgeKey (q x.1.1 x.1.2) (q x.2.1 x.2.2))
def edges := pEdges∪qEdges
def Adj (a b : Vertex) : Prop := edgeKey a b∈edges
instance : DecidableRel Adj := fun a b => by unfold Adj; infer_instance
def Triangle (a b c : Vertex) : Prop := Adj a b ∧ Adj a c ∧ Adj b c
instance (a b c : Vertex) : Decidable (Triangle a b c) := by unfold Triangle; infer_instance
theorem p_count : pEdges.card=16 := by decide
theorem q_count : qEdges.card=13 := by decide
theorem edges_count : edges.card=29 := by decide
theorem no_loops : ∀ a : Vertex, ¬Adj a a := by decide
theorem p_q_overlap : ∀ i j : Fin 3, ∀ k : Fin 4, ∀ l : Fin 2,
 p i j=q k l ↔ (i=0 ∧ j=0 ∧ k=0 ∧ l=0) ∨ (i=2 ∧ j=2 ∧ k=3 ∧ l=0) := by decide
theorem p_injective : ∀ i j i' j' : Fin 3, p i j=p i' j' → i=i' ∧ j=j' := by decide
theorem q_injective : ∀ i i' : Fin 4, ∀ j j' : Fin 2, q i j=q i' j' → i=i' ∧ j=j' := by decide
theorem forced_terminal {V : Type*} [AddCommGroup V] (F : Vertex→V)
    (reflect : ∀ a b c d, Triangle a b c → Triangle a b d → c≠d → F d=F a+F b-F c) :
  3 • (F 10-F 0) = 2 • (F 3-F 0)+2 • (F 1-F 0) := by
  have h4 := reflect 3 1 0 4 (by decide) (by decide) (by decide)
  have h2 := reflect 1 4 3 2 (by decide) (by decide) (by decide)
  have h5 := reflect 4 2 1 5 (by decide) (by decide) (by decide)
  have h6 := reflect 3 4 1 6 (by decide) (by decide) (by decide)
  have h7 := reflect 6 4 3 7 (by decide) (by decide) (by decide)
  have h8p := reflect 7 5 4 8 (by decide) (by decide) (by decide)
  have Hp : F 8 = F 3+F 3+F 1+F 1-F 0-F 0-F 0 := by
    rw [h8p,h7,h6,h5,h2,h4]
    abel
  have h11 := reflect 10 9 0 11 (by decide) (by decide) (by decide)
  have h12 := reflect 10 11 9 12 (by decide) (by decide) (by decide)
  have h13 := reflect 12 11 10 13 (by decide) (by decide) (by decide)
  have h8q := reflect 12 13 11 8 (by decide) (by decide) (by decide)
  have Hq : F 8=F 10+F 10+F 10-F 0-F 0 := by
    rw [h8q,h13,h12,h11]
    abel
  have HH := Hp.symm.trans Hq
  calc
    _ = F 8-F 0 := by rw [Hq]; abel
    _ = _ := by rw [Hp]; abel
def coords (v : Vertex) : ℤ×ℤ×ℤ :=
 if v.val<9 then (3*(v.val/3:ℕ),3*(v.val%3:ℕ),0)
 else match v.val with
 | 9 => (0,0,3) | 10 => (2,2,0) | 11 => (2,2,3)
 | 12 => (4,4,0) | 13 => (4,4,3) | _ => (6,6,3)
theorem coords_p : ∀ i j : Fin 3, coords (p i j)=(3*(i.val:ℤ),3*(j.val:ℤ),0) := by decide
theorem coords_q : ∀ i : Fin 4, ∀ j : Fin 2, coords (q i j)=(2*(i.val:ℤ),2*(i.val:ℤ),3*(j.val:ℤ)) := by decide
theorem coords_injective : Function.Injective coords := by decide
def directions : Finset (ℤ×ℤ×ℤ) :=
 { (3,0,0),(-3,0,0),(0,3,0),(0,-3,0),(3,-3,0),(-3,3,0),
   (2,2,0),(-2,-2,0),(0,0,3),(0,0,-3),(2,2,-3),(-2,-2,3) }
def displacement (a b : Vertex) : ℤ×ℤ×ℤ :=
 ((coords a).1-(coords b).1,(coords a).2.1-(coords b).2.1,(coords a).2.2-(coords b).2.2)
theorem edge_directions : ∀ a b : Vertex, Adj a b → displacement a b∈directions := by decide
end PatchGraph

namespace PatchWitness
noncomputable def Q0 (x y : ℝ) := (99/100)*(x+y/10)^2+(x^2+y^2)/100
noncomputable def Q1 (x y : ℝ) := (99/100)*(y+x/10)^2+(x^2+y^2)/100
noncomputable def Q2 (x y : ℝ) := (99/100)*((x-y)/2)^2+(x^2+y^2)/200
noncomputable def Q3 (x y : ℝ) := (99/100)*(2*(x+y)/3)^2+(2/225)*(x^2+y^2)
noncomputable def Q4 (x y : ℝ) := (99/100)*y^2+(x^2+y^2)/200
noncomputable def Nsq (x y : ℝ) := max (Q0 x y) (max (Q1 x y) (max (Q2 x y) (max (Q3 x y) (Q4 x y))))
theorem witness_values :
 Nsq 1 0=1 ∧ Nsq 0 1=1 ∧ Nsq 1 (-1)=1 ∧ Nsq (3/4) (3/4)=1 := by
  norm_num [Nsq,Q0,Q1,Q2,Q3,Q4,max_def]
theorem witness_signs :
 Nsq (2/3) (2/3) <1 ∧ 1<Nsq (-2/3) (4/3) := by
  norm_num [Nsq,Q0,Q1,Q2,Q3,Q4,max_def]
theorem branch_positive (x y : ℝ) (h : x≠0 ∨ y≠0) :
 0<Q0 x y ∧ 0<Q1 x y ∧ 0<Q2 x y ∧ 0<Q3 x y ∧ 0<Q4 x y := by
  have H : 0<x^2+y^2 := by
    rcases h with h|h
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero h) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h)
  unfold Q0 Q1 Q2 Q3 Q4
  refine ⟨?_,?_,?_,?_,?_⟩ <;> positivity
theorem euclidean_impossible (u v x y : ℝ) (h1 : u^2+v^2=1)
    (h2 : x^2+y^2=1) (h3 : (u-x)^2+(v-y)^2=1) :
    ((2/3)*(u+x))^2+((2/3)*(v+y))^2=4/3 := by ring_nf at *; linarith
end PatchWitness

namespace PartnerExclusion
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [StrictConvexSpace ℝ V]
theorem exclusion (u v w w' : V) (hu : ‖u‖=1) (hv : ‖v‖=1) (huv : ‖u-v‖=1)
    (hne : u≠-v) (hw : w=(2/3:ℝ)•(u+v)) (hwn : ‖w‖=1)
    (hw' : ‖w-w'‖=1) :
    w'≠v ∧ w'≠v-u ∧ w'≠-u := by
  refine ⟨?_,?_,?_⟩
  · intro he
    rw [he] at hw'
    have H : w-v=(2/3:ℝ)•u+(1/3:ℝ)•(-v) := by rw [hw]; module
    rw [H] at hw'
    have H' := norm_combo_lt_of_ne (show ‖u‖≤(1:ℝ) by linarith)
      (show ‖-v‖≤(1:ℝ) by rw [norm_neg,hv]) hne
      (show (0:ℝ)<2/3 by norm_num) (show (0:ℝ)<1/3 by norm_num) (by norm_num)
    linarith
  · intro he
    rw [he] at hw'
    have H : (2/3:ℝ)•(w-(v-u))+(1/3:ℝ)•w=(4/3:ℝ)•u := by
      rw [hw]; module
    have H' := norm_add_le ((2/3:ℝ)•(w-(v-u))) ((1/3:ℝ)•w)
    rw [H,norm_smul,norm_smul,norm_smul,hu,hw',hwn] at H'
    norm_num at H'
  · intro he
    rw [he] at hw'
    have H : (3/5:ℝ)•(w-(-u))+(2/5:ℝ)•(u-v)=(7/5:ℝ)•u := by
      rw [hw]; module
    have H' := norm_add_le ((3/5:ℝ)•(w-(-u))) ((2/5:ℝ)•(u-v))
    rw [H,norm_smul,norm_smul,norm_smul,hu,hw',huv] at H'
    norm_num at H'
end PartnerExclusion

#print axioms PatchGraph.p_count
#print axioms PatchGraph.q_count
#print axioms PatchGraph.edges_count
#print axioms PatchGraph.no_loops
#print axioms PatchGraph.p_q_overlap
#print axioms PatchGraph.p_injective
#print axioms PatchGraph.q_injective
#print axioms PatchGraph.forced_terminal
#print axioms PatchGraph.coords_p
#print axioms PatchGraph.coords_q
#print axioms PatchGraph.coords_injective
#print axioms PatchGraph.edge_directions
#print axioms PatchWitness.witness_values
#print axioms PatchWitness.witness_signs
#print axioms PatchWitness.branch_positive
#print axioms PatchWitness.euclidean_impossible
#print axioms PartnerExclusion.exclusion
