# Quantum transport · 20 December 2026

Continued from [milestone 84](https://github.com/blakestone-x/math/commit/aa8edc1cc61891f84021df98fbe7bf6faf192366). [Previous checkpoint](CHECKPOINT-2026-12-19.md) · [Project index](README.md)

## 85. No finite bound on stable readings for two probes

[The arbitrary-count construction](2026-12-20-multistability/README.md) strengthens the finite examples of 19 December. For each pair of distinct fixed lead states and any n, one passive reciprocal four-port gives n stable readings and at least n−1 saddles. The proof uses the two Fermi steps to select one of n energies at each stable state. The rational version uses n+4 simple determinant poles. Every total transmission can stay below any requested positive bound. With bias and temperature differences, one additional pole allows any number of the n selected states to generate power and the rest to consume it.

The reduced equations passed rational box checks for n equal to 2, 5, 10, 100 and 1,000. Existence for arbitrary n, continuation to finite contacts, and stability are analytic arguments. The proof uses very small rates and large energies. Seek bounds or explicit examples at controlled bandwidth, thermal noise and settling time.

## 86. Sparse location counts at the directional maximum

[One shared pole](2026-12-19-modulo/README.md) and six interval switches attain the sharp degree for every growing sublogarithmic pole count. At fixed k the order is L^(1−1/S) ε^(−1/(2S)), where L is log inverse power loss and S is twice the quotient on dividing k by twelve, plus one if the remainder is positive. For growing multiples of twelve below the square-root scale a single additional location can save an unbounded factor. Both factorizations reproduced all thirteen permutations. The leading constants for bounded counts are open.

## 87. Equal hot heat can conceal electrical power reversal

[Exact equality of heat](2026-12-20-equal/README.md) is imposed alongside both individual probe balances at two different states. In the seven-pole example the common heat is about 7.42102 × 10⁻⁸, the powers about −4.63914 × 10⁻¹² and +4.83256 × 10⁻¹². Both probe temperatures and potentials lie strictly within the lead ranges. The heat difference has nonzero derivative on varying the common hot chemical potential. A six-pole example permits probe potentials outside the lead range.

Under external power two broad poles suffice for bistability and are minimal if lead-to-probe transmission vanishes at infinity. Two shared resonances with 2N probes can give at least 3ᴺ regular equilibria including 2ᴺ stable ones. The minimum stable current spacing is achievable within a factor of order √N of the family upper bound. Ten simulated pairs gave 1,024 stable currents with minimum spacing near 1.38 × 10⁻¹⁰. The numerical script tests spectra and residuals. The all-count result uses uniform analytic continuation. Independent quadratures reproduced the few-probe examples. Investigate controllability under finite pulses and noise.

## 88. A forced transition shape for passive switches

[The weighted-step calculation](2026-12-20-weighted-step/README.md) gives a uniform leading equivalent for a single switch on a compact observation interval. For linear weight the inverse error exponent changes from 1/4 with one resonance location to 1/8 with two and 1/12 with three. The sharp fixed-count constants involve a bandlimited extremum evaluated by positive Bessel quadrature. Every attaining sequence has the same limiting profile after rescaling. A separate growing-count result allocates poles among several weighted jumps.

The scripts check polynomial identities, allocation examples, the complex products on displaced pole scales and the quadrature formula at eight exponents. The proof remains analytic. Closing the residual gap for peak delay at the sharp degree is open.

## 89. One voltage control for two persistent readings

[The two-resonance test](2026-12-20-pulse/README.md) gives certified local folds near biases 12.9508413877 and 13.8793472667, verified again by direct numerical integration of the occupations on real energies. Two certified neighborhoods of attraction at 13 correspond to hot currents near −0.05742142 and −0.25492683. Both states draw power. In BDF and Radau simulations the larger pulses change the current on return to 13 and two shorter controls preserve it. All four replay transcripts matched. The local proofs leave the full pulse paths and global bifurcation diagram open.

## 90. Existence ends at three poles

[The coupled network proof](2026-12-20-existence/README.md) traps all trajectories inside a common compact region after finite time for determinant degree at most two. The degree of the balance equations is +1. If the equilibria are regular their number is odd. Three poles suffice for no positive-temperature solution, even with one probe, one mode at each terminal, reciprocal routing and arbitrary distinct fixed lead states.

In the example with lead states (0,2) and (16,1), the critical width lies between 3.4852557526962618778128015592 and that number plus 10⁻²⁸. Digamma intervals and an independent 256-panel integer Taylor integration give the same endpoint signs. At the threshold temperature grows as the cube root of time. Below it, temperature grows as the square root. Just above, relaxation time diverges as the inverse cube of the detuning. The four replay transcripts matched, including transient tests from three initial states. Inspect high-energy leakage and the constant-density assumption before applying the result.

## 91. Repeated switching through a full cycle

[The trajectory certificate](2026-12-20-switching/README.md) applies to the device of milestone 89 with a longer reset pulse of 10,000. Starting with lead-matched temperatures and zero probe potentials, the controller reaches the low read state. Every set or reset begins from the whole preceding read region and reaches the other, even with arbitrary extra hold time. At 13 the current magnitudes are in (0.05741, 0.05743) and (0.25491, 0.25494). Both draw power. The standard and widened UBSan builds passed all 32,132 pieces. The physical time unit, noise, losses and pulse tolerances remain open.

## 92. Autonomous oscillation with two probes

[The path device](2026-12-20-oscillation/README.md) with temperatures 2 and 2 and chemical potentials −6.01 and 6.01 has a stable periodic current with magnitude ratio between 1.28065 and 1.28070. Both the six-band and four-pole constructions prove a supercritical Hopf bifurcation. One probe has a strict potential excluding all nonconstant periodic solutions. In the four-pole construction the two lead currents jointly identify phase on small cycles. The basic examples require electrical work.

All six Python transcripts matched. Independent integer C++ checks with UBSan enclosed a cycle at the specified voltage through 4,096 Hermite panels. The finer pass used 65,536 slices and enclosed the period in [52376.9,52394.2] model time units. This proves attraction locally and leaves the global basin open. Test whether a thermal gradient alone can sustain the effect and quantify sensitivity to physical losses.

## 93. A singular limit for the small extra contact

[The leakage law](2026-12-20-leakage/README.md) determines the steady temperature, the slow linear rate and the scaled evolution on the entire time half-line. At fixed positive population inversion with resonant leakage the temperature is exponentially large in the inverse peak. Constant leakage instead gives inverse square root growth. The resonant law has an additive refinement with vanishing absolute error.

The numerical checks use direct energy integration, 60-digit pole sums and arrival times in a symmetric setup. At width 1/4 the temperature ranges from 5.20 to 467,125 for two added channels separately with peak 0.01. These extremes depend strongly on the unbounded spectrum. Test truncation and finite probe bands before attempting a hardware interpretation.

## 94. Sustained cycles from a temperature difference

[Two mechanisms](2026-12-20-thermal-cycle/README.md) with fixed leads. Four simple poles permit exact isolation. Two probes are minimal. A separate construction keeps both probe potentials near the midpoint for any distinct leads. Connected fixed devices settle near equilibrium. Replayed 90-digit return-map samples at five scales and four reduced Hopf diagnostics. The proofs allow extremely remote energies and small signals.

## 95. Universal dynamics and observation

[Four layers of floating probes](2026-12-20-dynamics/README.md) approximate arbitrary fields and one lead readout in first derivatives for any distinct leads. The explicit hyperbolic example has log k entropy per return. Five generic exact samples distinguish all states. Replayed 4,097 target inequalities, 42 sets of periodic separation tests, a separate 15-interval periodic ring by two quadratures and two return-map estimates. The analytic chaos proof allows very small signals. No bench demonstration.

## 96. Positive-output cycles and a matched comparison

[Four finite heat engines](2026-12-20-engine-cycle/README.md) with local Hopf onset. A seventh band lets a cycle beat every nearby stable equilibrium at matched voltage and mean heat using a different static offset. A critical width gives square-root separation. Replayed both onset checks, three comparison certificates and a 75-digit finite-difference diagnostic. No guaranteed usable gate interval.

## 97. Large pulses and the count test

[Same six swaps, larger constant voltage](2026-12-20-contrast/README.md) with a ratio between 1,110 and 1,113. Replayed the 32,768-panel trap, 100 harmonics, two noise certificates under UBSan, two floating-point checks and the adaptive count inequalities. One-bin readout is too noisy for the original error budget under the independent fixed-waveform model. Contrast above 430 is testable by combining one and 400 bins under the stated assumptions.

## 98. Sharp number of samples of a chaotic current

[Three equally spaced current readings](2026-12-20-three-samples/README.md) on a designed chaotic attractor. Exact return count, entropy and stable decoder. A single device covers any finite list of nuisance budgets at different sample spacings. Replayed 9,376 rotating-disk trials, 729 exact extraction submatrices, 195 two-frequency subsets, primitive counts through 100 and eight simultaneous gain and drift cases. The joint replay uses extreme scales and assumes no achievable hardware precision.

## 99. A finite cycle against every steady setting

[Equal heat at fixed voltage](2026-12-20-gate/README.md) gives a 20.9013–20.9016% advantage for an attracting cycle against every attracting equilibrium of case A. The cycle delivers about 1.966e−7 at heat 1.238e−6. An unstable equilibrium wins at exact heat. Another stable equilibrium wins under a cap. The critical bandwidth also produces a discontinuous change of the global stable power curve for small negative mistuning. Replayed the 1,024-phase certificate, regenerated a separate guide, verified the two operating roots via global exclusion with UBSan, checked the critical width and Gauss nodes, reproduced both shooting diagnostics and enclosed the cap counterexample. Next test a price on heat against even unstable steady mixtures.

## 100. A passive engine outside the steady convex hull

[Steady mixtures](2026-12-20-steady-mixtures/README.md) at constant voltage can include both stable and unstable solutions, arbitrary gate offsets and idling. An attracting cycle beats them even at an upper heat budget, by over 0.706 parts per million of cycle power for the thin band. Two sanitized sweeps passed with 352 and 348 central score tests. Both rational quadrature checks, six exact normalized products and determinant checks at four orders passed. Weighted spectral convergence transfers both inequalities to finite rational scatterers, with no effective pole budget. Next allow every lead potential independently.

## 101. Independent choice of both lead potentials

[All steady mixtures under a heat cap](2026-12-20-free-voltage/README.md) permits both polarities and no restriction on component heats. The cycle delivers 0.005605263817478 at 0.013793273885410 heat. A direct comparison using 3,960 exterior and 5,875 interior interval tests passed with UBSan. A pair of unstable witnesses evaluated separately with 32 nodes on each band nearly matches the cycle. Gap strictly between 5.70 and 5.735 times 10⁻¹³, at equality or under the cap. The escape estimate and limiting occupation tests extend strict separation to sufficiently accurate finite passive circuits. Next remove heat entirely from the competitor constraints.

## 102. A passive cycle exceeds the full steady power range

[Power with unrestricted heat and voltage](2026-12-20-cycle-power/README.md) uses the opposite polarity to reduce the power consumed by a probe path. The total cycle output exceeds every steady setting and steady mixture of this circuit. One steady branch crosses the cycle heat. This brackets the gain at 1.468–1.471 parts per billion even at exact heat. The 2,048-phase validator and quadrature check passed. UBSan runs covered 1,722 exterior tests and 2,278 central tests plus independent branch enclosure. Next increase the margin and test finite response times.

## 103. Six channels suffice and eight tolerate more heat leakage

[Paper, replay and one-page brief](2026-12-20-steady-emulation/README.md). For two floating probes with full lead swaps, power at least 0.02 and 95% of Carnot require at least six internal channels even at freely chosen bias and with arbitrary filters. Six smooth four-site chains suffice. Integer enclosures cover independent center and scale intervals, local stability and sufficient bypass heat allowances for six and eight channels. Replayed both boxes, the ideal band, the all-bias proof and a separate perturbation study. At the largest errors 51 of 512 sampled corners failed. No hardware validation.

## 104. A stable redesign can beat recurrent motion

[Steady emulation](2026-12-20-steady-emulation/stable.md) puts the mean current pair of a reciprocal compact invariant law with positive mass off equilibrium in the interior of a stable steady region. The proof uses exact contact correction, a two-temperature completion and arbitrarily many one-mode probes. The [resource argument](2026-12-20-steady-emulation/resources.md) tests inventory gradients to extend stationary loss exponents to invariant averages. A [directional extension](2026-12-20-steady-emulation/directional.md), [finite-heat cut](2026-12-20-steady-emulation/cut/README.md) and [finite-record test](2026-12-20-steady-emulation/finite_record.md) give further constraints. Replayed the new numerical and slope checks, including both prior price tables. The synthetic trace fails a heat-cap test despite plausible mean power. Inherited support certificates were not independently reverified. Next optimize under the same finite mode budget and include heat loss and delay.

## 105. A sharp minimum, including unbounded temperature

[Two probes suffice](2026-12-20-narrow-engine/README.md) and one cannot beat steady power at all lead potentials. The proof handles every bounded spectrum including directional scattering. The best steady power misses by 114.111–114.114 parts per million of cycle output, with no constraint on heat or stability. At matched heat the shortfall is 114.111–114.367. The 4,096-phase certificate, node tests, 1,758 exterior and 1,617 central tests and matched witness replayed. The period exceeds four billion model units. Seek a larger relative gap and an upper bound on what changing just the direct paths can achieve.

## 106. Nearly optimal direct filters for a given cycle

[Eight intervals](2026-12-20-stronger/README.md) reduce the power lost to the probe path during a cycle. The steady shortfall lies between 0.214850% and 0.214864% of cycle power, or up to 0.216311% at exactly the cycle heat. One comparator limits the gap under unrestricted heat to below 0.2181% for every direct spectrum. The 4,096-phase proof, quartic, interval root, nodes, 24,474 exterior and 1,850 central tests and heat witness all replayed. The two direct contacts alone tolerate independent center errors up to five millionths and relative width errors up to one part per million while retaining over 0.128%. Next redesign the six contacts to the moving reservoirs.

## 107. Large pulses, a loss test and an entropy warning

[Pulse circuit](2026-12-20-pulse-circuit/README.md) separates a 1,100-fold rectangular-filter drift guarantee from two 1,109-fold finite-order results. Two necessary RF readings are 8,256 Hz apart. A common damping shift forces reference Q above 5.19 million. Interval and UBSan runs, independent integration, four tone tests, synthetic Touchstone readback, both syntheses and the packet bounds passed. Causal packets preserve large pulses at extreme storage scales. They also admit misleading entropy estimates with nominal thermal labels. Next seek exact static Fermi inputs and characterize when passive dynamics are compatible with thermodynamic sign constraints.

## 108. More than one percent against all steady voltages

[Two floating reservoirs](2026-12-20-one-percent/README.md), one channel at every terminal. At temperatures 2 and 1 the cycle delivers about 1.821884 billionths at heat 43.456448 billionths. The unrestricted steady shortfall is 1.052043–1.052106% of cycle power. The matched-heat upper endpoint is 1.052647%. Replayed the 4,096-phase validation, nodes, quartic, interval root and two sanitized checkers including 20,532 exterior tests, 2,353 central tests and a heat crossing. Any additional direct spectrum alone at this orbit gives less than 1.1225% unrestricted advantage. Next recover absolute power and test whether finite probe equilibration could overturn these comparisons.

## 109. Every efficiency, arbitrary motion and a uniform loss

[An entropy primitive and a folded temperature price](2026-12-20-moving-cut/README.md) bound sustained power by the full optimized one-mode direct curve times the maximum weighted cut. The strict correction is at least a positive ratio-dependent constant times the relative Carnot deficit times the excess cut capacity times direct power. This includes varying counts and escaping states with sublinear storage. The multiplier is sharp in the limit for three or more probes. The tests included 1,256 reversed, 760 tied and 3,496 ordered price pairs. Next determine the sharp leading factor for two moving probes without assuming compactness, and quantify the uniform correction.

## 110. Moving reservoirs with a fixed spectrum

[Two probes](2026-12-20-invariant/README.md) give three times the leading direct one-mode power under common bounds, including directional routing. The result covers arbitrary fixed mode counts and controlled spectral tails. With reciprocal unit routing a sequence cannot reach four even with escaping states and spectra. The corresponding shrinking-spectrum coefficient is three. Exact elimination checks passed in 27,716 cases. Resolve arbitrary escaping tails next.

## 111. Attainment by ideal periodic switching

[Prescribed contacts](2026-12-20-programmed/README.md) give attracting responses with the full cut coefficient at any fixed budget. The loss from the cut is at least of square-root order with two or more probes, sharp for three unit probes with variable densities and all lists of four or more probes. The strict uniform bound at all efficiencies now has an explicit coefficient. Checked 7,680 mode lists, 25,520 group balances and four exact damping integrals. No switching cost or frequency conversion in this model.

## 112. Voltage at the global power maximum

[Fixed direct filters](2026-12-20-optimal-bias/README.md) have a sharp temperature threshold in (0.8600055100, 0.8600055102). Optimize both potentials, allowing both polarities. Through this ratio a single interval gives the frontier above step voltage. At 2 and 1, voltage 1.20 allows power in (0.0958890202, 0.0958890203). Above threshold local and global voltage excesses have exponents 2 and 7.143… at onset. Verified exact series, 993 outer tests, 16 derivative boxes and eight design enclosures.

## 113. Positive quadrature and prescribed operating points

[The zero count](2026-12-20-interpolation/README.md) pairs shifted powers of any positive order with logarithmic multiples. For power companions with exponents up to one in magnitude, the exact universal range follows from a boundary contribution at infinity and a four-function counterexample. Two probes admit independent local control of 6m state and output coordinates at m selected equilibria. Verified 4,706 interlacings, 3,600 with repeated columns, 200 dyadic matrices, 18 offset samples and the six-node interval certificate. Common width scale 10⁻⁷⁰ in that example.

## 114. A sign constraint and a feedback obstruction

[The coherent source model](2026-12-20-response/README.md) has exactly n growing roots at common equilibrium with n grounded floating reservoirs and arbitrary passive analytic loading. Reciprocal amplitude scattering with symmetric real passive loading makes every growing root real. All nonzero thermal directions detect at least one pole. The proof uses instantaneous local fluxes in an unbounded continuum. At one fixed resonance, exact entropy coefficient enclosures separate −0.06655118724 and +0.10094593921 for two preparations. All 38 directed ring tests passed. Test finite spectral and temporal resolution before extrapolating to instruments.

## 115. Small groups, stable operation and equal heat

[One shared vertex in each triangle](2026-12-20-components/README.md) is sufficient for inverse-square loss against the reciprocal ceiling at temperatures 2 and 1. Limiting each probe to one lead per triangle gives inverse-square-root loss, even with autonomous motion. Verified the two interval allocation inclusions. Globally attracting pairs can approach the ceiling. A different construction with one prescribed repeated pole location has exponentially many stable powers in arithmetic progression at exactly the reference heat. No order or precision guarantee. The invariant resource argument also appears in the concurrent contribution at checkpoint 104.

## 116. One pulse exposes a nonlinear failure

[One floating reservoir](2026-12-20-anticipation/README.md) with constant scattering has exactly one confined whole-line solution, which for a voltage pulse from equilibrium is already above the lead temperature before the pulse starts. With an unperturbed past the response cools toward zero instead. Exact rational checks give pre-pulse temperature above 1.00429 versus one and post-pulse temperature below 0.491 versus above one at scaled time five in the specified test. This is an inconsistency of the continuum feedback assumptions with a causal confined response.

## 117. How small the storage density must be

[Sharp first losses](2026-12-20-density/README.md) complete the scheduled-contact orders at all mode counts. With one probe the normalized loss has order δ if the larger lead has as many channels as the other lead and probe combined or more. Otherwise it has order δ^(6/13), as for two probes. Three can reach square-root order precisely with alternating maximal cuts and allowed density ratio at least of order δ^(−3/2). Spare channels change the intermediate rates. All 28,392 sorted three-probe budgets up to 12 passed the two tests. Costs of control and leading loss constants remain open.

## 118. A sharp heat budget with and without local heat contacts

[Two-page brief and replay](2026-12-20-heat-leak/README.md). Allowing local heat contacts and counting their heat changes the electronic threshold from six to four channels. For eight channels at 2 K and 1 K the direct leakage ceiling rises from about 81.2 to 207.2 aW. A four-site design covers 172.6 aW with independent errors on 72 parameters. Replayed the two optimization certificates, four filter boxes, thermal stress tests and an SI input audit with 176 numerically feasible controls. Strong thermal isolation and instantaneous feedback are material limitations. Measure the conductance of each thermal path independently.

## 119. Calibration on withheld sweeps and thermal summaries

[Electrical study](2026-12-20-heat-leak/conductance/README.md) on a separate molecular junction with 198 development gates and 110 withheld gates. Adding phase reduced absolute prediction error from .270818 to .164510 pA. Replayed the primary and finite-excitation checks on the digest-pinned noncommercial 4TU file. A 10% gain change alerted only two of five blocks. [Thermal summaries](2026-12-20-heat-leak/measured/README.md) reproduce two endpoint estimates and isolate an offset-invariant discrepancy under a common slope model. Simultaneous heat and current waveforms from an eligible device remain necessary for an end-to-end test.

## 120. Two resonances can sustain a periodic current

[The sharp three-site proof and two-pole realization](2026-12-20-two-resonances/README.md) separate point contacts from resonances. With any finite number of probes, two isolated energies forbid periodic motion. A passive symmetric rational four-port with two simple poles and a constant background can produce it for every distinct lead pair. With both thermal and chemical driving the design can select either power sign. Both reduced Hopf checks and three 70-digit spectral tests reproduced. No finite bandwidth or signal guarantee. The one-pole case with arbitrary background remains open here.

## 121. A sudden switch from one optimal interval to infinitely many

[Both lead potentials optimize power on the same fixed elastic filter](2026-12-20-voltage-array/README.md). At every cold-to-hot temperature ratio above the 0.860005510… threshold, a unique interval transition separates a single band from strict improvement by two. Just past the transition infinitely many bands are optimal. At ratio 0.9 the transition voltage is 1.156281387… and the first gain has exponent ten. Verified 15,271 boxes and nine transition designs. For ratios sufficiently close to the threshold from above the entire frontier follows for every band budget, with logarithmic count and span and sharp edge tolerance of order ε^(3/2) for voltage error ε. The temperature neighborhood is existential. Check the infinite supporting inequality independently.

## 122. Confinement and pulse response for coupled reservoirs

[Grounded constant unitary networks](2026-12-20-thermal-network/README.md) admit confined responses exactly for active voltages with uniformly bounded local mean square. Selection near steady operation is unique. A pulse from equilibrium forces every affected probe to cool toward zero instead. Before a pulse the confined solution can have opposite signs at two probes and infinitely many switches on odd directed rings. Replayed the rational signs with both temperature margins above 4.8 × 10⁻⁹ at scaled time −3. This tests an unbounded continuum feedback rule, with no implication of physical anticipation.

## 123. Detailed balance, diagonal scaling and oscillatory signs

[An irreducible grounded probe matrix](2026-12-20-detailed-balance/README.md) has internal detailed balance exactly when its inverse grounded Laplacian has real spectrum at every positive diagonal storage scaling. With imbalance one can expose oscillating signs in a positive weighted average before the pulse under the whole-line condition. A slower real mode can mask them on one probe. Checked 4,576 irreducible matrices with 8,090 asymmetric triples, all negative discriminants. This is a model diagnosis.

## 124. Three longer waits characterize irreversibility

[Finite irreducible continuous-time Markov chains](2026-12-20-three-clocks/README.md) violate detailed balance exactly when three holding-time increases can force all transition probabilities to cross stationarity infinitely often. The same choices work for all pairs of binary observables. Integer multipliers suffice. Two can fail for every size from four on, even in a four-state example with initially real simple spectrum. Replayed two determinant tests, 216 integer settings, the irreducible cubic and 9,198 jump triples. The example with multipliers 7, 7, 3 and 1 loses over 400 orders of magnitude per period. Existence gives no uniform detectability.

## 125. Six significant digits for the universal voltage excess

[Across all temperature ratios](2026-12-20-voltage-limit/README.md), the largest normalized voltage gain at global maximum power lies between 3.67090844756 and 3.670914 times 10⁻⁸. Three narrow intervals suffice to give the same rounded answer. Replayed the two lower certificates and both upper checks including the sharp 2,476 single-variable, 507 curvature and 3,486 other rectangle tests. The exact maximizing ratio is unknown here.

## 126. Peak efficiency for arbitrary spectra

[At a fixed engine’s power maximum](2026-12-20-peak-efficiency/README.md) the ideal line bounds Fermi efficiency and the Curzon–Ahlborn value is the sharp Bose supremum with both potentials below the support. We prove the full Bose frontier at every peak power, unattained in the open range. For Fermi transport one interval wins near either endpoint and throughout a neighborhood of equal temperatures. Independent checks of the signs and compactness arguments, 56 rounded values reproduced by integer intervals. Intermediate Fermi powers at large temperature differences remain open here.

## 127. Sharp budgets for seeing a hidden oscillation

[The leading oscillation](2026-12-20-clock-budgets/README.md) can have a frequency to decay ratio as small as order χ^(3/2) even with full control of holding times. Three changes suffice to reach this order. Positive rates of bounded ratio give linear order with bounded real multipliers and sharp inverse order for integer budgets. A graph bound gives the exact number for several signed observations. Reproduced the construction on four chains, 256 inverse comparisons, 45,010 discriminants and every graph through six vertices. A worst-case algorithm gives over three million bits per changed multiplier even in a four-state example.
