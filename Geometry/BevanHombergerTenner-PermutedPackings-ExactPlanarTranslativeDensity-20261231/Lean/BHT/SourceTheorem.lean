import BHT.Upper

namespace BHT
noncomputable section

theorem disks_disjoint_iff (p q : Plane) (t : ℝ) :
    Disjoint (Metric.ball p t) (Metric.ball q t) ↔ 2*t ≤ dist p q := by
  constructor
  · intro h
    by_contra! hd
    let z := (1/2:ℝ) • (p+q)
    have he1 : z-p=(1/2:ℝ) • (q-p) := by dsimp [z]; module
    have he2 : z-q=(1/2:ℝ) • (p-q) := by dsimp [z]; module
    have hl : z ∈ Metric.ball p t := by
      rw [Metric.mem_ball,dist_eq_norm,he1,norm_smul,norm_sub_rev q p,← dist_eq_norm]
      norm_num; linarith
    have hr : z ∈ Metric.ball q t := by
      rw [Metric.mem_ball,dist_eq_norm,he2,norm_smul,← dist_eq_norm]
      norm_num; linarith
    exact Set.disjoint_left.mp h hl hr
  · intro h
    apply Metric.ball_disjoint_ball
    linarith

def PermutedDiskPacking (t : ℝ) (n : ℕ) : Prop :=
    2≤n ∧ ∃ σ : Equiv.Perm (Fin n),
      Pairwise (fun i j : Fin n => Disjoint (Metric.ball (plot σ i) t)
        (Metric.ball (plot σ j) t))

theorem hasPacking_iff_disks (t : ℝ) (n : ℕ) :
    HasPacking t n ↔ PermutedDiskPacking t n := by
  constructor
  · rintro ⟨hn,σ,hσ⟩
    exact ⟨hn,σ,fun _ _ hij => (disks_disjoint_iff _ _ _).mpr (hσ _ _ hij)⟩
  · rintro ⟨hn,σ,hσ⟩
    exact ⟨hn,σ,fun _ _ hij => (disks_disjoint_iff _ _ _).mp (hσ hij)⟩

theorem minimumSize_minimal (t : ℝ) (ht : 1≤t) (n : ℕ)
    (hn : PermutedDiskPacking t n) : minimumSize t ht ≤ n := by
  classical
  exact Nat.find_min' _ ((hasPacking_iff_disks t n).mpr hn)

/-- Actual source-facing constructive upper bound for nontrivial permuted
disk packings in [1,n]^2. No lower packing-density theorem is used. -/
theorem minimum_permuted_disk_upper (t : ℝ) (ht : 1≤t) :
    PermutedDiskPacking t (minimumSize t ht) ∧
    (∀ n : ℕ, PermutedDiskPacking t n → minimumSize t ht ≤ n) ∧
    (minimumSize t ht:ℝ) ≤ 2*Real.sqrt 3*t^2+16*t+17 := by
  exact ⟨(hasPacking_iff_disks t _).mp (minimumSize_spec t ht),
    fun n hn => minimumSize_minimal t ht n hn,minimumSize_upper t ht⟩

end
end BHT

#print axioms BHT.disks_disjoint_iff
#print axioms BHT.hasPacking_iff_disks
#print axioms BHT.minimumSize_minimal
#print axioms BHT.minimum_permuted_disk_upper
