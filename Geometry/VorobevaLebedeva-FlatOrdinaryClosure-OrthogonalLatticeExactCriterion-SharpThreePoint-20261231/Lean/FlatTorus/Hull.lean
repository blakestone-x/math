import FlatTorus.Strip
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecificLimits.Basic
namespace FlatTorus
noncomputable section

def H : Set Torus := ordinaryHull sources

theorem mem_a : pi a ∈ H := hull_contains _ (by simp [sources])
theorem mem_b : pi b ∈ H := hull_contains _ (by simp [sources])
theorem mem_c : pi c ∈ H := hull_contains _ (by simp [sources])
theorem H_strong : Strong H := hull_strong _

theorem circle_of_opposite {S : Set Torus} (hS : Strong S) (z y : ℝ)
    (h0 : pi (z,y) ∈ S) (h1 : pi (z+1/2,y) ∈ S) :
    ∀ x : ℝ, pi (x,y) ∈ S := by
  intro x
  let k := ⌊x-z⌋
  let u := x-(k:ℝ)
  have h0u : z ≤ u := by have := Int.floor_le (x-z); dsimp [u,k]; linarith
  have h1u : u ≤ z+1 := by have := Int.lt_floor_add_one (x-z); dsimp [u,k]; linarith
  have hshift : shift (u,y) k 0 = (x,y) := by
    apply Prod.ext <;> simp [shift,deck,u]
  rw [← hshift,pi_shift]
  by_cases hu : u ≤ z+1/2
  · have hm : Nearest (z,y) (z+1/2,y) := nearest_normal _ _ (by change |z+1/2-z| ≤ (1/2:ℝ); rw [show z+1/2-z=(1/2:ℝ) by ring]; norm_num) (by norm_num)
    have hh := hS _ _ h0 h1 hm (2*(u-z)) (by linarith) (by linarith)
    have he : interp (z,y) (z+1/2,y) (2*(u-z)) = (u,y) := by
      apply Prod.ext <;> simp [interp] <;> ring
    rw [he] at hh; exact hh
  · have hz : pi (z+1,y) ∈ S := by
      have he : shift (z,y) 1 0 = (z+1,y) := by simp [shift,deck]
      rw [← he,pi_shift]; exact h0
    have hm : Nearest (z+1/2,y) (z+1,y) := nearest_normal _ _ (by change |z+1-(z+1/2)| ≤ (1/2:ℝ); rw [show z+1-(z+1/2)=(1/2:ℝ) by ring]; norm_num) (by norm_num)
    have hh := hS _ _ h1 hz hm (2*(u-(z+1/2))) (by linarith) (by linarith)
    have he : interp (z+1/2,y) (z+1,y) (2*(u-(z+1/2))) = (u,y) := by
      apply Prod.ext <;> simp [interp] <;> ring
    rw [he] at hh; exact hh

theorem middle_circle : ∀ x : ℝ, pi (x,3/16) ∈ H := by
  have hm : Nearest a b := nearest_normal _ _ (by norm_num [a,b]) (by norm_num [a,b])
  have hd := H_strong a b mem_a mem_b hm (1/2) (by norm_num) (by norm_num)
  have he : interp a b (1/2) = ((1/6:ℝ),(3/16:ℝ)) := by norm_num [interp,a,b]
  rw [he] at hd
  have hc : pi ((1/6:ℝ)+1/2,3/16) ∈ H := by convert mem_c using 2; norm_num [c]
  exact circle_of_opposite H_strong (1/6) (3/16) hd hc

theorem rise_circle (z y0 y : ℝ) (hbase : pi (z,y0) ∈ H)
    (hy : |y-y0| ≤ 3/8) (hc : ∀ x : ℝ, pi (x,y) ∈ H) :
    ∀ x : ℝ, pi (x,(y0+y)/2) ∈ H := by
  have hm1 : Nearest (z,y0) (z-1/2,y) := nearest_normal _ _ (by change |z-1/2-z| ≤ (1/2:ℝ); rw [show z-1/2-z=-(1/2:ℝ) by ring]; norm_num) hy
  have hm2 : Nearest (z,y0) (z+1/2,y) := nearest_normal _ _ (by change |z+1/2-z| ≤ (1/2:ℝ); rw [show z+1/2-z=(1/2:ℝ) by ring]; norm_num) hy
  have h1 := H_strong _ _ hbase (hc (z-1/2)) hm1 (1/2) (by norm_num) (by norm_num)
  have h2 := H_strong _ _ hbase (hc (z+1/2)) hm2 (1/2) (by norm_num) (by norm_num)
  have he1 : interp (z,y0) (z-1/2,y) (1/2) = (z-1/4,(y0+y)/2) := by
    apply Prod.ext <;> simp [interp] <;> ring
  have he2 : interp (z,y0) (z+1/2,y) (1/2) = (z-1/4+1/2,(y0+y)/2) := by
    apply Prod.ext <;> simp [interp] <;> ring
  rw [he1] at h1; rw [he2] at h2
  exact circle_of_opposite H_strong (z-1/4) ((y0+y)/2) h1 h2

def upper (n : ℕ) : ℝ := 3/8-(3/16:ℝ)*(1/2)^n

theorem upper_bounds (n : ℕ) : 3/16 ≤ upper n ∧ upper n < 3/8 := by
  have h1 : (1/2:ℝ)^n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h2 : 0 < (1/2:ℝ)^n := pow_pos (by norm_num) _
  unfold upper
  constructor <;> linarith

theorem upper_succ (n : ℕ) : upper (n+1) = (3/8+upper n)/2 := by
  simp [upper,pow_succ]; ring

theorem upper_circle (n : ℕ) : ∀ x : ℝ, pi (x,upper n) ∈ H := by
  induction n with
  | zero => have he : upper 0 = 3/16 := by norm_num [upper]
            rw [he]; exact middle_circle
  | succ n ih =>
    rw [upper_succ]
    have hn := upper_bounds n
    exact rise_circle (1/3) (3/8) (upper n) mem_b
      (abs_le.mpr ⟨by linarith [hn.1],by linarith [hn.2]⟩) ih

open Filter Topology

theorem upper_lim : Tendsto upper atTop (𝓝 (3/8)) := by
  have h : Tendsto (fun n : ℕ => (1/2:ℝ)^n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have h' := (tendsto_const_nhds : Tendsto (fun _ : ℕ => (3/8:ℝ)) atTop (𝓝 (3/8))).sub (tendsto_const_nhds.mul h :
      Tendsto (fun n : ℕ => (3/16:ℝ)*(1/2)^n) atTop (𝓝 ((3/16:ℝ)*0)))
  simpa only [mul_zero,sub_zero] using (h' : Tendsto upper atTop (𝓝 ((3/8:ℝ)-(3/16:ℝ)*0)))

theorem q_closure : pi ((1/2:ℝ),(3/8:ℝ)) ∈ closure H := by
  have h : Tendsto (fun n : ℕ => pi ((1/2:ℝ),upper n)) atTop (𝓝 (pi ((1/2:ℝ),(3/8:ℝ)))) :=
    continuous_pi.continuousAt.tendsto.comp (tendsto_const_nhds.prodMk_nhds upper_lim)
  exact mem_closure_of_tendsto h (Eventually.of_forall (fun n => upper_circle n (1/2)))

end
end FlatTorus

#print axioms FlatTorus.mem_a
#print axioms FlatTorus.mem_b
#print axioms FlatTorus.mem_c
#print axioms FlatTorus.H_strong
#print axioms FlatTorus.circle_of_opposite
#print axioms FlatTorus.middle_circle
#print axioms FlatTorus.rise_circle
#print axioms FlatTorus.upper_bounds
#print axioms FlatTorus.upper_succ
#print axioms FlatTorus.upper_circle
#print axioms FlatTorus.upper_lim
#print axioms FlatTorus.q_closure
