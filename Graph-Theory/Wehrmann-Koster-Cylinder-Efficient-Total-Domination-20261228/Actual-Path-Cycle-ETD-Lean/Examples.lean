import CylinderInjectiveMinimum

open CylinderETD CylinderDomatic CylinderInjective

example : ∃ S : Finset (Site 4 5), ∀ p : Site 4 5,
    (((actualCylinder 4 5).neighborFinset p ∩ S).card : ℤ)=1 :=
  (actualCylinder_ETD_classification (m:=4) (n:=5) (by decide) (by decide) 1 (by decide)).mpr (by decide)

example : ¬ ∃ S : Finset (Site 4 6), ∀ p : Site 4 6,
    (((actualCylinder 4 6).neighborFinset p ∩ S).card : ℤ)=1 := by
  rw [actualCylinder_ETD_classification (m:=4) (n:=6) (by decide) (by decide) 1 (by decide)]
  decide

example : ¬ ∃ S : Finset (Site 4 8), ∀ p : Site 4 8,
    (((actualCylinder 4 8).neighborFinset p ∩ S).card : ℤ)=1 := by
  rw [actualCylinder_ETD_classification (m:=4) (n:=8) (by decide) (by decide) 1 (by decide)]
  decide

example : IsGreatest {k : ℕ | ∃ f : Site 4 5 → Fin k, TotalCoupon 4 5 k f} 3 :=
  total_domatic_exact (m:=4) (n:=5) (by decide) (by decide)

example : IsGreatest {k : ℕ | ∃ f : Site 4 6 → Fin k, TotalCoupon 4 6 k f} 3 :=
  total_domatic_exact (m:=4) (n:=6) (by decide) (by decide)

example : IsGreatest {k : ℕ | ∃ f : Site 4 8 → Fin k, TotalCoupon 4 8 k f} 2 :=
  total_domatic_exact (m:=4) (n:=8) (by decide) (by decide)

example : IsLeast {k : ℕ | ∃ c : Site 4 5→Fin k, Inj c} 4 :=
  injective_chromatic_exact (m:=4) (n:=5) (by decide) (by decide)

example : IsLeast {k : ℕ | ∃ c : Site 4 6→Fin k, Inj c} 5 :=
  injective_chromatic_exact (m:=4) (n:=6) (by decide) (by decide)

example : IsLeast {k : ℕ | ∃ c : Site 4 8→Fin k, Inj c} 4 :=
  injective_chromatic_exact (m:=4) (n:=8) (by decide) (by decide)
