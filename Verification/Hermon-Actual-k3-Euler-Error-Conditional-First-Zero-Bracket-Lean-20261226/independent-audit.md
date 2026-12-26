# Independent exact Hermon Euler analytic error and conditional root bracket Lean audit

26 December 2026. Exact HermonEuler source frozen-artifact:Hermon-Actual-k3-Analytic-Euler-Error-Certificate-and-First-Zero-Bracket-Conditional-Endpoint-Intervals-Lean-PASS-20261226.lean, 13,962 bytes SHA256 ca07743ec9e34113ad5379ae31404adeb85304187494c2547242beaf0507e634. All four staged source digests independently recomputed:
- HermonODE.lean 27,903 B SHA aca330ffb41a3cb0226aacfebd208a9b551d265118395e37b544efda2200cee0
- HermonHierarchy.lean 25,907 B SHA 6072847ed8f4eb7eb3502a22927b6ecbe34d31c9dc5687ba7707f92c8cfae8e7
- HermonEuler.lean 13,962 B SHA ca07743ec9e34113ad5379ae31404adeb85304187494c2547242beaf0507e634
- Check.lean 5,292 B SHA 255499132fe88dd006165d5a469b0e317b773db4a79aac7f920c3ab09e8126de

Pinned actual Lean 4.30.0-rc1 release commit 714601baf118066cbf3f282361339c6d06665b2a; all nine dependency checkout hashes directly verified against wrapper including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. No source declarations using sorry, admit, or axiom in all three modules/checker.

## Semantic scope
ODE m u v defines actual initial data u(0)=0,v(0)=1, continuous real functions, and their prescribed derivatives on all x≥0 from actual Poisson P functions. m=0 corresponds k=3. Existing checked w3 u v x=u x+(1+x)v x and actual derivatives show y=(v,w3) with y(0)=(1,1), y'=A3(x)y, A3(x)(a,b)=(-e^{-x} b,(1-e^{-x}(x+x²/2))a). Euler module defines this same actual real matrix action, max norm ≤one for x≥0; B3 derivative has norm ≤one on [0,2] because |1-x²/2|≤1. No arbitrary hidden operator assumption. Gronwall yields norm y≤e² on [0,2], derivative of A3(x)y bounded 2e². Lipschitz follows. Exact fundamental theorem and integral norm produce local defect ≤e²(b−a)². Recurrence euler3(h,n+1)=euler3(h,n)+h A3(nh)euler3(h,n) is actual real Euler iteration from (1,1). Error induction with propagation factor (1+h) gives ≤h e²((1+h)^n−1) for h≥0 and nh≤2. h=10⁻⁵ and n≤200000 specialization yields <0.000474 via explicit e²<7.39 and e²(e²−1)<47.4.

FirstZero v r means 0<r, v(r)=0 and v(x)>0 for every x∈(0,r). Checked short-interval negativity lemma proves actual v(a)<0 if r<a≤r+2/3, not a global sign assertion. At root r, u(r)>0 from imported checked theorem and w(r)=u(r)>0. Since y(r)=(0,w(r)), norm divergence z=y−y(r) has derivative bound ||z'||≤||z||+w(r), Gronwall yields ||z(x)||≤w(r)(e^{x−r}−1)<w(r). Thus w(x)>0 throughout short interval, and v'=−e^{-x}w<0. This repairs potential logic gap in using a positive Euler value at left bracket to infer no earlier crossing: imported firstZero_gt_one plus 1.528−1<2/3 gives contradiction if r≤1.528. Right endpoint negativity and FirstZero's defining positivity gives r<1.532.

Actual bracket theorem c3_bracket_of_euler_endpoint_intervals assumes ODE 0 u v; two explicit endpoint premises 587206610528687/10^18≤(euler3(1/100000) 152800).1 and (euler3(1/100000)153200).1≤−649629427934579/10^18; and FirstZero v r. Both endpoint absolute values exceed .000474. It concludes 1.528<r and r<1.532. It does not prove those recurrence endpoint inequalities in Lean. Those are a distinct exact BigInt rational interval certificate, independently replayed in previous consolidated paper audit. It also does not prove analytic global IVP existence, stochastic giant transfer or layer exploration; those remain prose. Prior deterministic hierarchy only conditional on actual ODE solutions and was already audited.

## Actual independent source replay
Lean path [temporary build artifact] and pinned dependency olean paths; direct -j1 --root=[temporary build artifact] [temporary build artifact] EXIT0, eight actual reports, each exactly [propext, Classical.choice, Quot.sound]:
c3_bracket_of_euler_endpoint_intervals; c3_negative_after_firstZero_short; c3_euler_error_1e5; c3_euler_global; c3_euler_local; c3_solution_norm; c3_derivative_bound; c3_derivative_lipschitz.

## Fresh integrated independent importer
Actual root fresh object directory [temporary build artifact] All three compiled objects from exact hashes (source hashes recomputed in actual object directory). Independent command LEAN_PATH=$OBJ plus all pinned dependency olean paths, Lean -j1 --root=$OBJ $OBJ/Check.lean. Actual independent EXIT0 after slow import. Counted exactly 72 distinct axiom report lines, every one exactly [propext, Classical.choice, Quot.sound], no other axiom signatures. Last eight printed actual statements match exact source, including explicit endpoint assumptions, h=1/100000, n≤200000, numeric error 474e-6, short 2/3 interval and bracket 1.528<r∧r<1.532. Thus exact integrated three-module proof and standalone importer actual independent PASS. Scope conditional analytic endpoint bridge as described, not the full numerical certificate or stochastic giant theorem. No external edits.

Raw independent importer 72 axiom reports:

'Hermon.P_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_le_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_strict_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_lt_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_le_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.scale_localInt' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_monotone' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.kernel_no_sub_and_super' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.odeWeight_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.odeWeight_localInt' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.odeWeight_prefix' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.odeWeight_suffix' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.ode_kernel_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.ode_harmonic_at_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.integratingFactor_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.integratingFactor_derivative' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.integratingFactor_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.u_pos_before_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.odeWeight_pos_before_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_uniform_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.continuous_positive_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.ode_uniform_subcritical' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.extend_left_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.extend_right_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.extend_localInt' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.harmonic_extension_supercritical' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P0' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P2' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.w3_derivatives' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.w3_coefficient_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.w3_initial' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.integral_exp_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.k3_exists_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.k3_first_zero_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.firstZero_of_exists_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.firstZero_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.nozero_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_mono_layer' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.harmonic_of_firstZero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.all_layers_first_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.root_subcritical_before' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.firstZero_layer_monotone' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_sub_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_strict_layer_at_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_positive_from_positive_interior' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.strict_adjacent_supercritical' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.firstZero_strict_adjacent' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_one_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_one_at_one_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_one_at_one_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_one_at_one_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_squared_one_strict_at_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_add_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c_one_strict_subcritical' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.firstZero_gt_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.poisson_tail_monotone' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.P_uniform_tends_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.K_one_large_layer_supercritical' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.firstZeros_tend_to_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_solution_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_derivative_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_derivative_lipschitz' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_euler_local' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_euler_global' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_euler_error_1e5' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_negative_after_firstZero_short' depends on axioms: [propext, Classical.choice, Quot.sound]
'Hermon.c3_bracket_of_euler_endpoint_intervals' depends on axioms: [propext, Classical.choice, Quot.sound]
