import DirectedCertificate
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Algebra.BigOperators.Fin

noncomputable section
namespace DirectedDegree
open Matrix Finset MvPolynomial DirectedCertificate DirectedCycleCoeff
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {E V : Type*} [Fintype E] [DecidableEq E] [Fintype V] [DecidableEq V]
abbrev P := MvPolynomial E ℤ

theorem hom_det_row (A : Matrix V V (P (E:=E))) (d : V → ℕ)
    (h : ∀ i j, (A i j).IsHomogeneous (d i)) :
    A.det.IsHomogeneous (∑ i, d i) := by
  classical
  rw [Matrix.det_apply']
  apply IsHomogeneous.sum
  intro σ _
  have hprod := IsHomogeneous.prod Finset.univ (fun i => A (σ i) i) (fun i => d (σ i))
    (fun i _ => h _ _)
  have hs : (∑ i, d (σ i)) = ∑ i, d i := Equiv.sum_comp σ d
  rw [hs] at hprod
  have hsign : (↑(↑σ.sign : ℤ) : P (E:=E)).IsHomogeneous 0 := by
    simpa only [map_intCast] using MvPolynomial.isHomogeneous_C E (σ.sign : ℤ)
  simpa [smul_eq_mul] using hsign.mul hprod

theorem hom_pow (A : Matrix V V (P (E:=E))) (h : ∀ i j, (A i j).IsHomogeneous 1)
    (k : ℕ) : ∀ i j, ((A^k) i j).IsHomogeneous k := by
  induction k with
  | zero =>
    intro i j
    by_cases hh : i=j <;> simp [hh,isHomogeneous_one,isHomogeneous_zero]
  | succ k IH =>
    intro i j
    rw [pow_succ,Matrix.mul_apply]
    apply IsHomogeneous.sum
    intro l _
    exact (IH i l).mul (h l j)

theorem hom_laplacian (s t : E → V) (i j : V) :
    ((L s t (MvPolynomial.X (R:=ℤ))) i j).IsHomogeneous 1 := by
  rw [laplacian_entry]
  apply IsHomogeneous.sum
  intro e _
  have he : ∀ a b : V, (indicator (R:=P (E:=E)) a b).IsHomogeneous 0 := by
    intro a b
    by_cases hab : a=b <;> simp [indicator,hab,isHomogeneous_one,isHomogeneous_zero]
  simpa [mul_assoc] using ((isHomogeneous_X (R:=ℤ) e).mul
    ((he i (t e)).mul ((he j (t e)).sub (he j (s e)))))

theorem hom_obs {n : ℕ} (A : Matrix (Fin (n+1)) (Fin (n+1)) (P (E:=E)))
    (h : ∀ i j, (A i j).IsHomogeneous 1) (f : Fin (n+1) → ℤ) :
    (obs A (fun i => MvPolynomial.C (f i))).det.IsHomogeneous (∑ i : Fin (n+1), i.val) := by
  apply hom_det_row
  intro i j
  change (∑ k, MvPolynomial.C (f k) * (A^i.val) k j).IsHomogeneous i.val
  apply IsHomogeneous.sum
  intro k _
  simpa using (isHomogeneous_C E (f k)).mul (hom_pow A h i.val k j)

theorem hom_reducedObs {n : ℕ} (A : Matrix (Fin (n+1)) (Fin (n+1)) (P (E:=E)))
    (h : ∀ i j, (A i j).IsHomogeneous 1) (f : Fin (n+1) → ℤ) :
    (reducedObs A (fun i => MvPolynomial.C (f i))).det.IsHomogeneous (∑ i : Fin n, i.val) := by
  apply hom_det_row
  intro i j
  change (∑ k, MvPolynomial.C (f k) * (A^i.val) k j.succ).IsHomogeneous i.val
  apply IsHomogeneous.sum
  intro k _
  simpa using (isHomogeneous_C E (f k)).mul (hom_pow A h i.val k j.succ)


theorem charpoly_principal (A : Matrix V V (P (E:=E))) :
    A.charpoly = ∑ S : Finset V,
      Polynomial.C (((-1 : P (E:=E)) ^ S.card) * (RankOnePencil.minor A S).det) *
        Polynomial.X ^ (Fintype.card V - S.card) := by
  classical
  have hh : A.charpoly =
      ((Polynomial.X : Polynomial (P (E:=E))) • 1 -
        Matrix.diagonal (fun _ : V => (1 : Polynomial (P (E:=E)))) * A.map Polynomial.C).det := by
    rw [Matrix.charpoly]
    simp [Matrix.charmatrix,Matrix.smul_one_eq_diagonal]
  rw [hh,RankOnePencil.det_principal_expansion]
  apply Finset.sum_congr rfl
  intro S _
  have hmin : RankOnePencil.minor (A.map Polynomial.C) S =
      (RankOnePencil.minor A S).map Polynomial.C := rfl
  rw [hmin]
  have hd := RingHom.map_det (Polynomial.C : P (E:=E) →+* Polynomial (P (E:=E))) (RankOnePencil.minor A S)
  change Polynomial.C (RankOnePencil.minor A S).det = ((RankOnePencil.minor A S).map Polynomial.C).det at hd
  rw [← hd,Finset.prod_const,map_mul,map_pow,map_neg,map_one]
  ring

theorem hom_charpoly_coeff (A : Matrix V V (P (E:=E)))
    (h : ∀ i j, (A i j).IsHomogeneous 1) (k : ℕ) :
    (A.charpoly.coeff k).IsHomogeneous (Fintype.card V-k) := by
  rw [charpoly_principal,Polynomial.finset_sum_coeff]
  apply IsHomogeneous.sum
  intro S _
  rw [Polynomial.coeff_C_mul_X_pow]
  split_ifs with hk
  · have hminor : (RankOnePencil.minor A S).det.IsHomogeneous S.card := by
      simpa using hom_det_row (RankOnePencil.minor A S) (fun _ => 1) (fun i j => h i.val j.val)
    have hsign : ((-1 : P (E:=E)) ^ S.card).IsHomogeneous 0 := by
      simpa using ((isHomogeneous_one (σ:=E) (R:=ℤ)).neg.pow S.card)
    have hcard : S.card ≤ Fintype.card V := Finset.card_le_univ S
    have he : Fintype.card V-k = S.card := by omega
    rw [he]
    simpa using hsign.mul hminor
  · exact isHomogeneous_zero E ℤ _


theorem hom_det_weighted (A : Matrix V V (P (E:=E))) (a b : V → ℕ)
    (h : ∀ i j, (A i j).IsHomogeneous (b j-a i))
    (hz : ∀ i j, b j<a i → A i j=0) :
    A.det.IsHomogeneous ((∑ j,b j)-(∑ i,a i)) := by
  classical
  rw [Matrix.det_apply']
  apply IsHomogeneous.sum
  intro σ _
  by_cases hb : ∀ j, a (σ j) ≤ b j
  · have hs : (∑ j, (b j-a (σ j))) = (∑ j,b j)-(∑ i,a i) := by
      have hsum : (∑ j, (b j-a (σ j))) + (∑ j, a (σ j)) = ∑ j,b j := by
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl (fun j _ => Nat.sub_add_cancel (hb j))
      rw [Equiv.sum_comp σ a] at hsum
      omega
    have hprod := IsHomogeneous.prod Finset.univ (fun j => A (σ j) j)
      (fun j => b j-a (σ j)) (fun j _ => h _ _)
    rw [hs] at hprod
    have hsign : (↑(↑σ.sign : ℤ) : P (E:=E)).IsHomogeneous 0 := by
      simpa only [map_intCast] using MvPolynomial.isHomogeneous_C E (σ.sign : ℤ)
    simpa [smul_eq_mul] using hsign.mul hprod
  · push Not at hb
    obtain ⟨j,hj⟩ := hb
    have hprod : (∏ i, A (σ i) i) = 0 := Finset.prod_eq_zero (Finset.mem_univ j) (hz _ _ hj)
    rw [hprod,mul_zero]
    exact isHomogeneous_zero E ℤ _


theorem hom_derivative_coeff {n : ℕ} (A : Matrix (Fin (n+1)) (Fin (n+1)) (P (E:=E)))
    (h : ∀ i j, (A i j).IsHomogeneous 1) (k : ℕ) :
    (A.charpoly.derivative.coeff k).IsHomogeneous (n-k) := by
  rw [Polynomial.coeff_derivative]
  have hh := hom_charpoly_coeff A h (k+1)
  have hd : Fintype.card (Fin (n+1))-(k+1) = n-k := by simp
  rw [hd] at hh
  have hc : (↑k + 1 : P (E:=E)).IsHomogeneous 0 := by
    have hh' : (C ((k+1 : ℕ) : ℤ) : P (E:=E)).IsHomogeneous 0 := isHomogeneous_C E _
    rw [map_natCast] at hh'
    simpa only [Nat.cast_add,Nat.cast_one] using hh'
  simpa using hh.mul hc

theorem hom_sepDisc {n : ℕ} (A : Matrix (Fin (n+1)) (Fin (n+1)) (P (E:=E)))
    (h : ∀ i j, (A i j).IsHomogeneous 1) :
    (sepDisc A).IsHomogeneous ((n+1)*n) := by
  let b : Fin ((n+1)+n) → ℕ :=
    Fin.addCases (fun j => n+j.val) (fun j => (n+1)+j.val)
  let a : Fin ((n+1)+n) → ℕ := fun i => i.val
  have hdeg : (∑ j,b j)-(∑ i,a i) = (n+1)*n := by
    rw [Fin.sum_univ_add b, Fin.sum_univ_add a]
    simp only [b,a,Fin.addCases_left,Fin.addCases_right,Fin.val_castAdd,Fin.val_natAdd,
      Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    simp only [Nat.cast_id]
    omega
  rw [← hdeg,sepDisc,Polynomial.resultant]
  apply hom_det_weighted _ a b
  · intro i j
    induction j using Fin.addCases with
    | left j =>
      simp only [Polynomial.sylvester,Matrix.of_apply,Fin.addCases_left,b,a]
      split_ifs with hj
      · have hj' : j.val ≤ i.val ∧ i.val ≤ j.val+n := hj
        have hh := hom_derivative_coeff A h (i.val-j.val)
        convert hh using 1
        omega
      · exact isHomogeneous_zero E ℤ _
    | right j =>
      simp only [Polynomial.sylvester,Matrix.of_apply,Fin.addCases_right,b,a]
      split_ifs with hj
      · have hj' : j.val ≤ i.val ∧ i.val ≤ j.val+(n+1) := hj
        have hh := hom_charpoly_coeff A h (i.val-j.val)
        simp only [Fintype.card_fin] at hh
        convert hh using 1
        omega
      · exact isHomogeneous_zero E ℤ _
  · intro i j hij
    induction j using Fin.addCases with
    | left j =>
      simp only [Polynomial.sylvester,Matrix.of_apply,Fin.addCases_left,b,a] at *
      split_ifs with hj
      · have hj' : j.val ≤ i.val ∧ i.val ≤ j.val+n := hj
        omega
      · rfl
    | right j =>
      simp only [Polynomial.sylvester,Matrix.of_apply,Fin.addCases_right,b,a] at *
      split_ifs with hj
      · have hj' : j.val ≤ i.val ∧ i.val ≤ j.val+(n+1) := hj
        omega
      · rfl


theorem sum_fin_val (m : ℕ) : (∑ i : Fin m, i.val) = m*(m-1)/2 := by
  rw [Fin.sum_univ_eq_sum_range (fun i => i) m,Finset.sum_range_id]

theorem card_below {m : ℕ} (j : Fin m) :
    ((Finset.univ : Finset (Fin m)).filter (fun i => i<j)).card = j.val := by
  rw [← Finset.card_range j.val]
  apply Finset.card_bij (fun i _ => i.val)
  · intro i hi
    exact Finset.mem_range.mpr (Finset.mem_filter.mp hi).2
  · intro i _ k _ he
    exact Fin.ext he
  · intro r hr
    have hlt : r<j.val := Finset.mem_range.mp hr
    refine ⟨⟨r,hlt.trans j.isLt⟩,?_,rfl⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,hlt⟩

theorem card_pairs (m : ℕ) :
    ((Finset.univ : Finset (Fin m × Fin m)).filter (fun ij => ij.1 < ij.2)).card =
      m.choose 2 := by
  rw [Finset.card_filter,Fintype.sum_prod_type_right]
  simp only [Finset.sum_boole,card_below,Nat.cast_id]
  rw [sum_fin_val,Nat.choose_two_right]

def certDegree (m : ℕ) : ℕ :=
    m*(m-1) + m*(m*(m-1)/2) + m.choose 2*((m-1)*(m-2)/2)

theorem hom_certificate {n : ℕ} (A : Matrix (Fin (n+1)) (Fin (n+1)) (P (E:=E)))
    (h : ∀ i j, (A i j).IsHomogeneous 1) :
    (certificate A).IsHomogeneous (certDegree (n+1)) := by
  have hobs : ∀ i : Fin (n+1), (obs A (coord i)).det.IsHomogeneous (∑ j : Fin (n+1), j.val) := by
    intro i
    rw [← map_coord (MvPolynomial.C : ℤ →+* P (E:=E)) i]
    exact hom_obs A h (coord i)
  have hred : ∀ i j : Fin (n+1), (reducedObs A (diff i j)).det.IsHomogeneous (∑ k : Fin n, k.val) := by
    intro i j
    rw [← map_diff (MvPolynomial.C : ℤ →+* P (E:=E)) i j]
    exact hom_reducedObs A h (diff i j)
  have h₁ := hom_sepDisc A h
  have h₂ := IsHomogeneous.prod Finset.univ (fun i : Fin (n+1) => (obs A (coord i)).det)
    (fun _ => ∑ j : Fin (n+1), j.val) (fun i _ => hobs i)
  have h₃ := IsHomogeneous.prod
    ((Finset.univ : Finset (Fin (n+1) × Fin (n+1))).filter (fun ij => ij.1 < ij.2))
    (fun ij => (reducedObs A (diff ij.1 ij.2)).det)
    (fun _ => ∑ j : Fin n, j.val) (fun ij _ => hred ij.1 ij.2)
  have hh := (h₁.mul h₂).mul h₃
  simpa [certificate,certDegree,Finset.sum_const,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul,Nat.cast_id,card_pairs,sum_fin_val,Nat.add_sub_cancel] using hh

theorem hom_certificatePoly {n : ℕ} (s t : E → Fin (n+1)) :
    (certificatePoly s t).IsHomogeneous (certDegree (n+1)) :=
  hom_certificate _ (hom_laplacian s t)

theorem certificatePoly_totalDegree {n : ℕ} [Nonempty E]
    (s t : E → Fin (n+1)) (hloop : ∀ e, s e ≠ t e)
    (hs : DirectedConnectivity.strong s t) :
    (certificatePoly s t).totalDegree = certDegree (n+1) :=
  (hom_certificatePoly s t).totalDegree ((certificatePoly_ne_zero_iff_strong s t hloop).mpr hs)

end DirectedDegree

#print axioms DirectedDegree.hom_det_row
#print axioms DirectedDegree.hom_pow
#print axioms DirectedDegree.hom_laplacian
#print axioms DirectedDegree.hom_obs
#print axioms DirectedDegree.hom_reducedObs
#print axioms DirectedDegree.charpoly_principal
#print axioms DirectedDegree.hom_charpoly_coeff
#print axioms DirectedDegree.hom_det_weighted
#print axioms DirectedDegree.hom_derivative_coeff
#print axioms DirectedDegree.hom_sepDisc
#print axioms DirectedDegree.sum_fin_val
#print axioms DirectedDegree.card_below
#print axioms DirectedDegree.card_pairs
#print axioms DirectedDegree.hom_certificate
#print axioms DirectedDegree.hom_certificatePoly
#print axioms DirectedDegree.certificatePoly_totalDegree
