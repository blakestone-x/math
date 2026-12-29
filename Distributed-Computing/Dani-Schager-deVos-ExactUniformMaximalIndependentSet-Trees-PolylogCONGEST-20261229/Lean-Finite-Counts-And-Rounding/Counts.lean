import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic
namespace MIS

structure Triple (R : Type*) where
  a : R
  b : R
  c : R
  deriving DecidableEq

variable {R : Type*} [CommSemiring R]

def abProduct : List (Triple R) → R
  | [] => 1
  | t::ts => (t.a+t.b)*abProduct ts

def bProduct : List (Triple R) → R
  | [] => 1
  | t::ts => t.b*bProduct ts

def bcProduct : List (Triple R) → R
  | [] => 1
  | t::ts => (t.b+t.c)*bcProduct ts

/- First occupied child: either it is the head, or head B precedes
   the first A in the tail. This is a cancellation-free expression. -/
def firstOccupied : List (Triple R) → R
  | [] => 0
  | t::ts => t.a*abProduct ts+t.b*firstOccupied ts

/- Actual weighted finite assignments: Bool true is occupied, false is
   unoccupied. Each assignment is represented by its whole child word
   and product weight. -/
def wordWeights (u v : Triple R → R) : List (Triple R) → List (List Bool × R)
  | [] => [([],1)]
  | t::ts =>
      (wordWeights u v ts).map (fun p => (true::p.1,u t*p.2)) ++
      (wordWeights u v ts).map (fun p => (false::p.1,v t*p.2))

def weightedSum (xs : List (List Bool × R)) : R := (xs.map Prod.snd).sum

theorem weightedSum_append (xs ys : List (List Bool × R)) :
    weightedSum (xs++ys) = weightedSum xs+weightedSum ys := by simp [weightedSum]

theorem weightedSum_prefix (b : Bool) (w : R) (xs : List (List Bool × R)) :
    weightedSum (xs.map (fun p => (b::p.1,w*p.2)))=w*weightedSum xs := by
  induction xs with
  | nil => simp [weightedSum]
  | cons p ps ih =>
    simp only [weightedSum,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih,mul_add]

def occupiedWeight (xs : List (List Bool × R)) : R :=
    weightedSum (xs.filter (fun p => p.1.any id))

theorem occupiedWeight_true_prefix (w : R) (xs : List (List Bool × R)) :
    occupiedWeight (xs.map (fun p => (true::p.1,w*p.2)))=w*weightedSum xs := by
  unfold occupiedWeight
  have he : (xs.map (fun p => (true::p.1,w*p.2))).filter (fun p => p.1.any id) =
      xs.map (fun p => (true::p.1,w*p.2)) := by
    apply List.filter_eq_self.mpr
    intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    simp
  rw [he,weightedSum_prefix]

theorem occupiedWeight_false_prefix (w : R) (xs : List (List Bool × R)) :
    occupiedWeight (xs.map (fun p => (false::p.1,w*p.2)))=w*occupiedWeight xs := by
  unfold occupiedWeight
  have he : (xs.map (fun p => (false::p.1,w*p.2))).filter (fun p => p.1.any id) =
      (xs.filter (fun p => p.1.any id)).map (fun p => (false::p.1,w*p.2)) := by
    induction xs with
    | nil => rfl
    | cons p ps ih =>
      by_cases h : p.1.any id=true <;> simp [h,ih]
  rw [he,weightedSum_prefix]

theorem weighted_ab (ts : List (Triple R)) :
    weightedSum (wordWeights Triple.a Triple.b ts)=abProduct ts := by
  induction ts with
  | nil => simp [wordWeights,weightedSum,abProduct]
  | cons t ts ih =>
    rw [wordWeights,weightedSum_append,weightedSum_prefix,weightedSum_prefix,ih,abProduct,add_mul]

theorem weighted_bc (ts : List (Triple R)) :
    weightedSum (wordWeights Triple.b Triple.c ts)=bcProduct ts := by
  induction ts with
  | nil => simp [wordWeights,weightedSum,bcProduct]
  | cons t ts ih =>
    rw [wordWeights,weightedSum_append,weightedSum_prefix,weightedSum_prefix,ih,bcProduct,add_mul]

theorem first_occupied_exact (ts : List (Triple R)) :
    occupiedWeight (wordWeights Triple.a Triple.b ts)=firstOccupied ts := by
  induction ts with
  | nil => simp [wordWeights,occupiedWeight,weightedSum,firstOccupied]
  | cons t ts ih =>
    rw [wordWeights,occupiedWeight, List.filter_append,weightedSum_append]
    change occupiedWeight _+occupiedWeight _=_
    rw [occupiedWeight_true_prefix,occupiedWeight_false_prefix,weighted_ab,ih,firstOccupied]

theorem partition_product (ts : List (Triple R)) :
    firstOccupied ts+bProduct ts=abProduct ts := by
  induction ts with
  | nil => simp [firstOccupied,bProduct,abProduct]
  | cons t ts ih =>
    simp only [firstOccupied,bProduct,abProduct]
    rw [←ih]
    ring

/- Literal first-child expansion indexed by the finite list of children.
   Each term contains exactly one local state weight per child. -/
def firstTerms : List (Triple R) → List R
  | [] => []
  | t::ts => (t.a*abProduct ts)::(firstTerms ts).map (fun z => t.b*z)

theorem first_terms_sum (ts : List (Triple R)) :
    (firstTerms ts).sum=firstOccupied ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [firstTerms,List.sum_cons,firstOccupied]
    rw [List.sum_map_mul_left]
    simp [ih]

theorem first_terms_length (ts : List (Triple R)) : (firstTerms ts).length=ts.length := by
  induction ts <;> simp [firstTerms, *]

theorem first_term_formula (ts : List (Triple R)) (j : ℕ) (hj : j<ts.length) :
    (firstTerms ts)[j]'(by rw [first_terms_length]; exact hj)=
      (bProduct (ts.take j)) * ts[j].a * abProduct (ts.drop (j+1)) := by
  induction ts generalizing j with
  | nil => simp at hj
  | cons t ts ih =>
    cases j with
    | zero => simp [firstTerms,bProduct]
    | succ j =>
      have hj' : j<ts.length := by simpa using hj
      simp only [firstTerms,List.getElem_cons_succ,List.getElem_map,List.take_succ_cons,
        bProduct,List.drop_succ_cons]
      rw [ih j hj']
      ring

def localCount (ts : List (Triple R)) : Triple R :=
    ⟨bcProduct ts,firstOccupied ts,bProduct ts⟩

/- Pinned labels exactly zero forbidden states. -/
def pin (p : Option Bool) (t : Triple R) : Triple R :=
  match p with
  | none => t
  | some true => ⟨t.a,0,0⟩
  | some false => ⟨0,t.b,t.c⟩


/- All children B: the complement assignment word is all false. -/
def noOccupiedWeight (xs : List (List Bool × R)) : R :=
    weightedSum (xs.filter (fun p => !(p.1.any id)))

theorem noOccupied_true_prefix (w : R) (xs : List (List Bool × R)) :
    noOccupiedWeight (xs.map (fun p => (true::p.1,w*p.2)))=0 := by
  unfold noOccupiedWeight
  have he : (xs.map (fun p => (true::p.1,w*p.2))).filter (fun p => !(p.1.any id)) = [] := by
    induction xs with
    | nil => rfl
    | cons p ps ih => simp [ih]
  rw [he]
  simp [weightedSum]

theorem noOccupied_false_prefix (w : R) (xs : List (List Bool × R)) :
    noOccupiedWeight (xs.map (fun p => (false::p.1,w*p.2)))=w*noOccupiedWeight xs := by
  unfold noOccupiedWeight
  have he : (xs.map (fun p => (false::p.1,w*p.2))).filter (fun p => !(p.1.any id)) =
      (xs.filter (fun p => !(p.1.any id))).map (fun p => (false::p.1,w*p.2)) := by
    induction xs with
    | nil => rfl
    | cons p ps ih =>
      by_cases h : p.1.any id=true <;> simp [h,ih]
  rw [he,weightedSum_prefix]

theorem all_unoccupied_exact (ts : List (Triple R)) :
    noOccupiedWeight (wordWeights Triple.a Triple.b ts)=bProduct ts := by
  induction ts with
  | nil => simp [wordWeights,noOccupiedWeight,weightedSum,bProduct]
  | cons t ts ih =>
    rw [wordWeights,noOccupiedWeight,List.filter_append,weightedSum_append]
    change noOccupiedWeight _+noOccupiedWeight _=_
    rw [noOccupied_true_prefix,noOccupied_false_prefix,ih,bProduct,zero_add]

theorem three_state_local_identity (ts : List (Triple R)) :
    (localCount ts).a=weightedSum (wordWeights Triple.b Triple.c ts) ∧
    (localCount ts).b=occupiedWeight (wordWeights Triple.a Triple.b ts) ∧
    (localCount ts).c=noOccupiedWeight (wordWeights Triple.a Triple.b ts) :=
  ⟨(weighted_bc ts).symm,(first_occupied_exact ts).symm,(all_unoccupied_exact ts).symm⟩

end MIS

#print axioms MIS.weightedSum_append
#print axioms MIS.weightedSum_prefix
#print axioms MIS.occupiedWeight_true_prefix
#print axioms MIS.occupiedWeight_false_prefix
#print axioms MIS.weighted_ab
#print axioms MIS.weighted_bc
#print axioms MIS.first_occupied_exact
#print axioms MIS.partition_product
#print axioms MIS.first_terms_sum
#print axioms MIS.first_terms_length
#print axioms MIS.first_term_formula
#print axioms MIS.noOccupied_true_prefix
#print axioms MIS.noOccupied_false_prefix
#print axioms MIS.all_unoccupied_exact
#print axioms MIS.three_state_local_identity

