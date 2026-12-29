import Mathlib.Tactic
namespace CyclicSampling
variable {X : Type*}

def sample {N : ℕ} (γ : ℝ→X) (a t : ℝ) (i : ZMod N) : X :=
  γ (t+(i.val:ℝ)*a)

theorem index_residue (N : ℕ) [NeZero N] (i : ZMod N) (k : ℤ) :
    (N:ℤ) ∣ (i.val:ℤ)+k-((i+(k:ZMod N)).val:ℤ) := by
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ N).mp
  push_cast
  simp [ZMod.natCast_val,ZMod.cast_id]

theorem sample_shift (N : ℕ) [NeZero N] (γ : ℝ→X) (a t : ℝ)
    (hγ : Function.Periodic γ ((N:ℝ)*a)) (k : ℤ) (i : ZMod N) :
    sample γ a (t+(k:ℝ)*a) i = sample γ a t (i+(k:ZMod N)) := by
  obtain ⟨l,hl⟩ := index_residue N i k
  have he : t+(k:ℝ)*a+(i.val:ℝ)*a =
      t+((i+(k:ZMod N)).val:ℝ)*a + (l:ℝ)*((N:ℝ)*a) := by
    have hh := congrArg (fun z : ℤ => (z:ℝ)) hl
    push_cast at hh
    linear_combination a*hh
  rw [sample,sample,he]
  exact hγ.int_mul l _

theorem cyclic_reindex (N : ℕ) [NeZero N] (γ : ℝ→X) (a t : ℝ)
    (hγ : Function.Periodic γ ((N:ℝ)*a)) (k : ℤ) :
    ∃ σ : Equiv.Perm (ZMod N), ∀ i,
      sample γ a (t+(k:ℝ)*a) i=sample γ a t (σ i) :=
  ⟨Equiv.addRight (k:ZMod N), fun i => sample_shift N γ a t hγ k i⟩

theorem sample_bottleneck (N : ℕ) [NeZero N] [PseudoMetricSpace X]
    (γ : ℝ→X) (a t u : ℝ) (hγ : Function.Periodic γ ((N:ℝ)*a))
    (hLip : ∀ x y : ℝ, dist (γ x) (γ y)≤|x-y|) (k : ℤ) :
    ∃ σ : Equiv.Perm (ZMod N), ∀ i,
      dist (sample γ a t i) (sample γ a u (σ i))≤|t-u-(k:ℝ)*a| := by
  refine ⟨Equiv.addRight (k:ZMod N),?_⟩
  intro i
  change dist (sample γ a t i) (sample γ a u (i+(k:ZMod N)))≤_
  rw [← sample_shift N γ a u hγ k i]
  unfold sample
  have h := hLip (t+(i.val:ℝ)*a) (u+(k:ℝ)*a+(i.val:ℝ)*a)
  convert h using 2
  ring

def angleSum (N : ℕ) (θ : ℝ→ℝ) (a t : ℝ) : ℝ :=
  ∑ j ∈ Finset.range N, θ (t+(j:ℝ)*a)

theorem telescoping_winding (N : ℕ) (θ : ℝ→ℝ) (a : ℝ) :
    angleSum N θ a a-angleSum N θ a 0 = θ ((N:ℝ)*a)-θ 0 := by
  unfold angleSum
  rw [← Finset.sum_sub_distrib]
  simpa only [Nat.cast_add,Nat.cast_one,Nat.cast_zero,zero_mul,zero_add,add_mul,one_mul,add_comm a]
    using Finset.sum_range_sub (fun j => θ ((j:ℝ)*a)) N

theorem product_phase_periodic (N : ℕ) [NeZero N] {G : Type*} [CommMonoid G]
    (γ : ℝ→G) (a t : ℝ) (hγ : Function.Periodic γ ((N:ℝ)*a)) (k : ℤ) :
    (∏ i : ZMod N, sample γ a (t+(k:ℝ)*a) i)=∏ i : ZMod N,sample γ a t i := by
  obtain ⟨σ,hσ⟩ := cyclic_reindex N γ a t hγ k
  simp_rw [hσ]
  exact Equiv.prod_comp σ _

theorem cone_coordinate (a z u : ℝ) (ha : 0≤a) (hz0 : 0≤z) (hz1 : z≤a/2)
    (hu0 : 0≤u) (hu1 : u≤1) :
    |(1-u)*z+u*(a/4)-z|≤a/4 := by
  have h : |a/4-z|≤a/4 := abs_le.mpr ⟨by linarith,by linarith⟩
  rw [show (1-u)*z+u*(a/4)-z=u*(a/4-z) by ring,abs_mul,abs_of_nonneg hu0]
  exact (mul_le_mul_of_nonneg_left h hu0).trans (by nlinarith)

theorem winding_increment (N : ℕ) (θ : ℝ→ℝ) (a L w : ℝ)
    (hL : (N:ℝ)*a=L) (hθ : θ L-θ 0=2*Real.pi*w) :
    angleSum N θ a a-angleSum N θ a 0=2*Real.pi*w := by
  rw [telescoping_winding,hL,hθ]

end CyclicSampling
#print axioms CyclicSampling.index_residue
#print axioms CyclicSampling.sample_shift
#print axioms CyclicSampling.cyclic_reindex
#print axioms CyclicSampling.sample_bottleneck
#print axioms CyclicSampling.telescoping_winding
#print axioms CyclicSampling.product_phase_periodic
#print axioms CyclicSampling.cone_coordinate
#print axioms CyclicSampling.winding_increment
