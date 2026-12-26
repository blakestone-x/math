import EJMPhysical
open scoped BigOperators
namespace EJMOrbitGeometry
open EJMFinite EJMPhysical
noncomputable section
set_option maxHeartbeats 1000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

theorem Z_inner {n : ℕ} (c : Q n) (f g : Amp n) :
    inner (Z c f) (Z c g)=inner f g := by
  unfold inner
  congr 1
  apply Finset.sum_congr rfl
  intro z hz
  have hsq : (char c z:ℂ)*(char c z:ℂ)=1 := by
    change (sign2 (dot c z):ℂ)*(sign2 (dot c z):ℂ)=1
    exact sign_square _
  simp only [Z,map_mul,map_intCast]
  calc
    _ = ((char c z:ℂ)*(char c z:ℂ))*((starRingEnd ℂ) (f z)*g z) := by ring
    _ = _ := by rw [hsq,one_mul]

theorem inner_scalar_right {n : ℕ} (c : ℂ) (f g : Amp n) :
    inner f (scalar c g)=c*inner f g := by
  unfold inner scalar
  rw [← mul_div_assoc,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro z hz
  ring

theorem P_Z {n : ℕ} (r : Row n) (c : Q n) (f : Amp n) :
    P r (Z c f)=scalar (char c r.a:ℂ) (Z c (P r f)) := by
  funext z
  simp only [P,scalar,X,Z,char_add,Int.cast_mul]
  ring

theorem orbit_expectation {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (axis : Axis)
    (s : Q n → Bool) (θ : ℝ) (c : Q n) :
    inner (U hn (orbitAmp s θ c)) (physical j axis (U hn (orbitAmp s θ c))) =
      (char c (row n hn j axis).a:ℂ)*
        inner (U hn (perturbedAmp s θ)) (physical j axis (U hn (perturbedAmp s θ))) := by
  change inner (U hn (Z c (perturbedAmp s θ))) (physical j axis (U hn (Z c (perturbedAmp s θ)))) = _
  have hp : ∀ f : Amp n, physical j axis (U hn f)=U hn (P (row n hn j axis) f) := by
    intro f
    rw [← physical_pullback hn j axis,U_Udag]
  rw [hp,hp,U_inner,U_inner,P_Z,inner_scalar_right,Z_inner]

theorem v_nonzero {n : ℕ} (hn : 2 ≤ n) (j : Fin n) : v n hn j ≠ 0 := by
  have hj := j.isLt
  unfold v
  by_cases h0 : j.val=0
  · rw [if_pos h0]
    exact unit_nonzero _
  · rw [if_neg h0]
    by_cases hl : j.val+1=n
    · rw [if_pos hl]
      exact unit_nonzero _
    · rw [if_neg hl]
      intro h
      have he := congrFun h j
      have hne : j≠(⟨j.val-1,by omega⟩:Fin n) := by intro hh; have hv := congrArg Fin.val hh; simp at hv; omega
      simp [unit_other hne,unit_self] at he

theorem row_a_X {n : ℕ} (hn : 2 ≤ n) (j : Fin n) : (row n hn j Axis.X).a=v n hn j := rfl
theorem row_a_Y {n : ℕ} (hn : 2 ≤ n) (j : Fin n) : (row n hn j Axis.Y).a=v n hn j+unit (lastN n hn) := rfl
theorem row_a_Z {n : ℕ} (hn : 2 ≤ n) (j : Fin n) : (row n hn j Axis.Z).a=unit (lastN n hn) := rfl

theorem all_four_sign_patterns {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (a b : ZMod 2) :
    ∃ c : Q n, char c (row n hn j Axis.X).a=sign2 a ∧
      char c (row n hn j Axis.Y).a=sign2 (a+b) ∧
      char c (row n hn j Axis.Z).a=sign2 b := by
  have hne := v_nonzero hn j
  have h : ∃ i : Fin n, v n hn j i=1 := by
    by_contra! hh
    apply hne
    funext i
    have hz : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
    exact (hz _).resolve_right (hh i)
  obtain ⟨i,hi⟩ := h
  have hil : i≠lastN n hn := by
    intro he
    rw [he,v_last_zero hn j] at hi
    exact zero_ne_one hi
  let c : Q n := fun k => if k=i then a else if k=lastN n hn then b else 0
  have hc : c i=a := by simp [c]
  have hcl : c (lastN n hn)=b := by simp [c,Ne.symm hil]
  have hd : dot c (v n hn j)=a := by
    unfold dot
    rw [Finset.sum_eq_single i]
    · rw [hc,hi,mul_one]
    · intro k hk hki
      by_cases hk' : k=lastN n hn
      · rw [hk',v_last_zero,mul_zero]
      · simp [c,hki,hk']
    · simp
  have hZ : dot c (unit (lastN n hn))=b := by rw [dot_unit,hcl]
  refine ⟨c,?_,?_,?_⟩
  · simp [row_a_X,char,hd,sign2]
  · simp [row_a_Y,char,dot_add_right,hd,hZ,sign2]
  · simp [row_a_Z,char,hZ,sign2]

theorem sign_pattern_relation {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (c : Q n) :
    char c (row n hn j Axis.Y).a =
      char c (row n hn j Axis.X).a*char c (row n hn j Axis.Z).a := by
  rw [row_a_X,row_a_Y,row_a_Z,char_add]

def localVec {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (f : Amp n) : ℝ × ℝ × ℝ :=
  ((inner f (physical j Axis.X f)).re,(inner f (physical j Axis.Y f)).re,(inner f (physical j Axis.Z f)).re)

def signedPoint (x y z : ℝ) (a b : ZMod 2) : ℝ × ℝ × ℝ :=
  ((sign2 a:ℝ)*x,(sign2 (a+b):ℝ)*y,(sign2 b:ℝ)*z)

def sqNorm (p : ℝ × ℝ × ℝ) : ℝ := p.1^2+p.2.1^2+p.2.2^2
def sqDist (p q : ℝ × ℝ × ℝ) : ℝ := (p.1-q.1)^2+(p.2.1-q.2.1)^2+(p.2.2-q.2.2)^2

theorem sign2_real_sq (a : ZMod 2) : (sign2 a:ℝ)^2=1 := by
  by_cases h : a=0 <;> simp [sign2,h]

theorem tetra_radius (x y z r : ℝ) (hx : x^2=r^2) (hy : y^2=r^2) (hz : z^2=r^2)
    (a b : ZMod 2) : sqNorm (signedPoint x y z a b)=3*r^2 := by
  simp only [sqNorm,signedPoint,mul_pow,sign2_real_sq,one_mul,hx,hy,hz]
  ring

theorem tetra_distance (x y z r : ℝ) (hx : x^2=r^2) (hy : y^2=r^2) (hz : z^2=r^2)
    (a b c d : ZMod 2) (hne : (a,b)≠(c,d)) :
    sqDist (signedPoint x y z a b) (signedPoint x y z c d)=8*r^2 := by
  have hb : ∀ a : ZMod 2,a=0 ∨ a=1 := by decide +kernel
  rcases hb a with ha|ha <;> rcases hb b with hb'|hb' <;>
  rcases hb c with hc|hc <;> rcases hb d with hd|hd <;>
  subst a <;> subst b <;> subst c <;> subst d <;>
  simp [sqDist,signedPoint,sign2,show (1:ZMod 2)+1=0 by decide] at hne ⊢ <;>
  nlinarith [hx,hy,hz]

theorem orbit_local_vec {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (s : Q n → Bool) (θ : ℝ) (c : Q n) :
    localVec hn j (U hn (orbitAmp s θ c)) =
      signedPoint (localVec hn j (U hn (perturbedAmp s θ))).1
        (localVec hn j (U hn (perturbedAmp s θ))).2.1 (localVec hn j (U hn (perturbedAmp s θ))).2.2
        (dot c (v n hn j)) (dot c (unit (lastN n hn))) := by
  simp only [localVec,signedPoint,orbit_expectation,row_a_X,row_a_Y,row_a_Z,
    char,dot_add_right,sign2,Complex.mul_re,Complex.intCast_re,Complex.intCast_im,zero_mul,sub_zero]
  rfl

theorem orbit_local_vec_surjective {n : ℕ} (hn : 2 ≤ n) (j : Fin n) (s : Q n → Bool) (θ : ℝ)
    (a b : ZMod 2) :
    ∃ c : Q n, localVec hn j (U hn (orbitAmp s θ c)) =
      signedPoint (localVec hn j (U hn (perturbedAmp s θ))).1
        (localVec hn j (U hn (perturbedAmp s θ))).2.1 (localVec hn j (U hn (perturbedAmp s θ))).2.2 a b := by
  obtain ⟨c,hx,hy,hz⟩ := all_four_sign_patterns hn j a b
  refine ⟨c,?_⟩
  simp only [localVec,signedPoint,orbit_expectation,hx,hy,hz,Complex.mul_re,Complex.intCast_re,
    Complex.intCast_im,zero_mul,sub_zero]

/-- Actual physical orbit local Bloch vectors are precisely the four signed points
    of the common-radius tetrahedron (coalescing at the zero endpoint). -/
theorem all_n_physical_tetrahedra (n : ℕ) (hn : 5 ≤ n) :
    ∃ s : Q n → Bool, s 0=false ∧ ∀ (j : Fin n) (θ : ℝ),
      let p := localVec (by omega) j (U (by omega) (perturbedAmp s θ))
      let r := (2*Real.cos θ)/(2^n:ℝ)
      p.1^2=r^2 ∧ p.2.1^2=r^2 ∧ p.2.2^2=r^2 ∧
      (∀ c : Q n, sqNorm (localVec (by omega) j (U (by omega) (orbitAmp s θ c)))=3*r^2) ∧
      (∀ a b : ZMod 2, ∃ c : Q n, localVec (by omega) j (U (by omega) (orbitAmp s θ c)) =
        signedPoint p.1 p.2.1 p.2.2 a b) ∧
      (∀ a b c d : ZMod 2, (a,b)≠(c,d) →
        sqDist (signedPoint p.1 p.2.1 p.2.2 a b) (signedPoint p.1 p.2.1 p.2.2 c d)=8*r^2) := by
  obtain ⟨s,h0,h⟩ := physical_all_n_cosine n hn
  refine ⟨s,h0,?_⟩
  intro j θ
  dsimp only
  let p := localVec (by omega) j (U (by omega) (perturbedAmp s θ))
  let r : ℝ := (2*Real.cos θ)/(2^n:ℝ)
  have hs : ∀ axis : Axis, ((inner (U (by omega) (perturbedAmp s θ)) (physical j axis (U (by omega) (perturbedAmp s θ)))).re)^2=r^2 := by
    intro axis
    obtain ⟨η,hη,hv⟩ := h j axis
    rw [hv θ,Complex.ofReal_re]
    rcases hη with he|he <;> rw [he] <;> dsimp [r] <;> ring
  have hx : p.1^2=r^2 := hs Axis.X
  have hy : p.2.1^2=r^2 := hs Axis.Y
  have hz : p.2.2^2=r^2 := hs Axis.Z
  refine ⟨hx,hy,hz,?_,?_,?_⟩
  · intro c
    rw [orbit_local_vec]
    exact tetra_radius _ _ _ r hx hy hz _ _
  · exact orbit_local_vec_surjective (by omega) j s θ
  · exact tetra_distance _ _ _ r hx hy hz

end
end EJMOrbitGeometry

#print axioms EJMOrbitGeometry.Z_inner
#print axioms EJMOrbitGeometry.inner_scalar_right
#print axioms EJMOrbitGeometry.P_Z
#print axioms EJMOrbitGeometry.orbit_expectation
#print axioms EJMOrbitGeometry.v_nonzero
#print axioms EJMOrbitGeometry.row_a_X
#print axioms EJMOrbitGeometry.row_a_Y
#print axioms EJMOrbitGeometry.row_a_Z
#print axioms EJMOrbitGeometry.all_four_sign_patterns
#print axioms EJMOrbitGeometry.sign_pattern_relation
#print axioms EJMOrbitGeometry.sign2_real_sq
#print axioms EJMOrbitGeometry.tetra_radius
#print axioms EJMOrbitGeometry.tetra_distance
#print axioms EJMOrbitGeometry.orbit_local_vec
#print axioms EJMOrbitGeometry.orbit_local_vec_surjective
#print axioms EJMOrbitGeometry.all_n_physical_tetrahedra
