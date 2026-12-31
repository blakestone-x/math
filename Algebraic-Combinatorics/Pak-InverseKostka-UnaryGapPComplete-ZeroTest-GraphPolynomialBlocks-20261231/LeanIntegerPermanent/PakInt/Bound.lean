import PakInt.Universal
namespace PakInt
open PakPerm
variable {I : Type*} [Fintype I] [DecidableEq I]
def vertexBound (s : ℕ) : ℕ := s*s+2*s
def widthBound (s : ℕ) : ℕ := 2+(2*s*s)*(4*vertexBound s+1)
def boxBound (s : ℕ) : ℕ := widthBound s*(widthBound s^2+5*widthBound s+2*vertexBound s+1)

omit [DecidableEq I] in
theorem vertex_count_formula : vertexCount I=vertexBound (Fintype.card I) := by
  unfold vertexCount vertexBound
  rw [Fintype.card_prod]
  ring

theorem edge_count_upper (D : I→I→ℤ) : (edges D).card ≤ 2*Fintype.card I * Fintype.card I := by
  classical
  unfold edges
  have h₁ := Finset.card_image_le (s:=Finset.univ.filter (present D)) (f:=endpoints D)
  have h₂ := Finset.card_filter_le (s:=(Finset.univ : Finset (EdgeTag I))) (present D)
  have h₃ : (Finset.univ : Finset (EdgeTag I)).card = 2*Fintype.card I*Fintype.card I := by
    simp [EdgeTag, Fintype.card_prod]
    ring
  omega

theorem partition_width_upper (D : I→I→ℤ) :
    Pak.Construct.width (edges D).card (vertexCount I) ≤ widthBound (Fintype.card I) := by
  unfold widthBound
  rw [Pak.Construct.width_formula,vertex_count_formula (I:=I)]
  have h := Nat.mul_le_mul_right (4*vertexBound (Fintype.card I)+1) (edge_count_upper D)
  omega

theorem widthBound_mono : Monotone widthBound := by
  intro a b h
  unfold widthBound vertexBound
  gcongr

theorem vertexBound_mono : Monotone vertexBound := by
  intro a b h
  unfold vertexBound
  gcongr

theorem boxBound_mono : Monotone boxBound := by
  intro a b h
  unfold boxBound
  have hw := widthBound_mono h
  have hv := vertexBound_mono h
  gcongr

theorem box_bound_of_width {s n : ℕ} (hn : n≤widthBound s) :
    (n:ℤ)*((n:ℤ)^2+5*n+2*vertexBound s+1) ≤ boxBound s := by
  unfold boxBound
  push_cast
  gcongr

theorem signed_unit_inverse_kostka_bounded (D : I→I→ℤ)
    (hD : ∀ i j,D i j∈({-1,0,1}:Finset ℤ)) :
    ∃ (n : ℕ) (lam : Fin n → ℤ) (mu : List ℤ),
      (∀ i,0<lam i) ∧ Antitone lam ∧ mu.Pairwise (· ≥ ·) ∧
      (∀ x ∈ mu,0<x) ∧ mu.length=n ∧ mu.sum=∑ i,lam i ∧
      n≤widthBound (Fintype.card I) ∧ (∑ i,lam i)≤boxBound (Fintype.card I) ∧
      (∃ ε:ℤ,(ε=1∨ε=-1) ∧ MvPolynomial.coeff ((↑mu:Multiset ℤ).toFinsupp) (jt lam).det =
        ε*permanent D) := by
  classical
  by_cases hdeg : ∀ i,0<degree D i
  · have H := signed_unit_inverse_kostka D hD hdeg
    dsimp only at H
    refine ⟨_,_,_,H.1,H.2.1,H.2.2.1,H.2.2.2.1,H.2.2.2.2.1,H.2.2.2.2.2.1,
      partition_width_upper D,?_,H.2.2.2.2.2.2.2⟩
    have hh := H.2.2.2.2.2.2.1
    refine hh.trans ?_
    have hx : (vertexCount I:ℤ) = vertexBound (Fintype.card I) := by exact_mod_cast (vertex_count_formula (I:=I))
    rw [hx]
    exact box_bound_of_width (partition_width_upper D)
  · push Not at hdeg
    obtain ⟨i,hi⟩ := hdeg
    have hz := zero_row_permanent D i (Nat.eq_zero_of_le_zero hi)
    have hwidth : 2≤widthBound (Fintype.card I) := by unfold widthBound; omega
    have hbox : (6:ℤ)≤boxBound (Fintype.card I) := by
      have hh := box_bound_of_width (s:=Fintype.card I) hwidth
      have hp : (0:ℤ)≤vertexBound (Fintype.card I) := by positivity
      norm_num at hh
      linarith
    refine ⟨2,fun _ => 3,[5,1],by simp, by intro i j _; rfl, by simp,
      ?_, by simp, by norm_num [Fin.sum_univ_two],hwidth,?_,1,Or.inl rfl,?_⟩
    · intro x hx
      simp at hx
      rcases hx with rfl|rfl <;> norm_num
    · simpa [Fin.sum_univ_two] using hbox
    · rw [fixed_zero_partition,hz,mul_zero]

/-- Exact arbitrary-integer permanent to ordinary-partition determinant coefficient,
with explicit polynomial bounds in the dimension plus twice the sum of binary logarithms. -/
theorem full_integer_coefficient_reduction (A : I→I→ℤ) :
    let B := Fintype.card I+2*complexity A
    ∃ (n : ℕ) (lam : Fin n → ℤ) (mu : List ℤ),
      (∀ i,0<lam i) ∧ Antitone lam ∧ mu.Pairwise (· ≥ ·) ∧
      (∀ x ∈ mu,0<x) ∧ mu.length=n ∧ mu.sum=∑ i,lam i ∧
      n≤widthBound B ∧ (∑ i,lam i)≤boxBound B ∧
      (∃ ε:ℤ,(ε=1∨ε=-1) ∧ MvPolynomial.coeff ((↑mu:Multiset ℤ).toFinsupp) (jt lam).det =
        ε*permanent A) := by
  dsimp only
  obtain ⟨N,D,hN,hD,he⟩ := integer_permanent_signed_unit A
  obtain ⟨n,lam,mu,h₁,h₂,h₃,h₄,h₅,h₆,hn,hbox,ε,hε,hcoeff⟩ := signed_unit_inverse_kostka_bounded D hD
  have hn' : n≤widthBound N := by simpa using hn
  have hbox' : (∑ i,lam i)≤boxBound N := by simpa using hbox
  exact ⟨n,lam,mu,h₁,h₂,h₃,h₄,h₅,h₆,hn'.trans (widthBound_mono hN),
    hbox'.trans (by exact_mod_cast boxBound_mono hN),ε,hε,hcoeff.trans (congrArg (ε*·) he)⟩
end PakInt

#print axioms PakInt.vertexBound
#print axioms PakInt.widthBound
#print axioms PakInt.boxBound
#print axioms PakInt.vertex_count_formula
#print axioms PakInt.edge_count_upper
#print axioms PakInt.partition_width_upper
#print axioms PakInt.widthBound_mono
#print axioms PakInt.vertexBound_mono
#print axioms PakInt.boxBound_mono
#print axioms PakInt.box_bound_of_width
#print axioms PakInt.signed_unit_inverse_kostka_bounded
#print axioms PakInt.full_integer_coefficient_reduction
