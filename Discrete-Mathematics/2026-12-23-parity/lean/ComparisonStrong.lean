import RobustRoot
/-! The robust construction has exactly the same strict thresholds as
ordinary degree-diameter two, in the sense defined below. -/
namespace Robust
open Finset Transfer
set_option maxHeartbeats 700000

def UniformStrong (a b : ℕ) : Prop :=
  ∃ u v : ℕ, 0 < v ∧ a*v < b*u ∧
    ∃ D₀ : ℕ, ∀ m : ℕ, 0 < m → ∀ D ≥ m*D₀,
      ∃ N : ℕ, u*D^2 < v*(m*N) ∧ Strong N D m

theorem same_threshold (a b : ℕ) (hb : 0 < b) :
    Uniform a b ↔ UniformStrong a b := by
  constructor
  · intro h
    obtain ⟨n,d,r,nz,S,E,hn,hr,hsz,he,hs,hc,ratio⟩ := (finite_criterion a b hb).1.mpr h
    let t := (d+4*r)^2
    change a*t < b*n at ratio
    refine ⟨a+n,b+t,by omega,by nlinarith,from_certificate ?_⟩
    exact ⟨n,d,r,nz,S,E,hn,hr,hsz,he,hs,hc,
      show (a+n)*t < (b+t)*n by nlinarith⟩
  rintro ⟨u,v,hv,hu,D₀,g⟩
  refine ⟨u,v,hv,hu,D₀,fun D hd => ?_⟩
  obtain ⟨N,h,t⟩ := g 1 (by decide) D (by simpa using hd)
  rw [one_mul] at h
  exact ⟨N,h,t.graph (by decide)⟩

theorem counting {N D m : ℕ} [NeZero N] (h : Strong N D m) :
    2*m*N ≤ D^2 := by
  classical
  obtain ⟨T,_,_,sz,_,c,_⟩ := h
  choose J hj hits using c
  let e (z : ZMod N) := (Fintype.equivFinOfCardEq
    (show Fintype.card (J z) = 2*m by rw [Fintype.card_coe,hj])).symm
  let g (z : ZMod N) (i : Fin (2*m)) := (e z i).val
  let f (s : ZMod N × Fin (2*m)) : ZMod N × ZMod N := (g s.1 s.2,s.1-g s.1 s.2)
  have inj : Function.Injective f := by
    rintro ⟨z,i⟩ ⟨w,j⟩ eq
    change (g z i,z-g z i) = (g w j,w-g w j) at eq
    obtain ⟨a,b⟩ := Prod.mk.inj eq
    rw [a] at b
    have hzw : z = w := sub_left_inj.mp b
    subst w
    exact Prod.ext rfl ((e z).injective (Subtype.ext a))
  have sub : univ.image f ⊆ T ×ˢ T := by
    intro p hp
    obtain ⟨⟨z,i⟩,_,rfl⟩ := mem_image.mp hp
    exact mem_product.mpr (hits z _ (e z i).property)
  have le := card_le_card sub
  rw [card_image_of_injective _ inj,card_univ,Fintype.card_prod,ZMod.card,Fintype.card_fin,
    card_product,sz,mul_comm N] at le
  rwa [sq]

-- The parity map by itself cannot exceed its positive fixed point.
theorem ceiling (x : ℝ) (hx : 0 ≤ x) (hu : x ≤ Real.sqrt 2 - 1) :
    2*x/(1+x)^2 ≤ Real.sqrt 2 - 1 := by
  have s : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have b : Real.sqrt 2 < 2 := (Real.sqrt_lt (by norm_num) (by norm_num)).mpr (by norm_num)
  apply (div_le_iff₀ (by positivity : (0:ℝ)<(1+x)^2)).mpr
  have t : 0 ≤ ((Real.sqrt 2 - 1)-x)*(1-x*(Real.sqrt 2 - 1)) :=
    mul_nonneg (sub_nonneg.mpr hu) (sub_nonneg.mpr
      (by nlinarith [mul_le_mul_of_nonneg_left (show Real.sqrt 2 - 1 ≤ 1 by linarith) hx]))
  nlinarith [congrArg (fun y : ℝ => x*y) s]

#print axioms same_threshold
#print axioms counting
#print axioms ceiling
end Robust
