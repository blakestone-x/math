import Resistance
namespace AldousMeeting
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

def normSq (π f : V→ℝ) : ℝ := ∑ i,π i*(f i)^2
def mean (π f : V→ℝ) : ℝ := ∑ i,π i*f i

omit [DecidableEq V] in
theorem centered_norm (π g : V→ℝ) (hπ : ∑ i,π i=1) (hg : mean π g=1) :
    normSq π (fun i=>g i-1)=normSq π g-1 := by
  unfold normSq mean at *
  have hp (i : V) : π i*(g i-1)^2=π i*(g i)^2-2*(π i*g i)+π i := by ring
  simp_rw [hp,Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,hg,hπ]
  ring

omit [DecidableEq V] in
theorem normSq_nonneg (π f : V→ℝ) (hπ : ∀i,0≤π i) : 0≤normSq π f :=
  Finset.sum_nonneg (fun i _=>mul_nonneg (hπ i) (sq_nonneg _))

omit [DecidableEq V] in
theorem density_oscillation (π g : V→ℝ) (x : V) (hπ : ∑ i,π i=1)
    (hπn : ∀i,0≤π i) (hgn : ∀i,0≤g i) (hg : mean π g=1) :
    ∃ a b : V, (∀ i,g i≤g a) ∧ (∀i,g b≤g i) ∧
      normSq π (fun i=>g i-1)≤g a-g b := by
  classical
  obtain ⟨a,_,ha⟩:=Finset.exists_max_image (Finset.univ:Finset V) g ⟨x,Finset.mem_univ _⟩
  obtain ⟨b,_,hb⟩:=Finset.exists_min_image (Finset.univ:Finset V) g ⟨x,Finset.mem_univ _⟩
  have hmax (i : V) : g i≤g a := ha i (Finset.mem_univ _)
  have hmin (i : V) : g b≤g i := hb i (Finset.mem_univ _)
  have hsq : normSq π g≤g a := by
    unfold normSq
    calc
      _ ≤ ∑ i,g a*(π i*g i) := Finset.sum_le_sum fun i _=>by
        have H:=mul_le_mul_of_nonneg_left (hmax i) (mul_nonneg (hπn i) (hgn i))
        nlinarith
      _ = g a := by rw [←Finset.mul_sum]; change g a*mean π g=g a; rw [hg,mul_one]
  have hmin1 : g b≤1 := by
    calc
      g b = (∑i,π i)*g b := by rw [hπ,one_mul]
      _ = ∑i,π i*g b := Finset.sum_mul _ _ _
      _ ≤ ∑i,π i*g i := Finset.sum_le_sum fun i _=>mul_le_mul_of_nonneg_left (hmin i) (hπn i)
      _ = 1 := hg
  refine ⟨a,b,hmax,hmin,?_⟩
  rw [centered_norm π g hπ hg]
  linarith

omit [DecidableEq V] in
theorem density_square_energy (c : V→V→ℝ) (π g : V→ℝ) (x : V) (R : ℝ)
    (hπ : ∑ i,π i=1) (hπn : ∀i,0≤π i) (hgn : ∀i,0≤g i) (hg : mean π g=1)
    (hR : ∀ (f : V→ℝ) (i j : V),(f i-f j)^2≤R*energy c f) :
    normSq π (fun i=>g i-1)^2≤R*energy c (fun i=>g i-1) := by
  obtain ⟨a,b,_,_,h⟩:=density_oscillation π g x hπ hπn hgn hg
  have hpos:=normSq_nonneg π (fun i=>g i-1) hπn
  have H:=hR (fun i=>g i-1) a b
  have hsq : normSq π (fun i=>g i-1)^2≤(g a-g b)^2 := by
    exact pow_le_pow_left₀ hpos h _
  have H' : (g a-g b)^2≤R*energy c (fun i=>g i-1) := by
    convert H using 1
    ring
  exact hsq.trans H'

noncomputable def productEnergy (c : V→V→ℝ) (π : V→ℝ) (f : V→V→ℝ) : ℝ :=
  (∑ j,π j*energy c (fun i=>f i j))+(∑ i,π i*energy c (f i))

def productNorm (π : V→ℝ) (f : V→V→ℝ) : ℝ :=
  ∑ i,∑ j,π i*π j*(f i j)^2

omit [DecidableEq V] in
theorem first_slice_energy (c : V→V→ℝ) (π : V→ℝ) (f : V→V→ℝ) (R : ℝ)
    (hπ : ∑ i,π i=1) (hπn : ∀i,0≤π i) (hdiag : ∀i,f i i=0)
    (hR : ∀ (g : V→ℝ) (i j : V),(g i-g j)^2≤R*energy c g) :
    productNorm π f≤R*(∑ j,π j*energy c (fun i=>f i j)) := by
  have hp (i j : V) : (f i j)^2≤R*energy c (fun k=>f k j) := by
    have H:=hR (fun k=>f k j) i j
    simpa [hdiag] using H
  unfold productNorm
  rw [Finset.sum_comm]
  calc
    _ ≤ ∑ j,∑ i,π i*π j*(R*energy c (fun k=>f k j)) :=
      Finset.sum_le_sum fun j _=>Finset.sum_le_sum fun i _=>
        mul_le_mul_of_nonneg_left (hp i j) (mul_nonneg (hπn i) (hπn j))
    _ = ∑ j,(∑ i,π i)*(π j*(R*energy c (fun k=>f k j))) := by
      simp only [Finset.sum_mul,mul_assoc]
    _ = _ := by
      simp only [hπ,one_mul,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring

omit [DecidableEq V] in
theorem second_slice_energy (c : V→V→ℝ) (π : V→ℝ) (f : V→V→ℝ) (R : ℝ)
    (hπ : ∑ i,π i=1) (hπn : ∀i,0≤π i) (hdiag : ∀i,f i i=0)
    (hR : ∀ (g : V→ℝ) (i j : V),(g i-g j)^2≤R*energy c g) :
    productNorm π f≤R*(∑ i,π i*energy c (f i)) := by
  have H:=first_slice_energy c π (fun i j=>f j i) R hπ hπn hdiag hR
  unfold productNorm at H ⊢
  rw [Finset.sum_comm] at H
  simpa [mul_comm] using H

omit [DecidableEq V] in
theorem killed_product_coercive (c : V→V→ℝ) (π : V→ℝ) (f : V→V→ℝ) (R : ℝ)
    (hπ : ∑ i,π i=1) (hπn : ∀i,0≤π i) (hdiag : ∀i,f i i=0) (hRp : 0<R)
    (hR : ∀ (g : V→ℝ) (i j : V),(g i-g j)^2≤R*energy c g) :
    (2/R)*productNorm π f≤productEnergy c π f := by
  have h1:=first_slice_energy c π f R hπ hπn hdiag hR
  have h2:=second_slice_energy c π f R hπ hπn hdiag hR
  unfold productEnergy
  rw [div_mul_eq_mul_div,div_le_iff₀ hRp]
  linarith

def productGenerator (q : V→V→ℝ) (f : V→V→ℝ) (i j : V) : ℝ :=
  gen q (fun k=>f k j) i+gen q (f i) j

def killedGenerator (q : V→V→ℝ) (f : V→V→ℝ) (i j : V) : ℝ :=
  if i=j then 0 else productGenerator q f i j

omit [DecidableEq V] in
theorem product_gen_energy (q : V→V→ℝ) (π : V→ℝ) (f : V→V→ℝ)
    (hstat : stationary q π) :
    -(∑ i,∑ j,π i*π j*f i j*productGenerator q f i j)=productEnergy (conductance q π) π f := by
  unfold productGenerator productEnergy
  simp_rw [mul_add,Finset.sum_add_distrib,neg_add]
  congr 1
  · rw [Finset.sum_comm]
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    rw [←gen_energy_identity q π (fun i=>f i j) hstat]
    rw [mul_neg,←Finset.sum_neg_distrib]
    simp only [Finset.mul_sum]
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  · rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [←gen_energy_identity q π (f i) hstat]
    rw [mul_neg,←Finset.sum_neg_distrib]
    simp only [Finset.mul_sum]
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring

theorem killed_gen_energy (q : V→V→ℝ) (π : V→ℝ) (f : V→V→ℝ)
    (hstat : stationary q π) (hdiag : ∀i,f i i=0) :
    -(∑ i,∑ j,π i*π j*f i j*killedGenerator q f i j)=productEnergy (conductance q π) π f := by
  rw [←product_gen_energy q π f hstat]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  unfold killedGenerator
  split_ifs with h
  · subst j; simp [hdiag]
  · rfl

end AldousMeeting

#print axioms AldousMeeting.centered_norm
#print axioms AldousMeeting.normSq_nonneg
#print axioms AldousMeeting.density_oscillation
#print axioms AldousMeeting.density_square_energy
#print axioms AldousMeeting.first_slice_energy
#print axioms AldousMeeting.second_slice_energy
#print axioms AldousMeeting.killed_product_coercive
#print axioms AldousMeeting.product_gen_energy
#print axioms AldousMeeting.killed_gen_energy
