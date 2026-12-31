import PakPerm.Permanent
namespace PakPerm
open MvPolynomial
variable {I : Type*} [Fintype I] [DecidableEq I]

abbrev EdgeTag (I : Type*) := (I×I)×Fin 2

def present (D : I→I→ℤ) (a : EdgeTag I) : Prop :=
  D a.1.1 a.1.2=1 ∨ (D a.1.1 a.1.2=-1 ∧ a.2=0)

def endpoints (D : I→I→ℤ) (a : EdgeTag I) : Vertex I × Vertex I :=
  if D a.1.1 a.1.2=1 then
    if a.2=0 then (x a.1.1,z a.1) else (z a.1,y a.1.2)
  else (x a.1.1,y a.1.2)

omit [Fintype I] [DecidableEq I] in
theorem endpoints_ne (D : I→I→ℤ) (a : EdgeTag I) :
    (endpoints D a).1 ≠ (endpoints D a).2 := by
  unfold endpoints
  split <;> (try split) <;> simp [x,y,z]

omit [Fintype I] [DecidableEq I] in
theorem endpoints_injective (D : I→I→ℤ) :
    Set.InjOn (endpoints D) {a | present D a} := by
  intro a ha b hb he
  have ha' : present D a := ha
  have hb' : present D b := hb
  unfold present at ha' hb'
  rcases a with ⟨⟨i,j⟩,k⟩
  rcases b with ⟨⟨i',j'⟩,l⟩
  fin_cases k <;> fin_cases l <;> by_cases h1 : D i j=1 <;> by_cases h2 : D i' j'=1 <;>
    simp_all [endpoints,present,x,y,z,Prod.ext_iff]

omit [Fintype I] [DecidableEq I] in
theorem endpoints_no_reverse (D : I→I→ℤ) (a b : EdgeTag I) :
    endpoints D a ≠ (endpoints D b).swap := by
  unfold endpoints
  split <;> (try split) <;> (try split) <;> (try split) <;> simp [x,y,z]

noncomputable def edges (D : I→I→ℤ) : Finset (Vertex I×Vertex I) := by
  classical
  exact (Finset.univ.filter (present D)).image (endpoints D)

theorem graphPoly_edges (D : I→I→ℤ) :
    graphPoly D = ∏ a ∈ edges D, (X a.1 - X a.2 : Poly I) := by
  classical
  unfold edges
  rw [Finset.prod_image (fun a ha b hb he =>
    endpoints_injective D (show present D a from (Finset.mem_filter.mp ha).2) (show present D b from (Finset.mem_filter.mp hb).2) he)]
  rw [Finset.prod_filter,Fintype.prod_prod_type]
  unfold graphPoly
  apply Finset.prod_congr rfl
  intro a _
  rw [Fin.prod_univ_two]
  unfold gadget present endpoints
  by_cases h1 : D a.1 a.2=1
  · simp [h1]
  · by_cases h2 : D a.1 a.2=-1
    · simp [h2]
    · simp [h1,h2]

theorem simple_edges (D : I→I→ℤ) :
    (∀ a ∈ edges D,a.1≠a.2) ∧ (∀ a ∈ edges D,a.swap∉edges D) := by
  classical
  constructor
  · intro a ha
    unfold edges at ha
    obtain ⟨b,_,rfl⟩ := Finset.mem_image.mp ha
    exact endpoints_ne D b
  · intro a ha hb
    unfold edges at ha hb
    obtain ⟨b,_,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨c,_,he⟩ := Finset.mem_image.mp hb
    exact endpoints_no_reverse D c b he

theorem edges_card (D : I→I→ℤ) (hD : ∀ i j,D i j ∈ ({-1,0,1}:Finset ℤ)) :
    (edges D).card = (∑ i,degree D i) +
      ∑ a : I×I, if D a.1 a.2=1 then 1 else 0 := by
  classical
  unfold edges
  rw [Finset.card_image_of_injOn (fun a ha b hb he =>
    endpoints_injective D (show present D a from (Finset.mem_filter.mp ha).2) (show present D b from (Finset.mem_filter.mp hb).2) he),
    Finset.card_filter,Fintype.sum_prod_type]
  unfold degree
  rw [← Fintype.sum_prod_type (fun a : I×I => if D a.1 a.2≠0 then (1:ℕ) else 0),← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a _
  rw [Fin.sum_univ_two]
  unfold present
  have hd := hD a.1 a.2
  simp only [Finset.mem_insert,Finset.mem_singleton] at hd
  rcases hd with hd|hd|hd <;> simp [hd]

theorem target_degree (D : I→I→ℤ) (hD : ∀ i j,D i j ∈ ({-1,0,1}:Finset ℤ))
    (hdeg : ∀ i,0<degree D i) :
    (∑ a : Vertex I, target D a) = (edges D).card := by
  rw [edges_card D hD]
  simp only [target_eval,Fintype.sum_sum_type,targetFun]
  congr 1
  have h : (∑ i, (degree D i - 1)) + ∑ _i : I, 1 = ∑ i, degree D i := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    have := hdeg i
    omega
  exact h

theorem zero_row_permanent (D : I→I→ℤ) (i : I) (h : degree D i = 0) :
    permanent D=0 := by
  classical
  unfold permanent
  apply Finset.sum_eq_zero
  intro σ _
  have hh := Finset.single_le_sum (f:=fun j => if D i j≠0 then (1:ℕ) else 0)
    (fun _ _ => Nat.zero_le _) (Finset.mem_univ (σ i))
  change (if D i (σ i)≠0 then 1 else 0) ≤ degree D i at hh
  have hz : D i (σ i)=0 := by by_contra! hn; simp [hn,h] at hh
  exact Finset.prod_eq_zero (Finset.mem_univ i) hz

theorem fallback_zero_graph :
    coeff (Finsupp.single (2:Fin 3) 1) ((X (0:Fin 3) - X (1:Fin 3)) : MvPolynomial (Fin 3) ℤ) = 0 := by
  rw [coeff_sub,coeff_X',coeff_X']
  simp [Finsupp.single_eq_single_iff]

theorem exact_signed_unit_graph (D : I→I→ℤ) (hD : ∀ i j,D i j ∈ ({-1,0,1}:Finset ℤ))
    (hdeg : ∀ i,0<degree D i) :
    (∀ a ∈ edges D,a.1≠a.2) ∧ (∀ a ∈ edges D,a.swap∉edges D) ∧
    (∑ a : Vertex I,target D a) = (edges D).card ∧
    coeff (target D) (∏ a ∈ edges D, (X a.1-X a.2 : Poly I)) = permanent D := by
  exact ⟨(simple_edges D).1,(simple_edges D).2,target_degree D hD hdeg,
    by rw [← graphPoly_edges]; exact signed_permanent_graph_coefficient D hD hdeg⟩
end PakPerm

#print axioms PakPerm.EdgeTag
#print axioms PakPerm.present
#print axioms PakPerm.endpoints
#print axioms PakPerm.endpoints_ne
#print axioms PakPerm.endpoints_injective
#print axioms PakPerm.endpoints_no_reverse
#print axioms PakPerm.edges
#print axioms PakPerm.graphPoly_edges
#print axioms PakPerm.simple_edges
#print axioms PakPerm.edges_card
#print axioms PakPerm.target_degree
#print axioms PakPerm.zero_row_permanent
#print axioms PakPerm.fallback_zero_graph
#print axioms PakPerm.exact_signed_unit_graph
