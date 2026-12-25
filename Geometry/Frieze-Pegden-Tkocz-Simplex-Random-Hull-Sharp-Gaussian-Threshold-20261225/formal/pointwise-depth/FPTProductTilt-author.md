# Actual finite product exponential change-of-rate likelihood — Lean checked

Exact source /agent_notes/Frieze-Pegden-Tkocz-Actual-Finite-Product-Exponential-Change-Rate-Likelihood-Partial-Lean-20261225.lean, 5929 UTF8 bytes SHA256 073b9c79871d1306ab8a991cb3911e4239510145bcb4585a0f49462cde259ee4. Basename FPTProductTilt.lean; imports exact previously checked FPTExpMoments.lean and FPTIndependentMoments.lean (recompiled from exact source to local objects).
Actual Lean4.19.0 commit6caaee842e94 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b separate scratch dependency cache project.
Final command `lake env lean -o .lake/build/lib/lean/FPTProductTilt.olean FPTProductTilt.lean` with pinned Lean PATH. Exit0, no warnings/errors; four #print axioms standard-only [propext, Classical.choice, Quot.sound]: finite_pi_coordinate_law, finite_pi_coordinates_independent, expMeasure_change_rate, expProduct_change_rates. Grep no sorry/admit/axiom.

Actual statements:
- Under finite product of arbitrary probability measures ν_i on ℝ, coordinate projection law exactly ν_i; proved on measurable preimages and rectangle products. 
- Actual coordinate random variables jointly independent via Mathlib iIndepFun_iff_map_fun_eq_pi_map, previous exact coordinate laws and identity map.
- For actual Mathlib exponential measures, expMeasure(s)=expMeasure(r).withDensity[(s/r) exp((r−s)x)] in ENNReal representation (positive rates). Exact withDensity product and support identities.
- For ANY finite index family, all positive source r_i and target s_i, actual product change-of-rates:
(Measure.pi (i↦expMeasure r_i)).withDensity (x↦∏_i ENNReal.ofReal((s_i/r_i)exp((r_i−s_i)x_i))) = Measure.pi (i↦expMeasure s_i).
Proof uses Measure.pi_eq on all measurable rectangles, exact coordinate independence and lintegral_prod_eq_prod_lintegral_of_indepFun, not assumed product density formulas.

This closes the actual finite product likelihood bridge for the simplex halfspace tilt. Together with exact v3 tilt and moment/density modules, remaining scaled density-Laplace application and complete through-point exponential halfspace/transport still separate. No full sharp threshold label.

Replay from same pinned project, compile exact dependencies to separate .olean objects, then actual source. Independent replay required for public machine-checked label on this exact new source.