import Mathlib.Tactic
namespace ApproxCert
def vertices : List ℕ := List.range 54
def neighbors (v : ℕ) : List ℕ :=
  if v=0 then [1,4,5,6,7,8]
  else if v=1 then [0,2]
  else if v=2 then [1,3]
  else if v=3 then [2,9,10,11,12,13]
  else if v < 14 then
    [if v < 9 then 0 else 3,14+4*(v-4),15+4*(v-4),16+4*(v-4),17+4*(v-4)]
  else if v < 54 then [4+(v-14)/4, if v%2=0 then v+1 else v-1]
  else []
def closed (v : ℕ) : List ℕ := v::neighbors v
def dom (D : List ℕ) (v : ℕ) : ℕ := ((closed v).filter fun w => D.contains w).length
def out (D : List ℕ) (v : ℕ) : ℕ := ((neighbors v).filter fun w => !D.contains w).length
def dominated (D : List ℕ) : Bool := vertices.all fun v => dom D v > 0
def certified (D : List ℕ) : Bool :=
  dominated D && D.all (fun v => out D v != 1)
def score (D : List ℕ) (v : ℕ) : ℤ :=
  (((closed v).filter (fun w => dom D w == 0)).length : ℤ) -
  (((closed v).filter (fun w => D.contains w && out D w == 2)).length : ℤ) -
  (if out D v = 1 then 1 else 0)
def validChoice (D : List ℕ) (v : ℕ) : Bool :=
  !D.contains v && !dominated D && vertices.all (fun w => score D w ≤ score D v)
def chosen : List ℕ := [0,3,4,5,6,7,9,10,11,12,8,13]
def firstD : List ℕ := chosen.reverse
def greedyValid : List ℕ → List ℕ → Bool
 | D, [] => dominated D
 | D, v::vs => validChoice D v && greedyValid (v::D) vs
def pruneStep (D : List ℕ) (v : ℕ) : List ℕ :=
  if D.contains v && dominated (D.erase v) then D.erase v else D
def swapStep (D : List ℕ) (v : ℕ) : List ℕ :=
  if D.contains v && out D v == 1 then
    match (neighbors v).find? (fun u => !D.contains u) with
    | none => D
    | some y => y::D.erase v
  else D
def support (v : ℕ) : Bool := (neighbors v).any (fun u => (neighbors u).length == 1)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem simple_graph : vertices.all (fun v =>
    !(neighbors v).contains v &&
    (neighbors v).all (fun w => vertices.contains w && (neighbors w).contains v) &&
    ((neighbors v).eraseDups.length == (neighbors v).length)) = true := by decide
theorem min_degree_two : vertices.all (fun v => (neighbors v).length ≥ 2) = true := by decide
theorem no_support : vertices.all (fun v => !support v) = true := by decide
theorem initial_dominating : dominated firstD = true := by decide
theorem no_prune : vertices.foldl pruneStep firstD = firstD := by decide
theorem swap_center1 : swapStep firstD 0 = 1::firstD.erase 0 := by decide
theorem selected_initial : firstD.all (fun v => !dominated (firstD.erase v)) = true := by decide
theorem swap_trace : vertices.foldl swapStep firstD = [2,1,13,8,12,11,10,9,7,6,5,4] := by decide
theorem final_failure :
    dominated (vertices.foldl swapStep firstD) = true ∧
    certified (vertices.foldl swapStep firstD) = false := by decide
theorem final_violations :
    out (vertices.foldl swapStep firstD) 1 = 1 ∧ out (vertices.foldl swapStep firstD) 2 = 1 := by decide
theorem greedy_steps : greedyValid [] chosen = true := by decide

def pathToCenter (v : ℕ) : List ℕ :=
  if v=0 then [0] else if v=1 then [1,0] else if v=2 then [2,1,0]
  else if v=3 then [3,2,1,0] else
  let c := if v < 14 then v else 4+(v-14)/4
  let rest := if c < 9 then [c,0] else [c,3,2,1,0]
  if v < 14 then rest else v::rest
def walkValid : List ℕ → Bool
 | [] => true
 | [_] => true
 | x::y::xs => (neighbors x).contains y && walkValid (y::xs)
theorem connected_paths :
    vertices.all (fun v => walkValid (pathToCenter v) &&
      (pathToCenter v).head? == some v && (pathToCenter v).getLast? == some 0 &&
      (pathToCenter v).all (fun w => vertices.contains w))=true := by decide
theorem order_size : vertices.length=54 := by decide
theorem support_stage_empty : vertices.filter support=[] := by decide
theorem greedy_valid_implies_run (D choices : List ℕ) :
    greedyValid D choices=true →
    dominated (choices.foldl (fun acc v => v::acc) D)=true := by
  induction choices generalizing D with
  | nil => simp [greedyValid]
  | cons v vs ih =>
    intro h
    simp only [greedyValid,Bool.and_eq_true] at h
    exact ih _ h.2
theorem actual_greedy_output :
    chosen.foldl (fun D v => v::D) [] = firstD := by decide
def algorithmOutput (choices : List ℕ) : Option (List ℕ) :=
  if greedyValid [] choices then
    some (vertices.foldl swapStep (vertices.foldl pruneStep (choices.foldl (fun D v => v::D) [])))
  else none
theorem literal_counterexample :
    ∃ choices D : List ℕ, greedyValid [] choices=true ∧
      algorithmOutput choices=some D ∧ dominated D=true ∧ certified D=false := by
  refine ⟨chosen,[2,1,13,8,12,11,10,9,7,6,5,4],greedy_steps,?_⟩
  rw [algorithmOutput,if_pos greedy_steps,actual_greedy_output,no_prune,swap_trace]
  decide
end ApproxCert
#print axioms ApproxCert.simple_graph
#print axioms ApproxCert.min_degree_two
#print axioms ApproxCert.no_support
#print axioms ApproxCert.initial_dominating
#print axioms ApproxCert.no_prune
#print axioms ApproxCert.swap_center1
#print axioms ApproxCert.selected_initial
#print axioms ApproxCert.swap_trace
#print axioms ApproxCert.final_failure
#print axioms ApproxCert.final_violations
#print axioms ApproxCert.greedy_steps
#print axioms ApproxCert.connected_paths
#print axioms ApproxCert.order_size
#print axioms ApproxCert.support_stage_empty
#print axioms ApproxCert.greedy_valid_implies_run
#print axioms ApproxCert.actual_greedy_output
#print axioms ApproxCert.literal_counterexample
