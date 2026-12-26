Exact actual root seven-module <fresh build directory> source/check byte compared. EJMCompleteRadius.olean d900de73e19ce9e0b405b63e7301948931acdec5019097afe2c8ae6449411711; proof log176e3c106d5eb44f9061dcaa1a91e719c48e450340cd5b421ede808b82d2b1ca; Check log9d99c011217a7b139ec8319dcf93f9b0826e4998fb61e5c5c5077ec5c75b59f7. EJMCyclic object87b0ec401e1a3e56710e6939babbec90f40d989c731f0bc26ea6255cfe52d85b; EJMEven object5c1cf0919c7403ecc110248796716010b149f0fa9e9a5898455ffb946245d3e6. Standalone importer EXIT0 two standard reports. Full all n>=4 actual physical sharp common component; no continuity or hardware claim.
EJMCompleteRadius.even_sharp_optimum (h : ℕ) (hh : 2 ≤ h) :
  (∃ f,
      EJMRadius.Flat f ∧
        ∀ (j : Fin (2 * h)) (axis : EJMFinite.Axis),
          |(EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.physical j axis (EJMPhysical.U ⋯ f))).re| =
            EJMPolygon.coeff h) ∧
    ∀ (f : EJMPhysical.Amp (2 * h)) (a : ℝ),
      EJMRadius.Flat f →
        (∀ (j : Fin (2 * h)) (axis : EJMFinite.Axis),
            |(EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.physical j axis (EJMPhysical.U ⋯ f))).re| = a) →
          a ≤ EJMPolygon.coeff h
EJMCompleteRadius.all_n_sharp_optimum (n : ℕ) (hn : 4 ≤ n) :
  (∃ f,
      EJMRadius.Flat f ∧
        ∀ (j : Fin n) (axis : EJMFinite.Axis),
          |(EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.physical j axis (EJMPhysical.U ⋯ f))).re| =
            EJMPolygon.coeff (n / 2)) ∧
    ∀ (f : EJMPhysical.Amp n) (a : ℝ),
      EJMRadius.Flat f →
        (∀ (j : Fin n) (axis : EJMFinite.Axis),
            |(EJMPhysical.inner (EJMPhysical.U ⋯ f) (EJMPhysical.physical j axis (EJMPhysical.U ⋯ f))).re| = a) →
          a ≤ EJMPolygon.coeff (n / 2)
'EJMCompleteRadius.even_sharp_optimum' depends on axioms: [propext, Classical.choice, Quot.sound]
'EJMCompleteRadius.all_n_sharp_optimum' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0
