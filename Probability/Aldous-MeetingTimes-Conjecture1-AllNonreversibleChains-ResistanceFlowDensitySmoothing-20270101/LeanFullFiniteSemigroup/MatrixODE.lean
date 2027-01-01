import DensityProduct
import ScalarODE
namespace AldousMeeting
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def adjointRates (q : V→V→ℝ) (π : V→ℝ) (i j : V) : ℝ :=
  π j*q j i/π i

omit [Fintype V] [DecidableEq V] in
theorem adjoint_conductance (q : V→V→ℝ) (π : V→ℝ) (hπ : ∀i,0<π i) :
    conductance (adjointRates q π) π=conductance q π := by
  funext i j
  unfold conductance adjointRates
  field_simp [(hπ i).ne',(hπ j).ne']
  ring

omit [DecidableEq V] in
theorem adjoint_stationary (q : V→V→ℝ) (π : V→ℝ) (hstat : stationary q π)
    (hπ : ∀i,0<π i) :
    stationary (adjointRates q π) π := by
  intro i
  unfold adjointRates
  have H (j : V) : π j*(π i*q i j/π j)=π i*q i j := by field_simp [(hπ j).ne']
  simp_rw [H,←Finset.mul_sum,←Finset.sum_div]
  rw [hstat i]
  field_simp [(hπ i).ne']

omit [DecidableEq V] in
theorem norm_derivative (π : V→ℝ) (g : ℝ→V→ℝ) (d : V→ℝ) (t : ℝ)
    (hd : ∀i,HasDerivAt (fun u=>g u i) (d i) t) :
    HasDerivAt (fun u=>normSq π (g u)) (2*∑ i,π i*g t i*d i) t := by
  have H:=HasDerivAt.fun_sum (u:=(Finset.univ : Finset V))
    (fun i _=>((hd i).pow 2).const_mul (π i))
  convert H using 1
  · simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring

omit [DecidableEq V] in
theorem gen_sub_const (q : V→V→ℝ) (f : V→ℝ) (a : ℝ) (i : V) :
    gen q (fun j=>f j-a) i=gen q f i := by
  unfold gen
  apply Finset.sum_congr rfl
  intro j _
  ring

omit [DecidableEq V] in
theorem density_ODE_derivative (q : V→V→ℝ) (π : V→ℝ) (g : ℝ→V→ℝ) (t : ℝ)
    (hstat : stationary q π) (hπ : ∀i,0<π i)
    (hd : ∀i,HasDerivAt (fun u=>g u i) (gen (adjointRates q π) (g t) i) t) :
    HasDerivAt (fun u=>normSq π (fun i=>g u i-1))
      (-2*energy (conductance q π) (fun i=>g t i-1)) t := by
  have HD (i : V) : HasDerivAt (fun u=>g u i-1)
      (gen (adjointRates q π) (fun j=>g t j-1) i) t := by
    rw [gen_sub_const]
    exact (hd i).sub_const 1
  have H:=norm_derivative π (fun u i=>g u i-1) _ t HD
  have E:=gen_energy_identity (adjointRates q π) π (fun i=>g t i-1)
        (adjoint_stationary q π hstat hπ)
  rw [adjoint_conductance q π hπ] at E
  convert H using 1
  linarith

omit [DecidableEq V] in
theorem density_smoothing (q : V→V→ℝ) (π : V→ℝ) (g : ℝ→V→ℝ) (x : V) (R t : ℝ)
    (hstat : stationary q π) (hπ : ∀i,0<π i) (hπ1 : ∑ i,π i=1)
    (hR : ∀(f : V→ℝ) (i j : V),(f i-f j)^2≤R*energy (conductance q π) f)
    (hRp : 0<R) (ht : 0<t)
    (hg : ∀u≥0,∀i,0≤g u i) (hmean : ∀u≥0,mean π (g u)=1)
    (hd : ∀u≥0,∀i,HasDerivAt (fun v=>g v i) (gen (adjointRates q π) (g u) i) u) :
    normSq π (g t)≤1+R/(2*t) := by
  let A : ℝ→ℝ := fun u=>normSq π (fun i=>g u i-1)
  let D : ℝ→ℝ := fun u=> -2*energy (conductance q π) (fun i=>g u i-1)
  have hA : ∀u≥0,0≤A u := fun u _=>normSq_nonneg π _ (fun i=>(hπ i).le)
  have hD : ∀u≥0,HasDerivAt A (D u) u := fun u hu=>density_ODE_derivative q π g u hstat hπ (hd u hu)
  have hi : ∀u≥0,D u≤ -2*(A u)^2/R := by
    intro u hu
    have H:=density_square_energy (conductance q π) π (g u) x R hπ1 (fun i=>(hπ i).le) (hg u hu) (hmean u hu) hR
    change A u^2≤R*energy (conductance q π) (fun i=>g u i-1) at H
    have H' : A u^2/R ≤ energy (conductance q π) (fun i=>g u i-1) :=
      (div_le_iff₀ hRp).mpr (by simpa [mul_comm] using H)
    unfold D
    calc
      _ ≤ -2*(A u^2/R) := by linarith
      _ = _ := by ring
  have H:=riccati_bound A D R t hRp ht hA hD hi
  unfold A at H
  rw [centered_norm π (g t) hπ1 (hmean t ht.le)] at H
  linarith

omit [DecidableEq V] in
theorem product_norm_derivative (π : V→ℝ) (g : ℝ→V→V→ℝ) (d : V→V→ℝ) (t : ℝ)
    (hd : ∀i j,HasDerivAt (fun u=>g u i j) (d i j) t) :
    HasDerivAt (fun u=>productNorm π (g u)) (2*∑ i,∑ j,π i*π j*g t i j*d i j) t := by
  have H:=HasDerivAt.fun_sum (u:=(Finset.univ : Finset V)) (fun i _=>
      HasDerivAt.fun_sum (u:=(Finset.univ : Finset V)) (fun j _=>((hd i j).pow 2).const_mul (π i*π j)))
  convert H using 1
  · simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring

theorem killed_ODE_decay (q : V→V→ℝ) (π : V→ℝ) (g : ℝ→V→V→ℝ) (R t : ℝ)
    (hstat : stationary q π) (hπ : ∀i,0≤π i) (hπ1 : ∑ i,π i=1)
    (hRp : 0<R) (ht : 0≤t)
    (hdiag : ∀u≥0,∀i,g u i i=0)
    (hR : ∀ (f : V→ℝ) (i j : V),(f i-f j)^2≤R*energy (conductance q π) f)
    (hd : ∀u≥0,∀i j,HasDerivAt (fun v=>g v i j) (killedGenerator q (g u) i j) u) :
    productNorm π (g t)≤Real.exp (-(4/R)*t)*productNorm π (g 0) := by
  let A : ℝ→ℝ := fun u=>productNorm π (g u)
  let D : ℝ→ℝ := fun u=> -2*productEnergy (conductance q π) π (g u)
  have hD (u : ℝ) (hu : 0≤u) : HasDerivAt A (D u) u := by
    have H:=product_norm_derivative π g (killedGenerator q (g u)) u (hd u hu)
    have E:=killed_gen_energy q π (g u) hstat (hdiag u hu)
    unfold A D
    convert H using 1
    linarith only [E]
  have hi (u : ℝ) (hu : 0≤u) : D u≤ -(4/R)*A u := by
    have H:=killed_product_coercive (conductance q π) π (g u) R hπ1 hπ (hdiag u hu) hRp hR
    unfold A D
    calc
      _ ≤ -2*((2/R)*productNorm π (g u)) := by linarith
      _ = _ := by ring
  exact exponential_decay A D (4/R) t ht hD hi

end AldousMeeting

#print axioms AldousMeeting.adjoint_conductance
#print axioms AldousMeeting.adjoint_stationary
#print axioms AldousMeeting.norm_derivative
#print axioms AldousMeeting.gen_sub_const
#print axioms AldousMeeting.density_ODE_derivative
#print axioms AldousMeeting.density_smoothing
#print axioms AldousMeeting.product_norm_derivative
#print axioms AldousMeeting.killed_ODE_decay
