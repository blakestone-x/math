# Quantum transport · 19 December 2026

Started on main at `2d333c2d3e142f33822b6eeb5ba70eea720ab585`. [Project index](README.md)

## 1. Counterexample at fixed resources

The one-window switch conjecture fails at one mode per probe. [Two analytic constructions and checks](2026-12-19-six-bands/README.md) give a lower bound of three direct coefficients. The switch has exactly two. The fixed-state proof separates the limits and includes a rational witness. The other proof allows the states to vary with the gap and checks five finite examples.

The independently derived width equations agree on the limiting result. An additional review checked the signs, nonzero determinants, asymptotic orders, crossing locations, mode counts and rational inequalities. Removing the compensating exchange fails probe energy conservation. Keeping broad return contacts pins the two probes to opposite leads and misses the counterexample.

The next question is whether any routing beats three at one mode and what changes for larger fixed mode counts. The difficult regime is when one probe approaches each lead and several crossings nearly coincide. No device experiment or commercial validation is implied.

## 2. Three or more probes

[The cut bound and matching constructions](2026-12-19-many-probes/README.md) solve the corresponding problem for three or more probes in the proposed proof. Each mode layer contributes the product of the two most equal group sizes. The critical check is compatibility of the final internal moment, especially on the side with a single probe. The arithmetic sweep tests both group orientations. Fixed bandwidth and two probes remain separate questions.

## 3. The original two-probe question

[The proposed upper bound](2026-12-19-two-probes/README.md) matches the larger of the two constructions for every fixed positive integer N. At N = 1 this changes the earlier conjecture from two to three. At N = 2 both mechanisms have the same coefficient. At N > 2 the switch is optimal to leading order. The one-mode case has an analytic proof.

An independent derivation checked the dual constants, contact identities, limiting orders and signs in the compact verifier. The exact subdivision passed 36,801 leaves over 16 sign choices. The outer regressions passed 650 moment cases, 4,753 slope cases and two constant inequalities. No formal proof or specialist review has been obtained. Next, bound the price of approximating the bands with a finite number of resonances.

## 4. Replacing ideal windows

[The rational-filter results](2026-12-19-rational-filters/README.md) give an explicit passive reciprocal cascade. The split stage improves the bound from 2.49912 to 2.60237 direct coefficients at the same pole count. The simpler two-pole switch ties two parallel direct copies on a total-mode comparison in the small-gap limit. The 54-case stress exercise leaves a very small efficiency margin. The proposed first test measures linewidth mismatch and out-of-band transmission. A microwave measurement alone cannot establish useful electrical output.

## 5. Calibration ambiguity

[Two passive profiles](2026-12-19-calibration/README.md) have the same entire scan with different electron temperatures and opposite answers to the gain question. A center reading after controlled reheating distinguishes this pair. The synthetic offset study shows the cost of an omitted dark reference. Independent electron thermometry and stability under reheating are the next physical checks.

## 6. From currents to finite routing

[The proposed projection proof](2026-12-19-current-projection/README.md) verifies the path shortcut in the handoff and extends it to a finite number of switching energies. A reciprocal probability matrix with a triangle of partial transmissions can evade the matching polytope. Its currents still admit the simpler representation. A second proof uses an additive auxiliary payoff and counts just 33 connected comparisons. The finite primal and dual calculations are checks on the same meshes. The smallest sufficient switch count is open.

## 7. Removing the numerical dependency for every N

[Four nearby crossings](2026-12-19-two-probes/analytic.md) now have a direct analytic upper bound for every fixed positive integer N. A separate audit checked the case split, endpoint inequalities, capacity competition and the passage back to physical currents. The auxiliary grid and random test covers 525,625 inputs. The older 36,801-leaf proof remains an independent route through the bounded crossing problem. The outer argument is common to both and remains the most important target for external review.

## 8. Finite power at equal heat

[Matched operating points](2026-12-19-matched-heat/README.md) raise the December 17 design’s equal-heat gain from 12.157% to 17.014%. Changing the bias and passbands instead gives a 29.800% heat saving at equal power. The original eight comparisons were reconstructed from antiderivatives. The new designs have rational enclosures and a separate 50-digit quadrature check. In the loss-tolerant row, exact retuning after calibration is a serious practical limitation. The next test is whether fixed passbands can retain useful gain under simultaneous uncertainty.

## 9. Fixed filters and return to equilibrium

[The fixed-design guarantee](2026-12-19-fixed-heat/README.md) includes simultaneous spectral attenuation, heat leakage, limited residual errors, loading and control draw. The lower net gain exceeds 12% at a heat cap, with exact balance and no retuning. A separate symmetric Jacobian bound gives conditional local exponential stability. Numerical tests include 256 equilibrium trials. The 288-pole upper bound and narrow admissible spectral errors motivate a lower-order realization. Test the six spectra before assigning prototype value.

## 10. The full single-probe frontier

[The equal-lead theorem](2026-12-19-one-probe/README.md) eliminates a single floating reservoir for every external current pair, with at most two direct swap intervals. With unequal leads the strict gain is relative to the smaller direct bottleneck. A separate construction adds a short band to any optimal direct engine and uses the reflecting side for balancing. This proves strict improvement whenever the independent-probe capacity increases. One-mode leads with two independent probes give a leading factor of two, compared with three when all links are available. Directional scattering with several independent probes remains separate.

## 11. Full reciprocal classification and optimal channel allocation

[The general mode law](2026-12-19-mode-law/README.md) supplies the remaining two-probe case with arbitrary positive counts on both leads and both probes. The larger of a separated-band coefficient and an opposite-group matching gives the answer. The key checks concern the weighted entropy estimate and the changing affine prices near a crossing. The allocation theorem counts total modes including external leads and makes no equal-cost claim. A useful next target is a sharp finite-deficit comparison or an explicit uniform rate of convergence.

## 12. Directional power with a reservoir budget

[Finite and asymptotic bounds](2026-12-19-directional/README.md) now count the use of the same probe over the full energy range. The finite intervals improve the 17 December table in both directions. The asymptotic product of minimum count and power gap has lower and upper limits between 1.00756 and 1.02523. Uniform spacing across many projected energy slices remains an obstruction. The proof assumes unrestricted finite internal channel counts.

## 13. Reducing the fixed design to two filters

[The smooth four-port designs](2026-12-19-few-poles/README.md) bring the demonstrated cost for a 12% guarantee down to 17 distinct poles and 24 determinant poles under an error model around their own spectra. The alternative pole-drift model gives more than 14%. No claim combines the two uncertainty sets. Two independent simulations and a generated RF reference make the practical precision test explicit. Start with the ten-pole network, whose narrowest line has the largest tolerance. Neither exact passive implementation in hardware nor commercial feasibility follows from the calculation.

## 14. A strict return-band advantage at finite heat

[Exact lower and upper certificates](2026-12-19-return-band/README.md) separate a two-cut design from all ordered single cuts at fixed states. Power 0.370380718954 beats the single-cut ceiling 0.37036542. The unrestricted ceiling is 0.37038140. Checked all ten patterns, both tails and all 32 vertices plus an interpolation allowance excluding 20% gain on a 1% parameter box. Adaptive quadrature reproduced the witness and dual. The high-energy return band yields a small improvement and requires near-perfect contact probabilities. The global state search remains open.

## 15. The independent-probe ceiling needs reciprocity

[A four-cycle through both leads](2026-12-19-directed-cycles/README.md) beats the coefficient 2 without any transmission between probes. The rational witness exceeds 2.07856867. A family with four probes exceeds 2.08789 and the supremum over finite counts exceeds 2.12729953. Checked the signs and both moments using exact fractions, independently reviewed the ordered limits, and simulated at three scales with 75 digits. Absolute power vanishes in the limit. The sharp directional ceiling remains open.

## 16. Counting poles to price an ideal energy window

[Sharp switch cost and explicit filters](2026-12-19-resonances/README.md) count poles of the scattering determinant with multiplicity. The fixed-order switch optimum is a scalar mass-to-spread problem. The budget to lose at most ε of the limiting coefficient grows as log²(1/ε)/π². An aligned cascade raises the 12-location bound from 2.60237 to 2.85261. The additive reactance design reaches 2.98394 with 24 locations and 24 determinant poles. An independent phase check exposed an omitted inactive factor in an intermediate identity. The repaired formula and regenerated PDF include it. Seven exact profile enclosures, the cubic check, two-order quadratures, full-network replays and the three-stage leakage prediction were tested. Both the sharp unrestricted cost and experimental cancellation remain to be established.

## 17. The best spectral profile at every fixed switch order

[Analytic classification and certified optima](2026-12-19-cubic/README.md) give existence, strict improvement for each new pole pair, symmetry and uniqueness modulo translation and dilation. A spectral identity and a sign comparison across the two window edges reduce global optimization to finding any solution with the proper root locations. Partial fractions make every optimal fraction divided by π algebraic. A separate residue proof solves the cubic, including asymmetric spectra. Integer contraction and root tests enclose orders 2 through 8 within 10⁻²⁰. Symbolic checks and 45 numerical integrations support the cubic proof. Direct elimination was costly even at degree three. Seek a stable recurrence or closed form.

## 18. Simpler filters with larger fixed offsets

[Three distinct resonances](2026-12-19-three-poles/README.md) give over 5% modeled net gain at the direct heat cap, and eight give over 10%, allowing independent fixed center and half-width shifts of 1% of each nominal half-width. Halving that tolerance lets eight reach over 12.2%. Preserving the signed response across energy allows 100 times the relative pole tolerance in the earlier phase model. This comparison excludes its separate 2% attenuation model. Checks cover 2,584 panels, 192 positive pivots, 2,864 simulations, independent numerical quadrature of 446,120 moments and 72 additional adverse designs. The three-pole RF test rejects a resolved HB versus AC difference above 0.00002. No hardware data.

## 19. The first correction fixes the arrangement of all three productive bands

[The sharp first loss](2026-12-19-second-order/README.md) comes from the entropy cost of three return currents. The proposed correction to the normalized leading coefficient three is −C√δ with 8.9168636931798 < C < 8.9168636931799. Both probes must approach the hot lead, the direct band must be in the middle, and a shell bound excludes hidden return energy at infinity. Verified the convex tangent bounds on four branches and the return Jacobian. Nine independent numerical balances at three temperature ratios give normalized loss near 8.91731 at deficit 10⁻¹⁶. The overlap analysis also tightens the sequential determinant cost to a factor 12/11 gap. A separate synthesis attains the correction with a growing rational budget. Sharpening this budget requires resolving the merging endpoints.

## 20. Certified switch orders through twenty

[Alternation and continuation](2026-12-19-cubic/extension.md) generate candidate boxes for orders nine through twenty. The unchanged integer checker bounds each optimum within 10⁻²⁰. Forty determinant poles are necessary and sufficient for a limiting loss below 1.5 parts per million. A [theta function conjecture](2026-12-19-cubic/elliptic-guess.md) matches the oscillation heights within 0.501 rounding units at 82 decimal places across all nineteen nominal centers. These centers have much wider certified uncertainties. The proposed formula is separate from the power fraction.

## 21. A proposed match for both four-port pole budgets

[Clustered switching](2026-12-19-clustered/README.md) closes the factor 12/11 gap by placing two short gaps between the three productive windows. The sequential constant is 11/(8π²), and in the joint limit 11/(32π²) suffices even for the optimal first power loss. The correction had to preserve different entrywise error bounds through projection. Review prompted a separate involution argument for the diagonal perturbations, and checks of the localizer, winding, minors, two Jacobians and a noncommuting example passed. Numerical return tests use ideal main windows. Full analytic projection remains the main target for external scrutiny. No finite circuit tolerance is inferred.

## 22. Reservoir count within 142 at target power 0.6999

[Integer bounds and a spacing obstruction](2026-12-19-probe-count/README.md) narrow the necessary and sufficient counts to 13,420 and 13,562. A kernel bound charges price jumps in the exclusion and a finite-step correction sharpens path construction. The inverse-gap constant now lies between 1.014909 and 1.024972 in the limit-inferior and limit-superior sense. Checked 5,544 polygons, 5,897 vertices, 1,067,572 slope intervals, three exclusions, three constructions and 152 crossing examples. Independent numerical integration replayed both witnesses. Review clarified multiplicities for coinciding lines and the subsequence in the spacing theorem. The optimal spacing cost is open.

## 23. Optimal rational energy windows at all orders

[Proposed proof and calculator](2026-12-19-elliptic/README.md). Two elliptic contours give the height conjectured at the twentieth checkpoint and a formula for the optimum itself. With X = π√(2n), q = exp(−X) and H = 1 + 24 times the sum of d q^d/(1−q^d) over positive odd d, the fraction is (H−XqH′)/H². This is also a sharp rational mass bound at fixed variance. Successive pole pairs have strictly diminishing returns. A second derivation replaces the power contour. Both methods require the same analytic continuation for the height. DLMF references and branch audits accompany the paper.

Exact arithmetic reproduced all nineteen earlier enclosures and certified both sides of fifteen integer cutoffs. Two independent implementations return 42 determinant poles for relative loss 10⁻⁶, 120 at 10⁻¹². Numerical path transport and independent elliptic checks through order 13,200 test the moving endpoint and precision. The earlier polynomial elimination route was costly. This formula bypasses it for power. The ideal switch has a smaller coefficient than unrestricted routing and both powers vanish at Carnot. Quantify the resolution needed near the edges next.

## 24. Simultaneous errors and an RF test with a known failure

[Three-resonance study](2026-12-19-loss/README.md). Compared with the earlier small network, increase absolute pair tolerance to 0.001 and include static mixer offsets, pole and phase errors, thermal leaks, costs and up to 2% attenuation. At temperatures 2 and 1, row 1 gives over 0.32008 net below heat 1.51831. This exceeds the direct optimum by over 1.18%. The enlarged residual class still permits a smaller guaranteed gain with tighter tolerances. The first class includes moving an unchanged admissible error across the attenuation stage. The distinction is whether extra paths may spend reflected probability.

An adverse row 0 example loses to the direct maximum under the original heat cap and beats it at equal actual heat before costs. At that smaller cap fractional electrical loss 0.001 alone reverses the result. The proof refines the equilibrium with rational moments and brackets the direct comparator from both sides. A digamma evaluation cross-checks the adverse solution. Nine rows, 3,606 panels, 288 positive pivots, two grids of 1,224 equilibria. A 200-cell proof separates the failure using only two output powers in one RF band. No physical measurements. The next step is to test that leakage condition under calibrated power averaging.

## 25. A constraint that makes time sharing useful

[Direct frontier and variation theorem](2026-12-19-direct/README.md). Whitney's known boxcar law supplies the comparison. Strong log concavity at fixed heat price gives global uniqueness of the best bias. Covariance identities prove monotonicity in price and in temperature ratio. Near maximum power the improvement over the best monotone filter is positive but smaller than every order in the heat reduction. Without a shape restriction time sharing gives no gain.

For a positive total variation budget at most one per setting, two proofs give a single change of winning shape. The endpoint heats differ by a factor above 1.2 and the normalized crossing moves strictly with temperature ratio. Between the endpoints, alternating voltages beats every static transmission under the same budget. Five price bounds cover the entire static bias range at temperatures 2 and 1 and variation one. At heat 0.185 the improvement lies between 0.733063% and 0.733064%. Independent integration reproduces the explicit pair. The gain requires average rather than instantaneous heat accounting, with unpaid switching costs. The next mathematical question is the regime between one and two units of total variation.

## 26. The geometry of optimal rational windows

[Proposed all-order index and pole certificates](2026-12-19-geometry/README.md). The height contour, a genus-one Abel map and the argument principle locate conjugate resonances at integer targets and half-transmission roots at half-integer targets. A harmonic measure inequality puts every simple scalar resonance inside the circle through the half-power points. Reciprocal interlacing yields a tridiagonal representation. Its normalization tends to exp(−7ζ(3)/π²). At high order the narrowest pole width is asymptotic to 1.32702 times twice the alternating height in the normalized variable.

The numerical branch choice and asymptotics were tested separately. A Gaussian-integer Rouché certificate replays the polynomial boxes at orders 2–20 and isolates 209 poles within radii 10⁻¹⁵ without assuming the elliptic prediction. The high-order proof still depends on uniform control of the changing index and analytically continued periods. Next quantify the phase delay forced by the narrowing poles.

## 27. Meet the power target and shorten the delay

[Peak proper delay](2026-12-19-delay/README.md) is minimized pointwise for power-optimal profiles by commuting phases. For loss at most one part per million the explicit 42-pole alternative gives peak 1635.63758465–1635.63758466 versus above 2697.15 at any power optimum meeting the same target. A 21-disk rational certificate and 53 Bernstein intervals cover all energies. Direct integrals and four-port derivatives supply a separate numerical replay. At free order the optimal loss scales inversely with squared peak delay and a tapered design attains that order within O(log(1/loss)) extra poles. The best tradeoff constant, the finite optimum and the response of actual probes remain open.

## 28. A strict local optimum at matched heat

[Two interval proofs](2026-12-19-local/README.md) fix the ideal power at 0.37038077406152–0.37038077406154 in the sense of a strict local maximum at the direct maximum-power heat. Bias and four probe parameters can all vary. Within sup distance 0.00003 the penalty is at least 0.02 times the squared Euclidean displacement. The far return band is forced almost everywhere at equality. An independent calculation checks 2,388 cells and 64 matrix tests per radius. A broader search across 32,768 trial points and 72 local runs supplies context only. The tiny improvement over the earlier 0.370380718954 matters principally because of the new upper bound. Global optimality, tails at finite bandwidth and tolerance costs remain open.

## 29. What directionality cannot replace

[Directional probes without links](2026-12-19-directional-bound/README.md) have liminf above 2.13098631369783 and limsup at most 3.5 in units of the direct near-Carnot coefficient. At temperature ratio two the corresponding bounds are 2.15050919 and 2.94. Two linked reciprocal probes reach three. The new upper proof allows finite counts and capacities to grow with the efficiency requirement. The five exact checks, independent 1,093,450-box replay, nine million sampled inequalities and two high-precision balance tests passed. The upper proof depends especially on uniform Fermi chord and escaping-bias estimates. The sharp value and unrestricted existence of a limit remain open.

## 30. Sharp common-shift calibration limits

[Calibration limits](2026-12-19-resolution/README.md) distinguish fixed standardized noise from worst-case centered laws at the same RMS bound. At temperatures 2 and 1 the latter guarantee vanishes at a scaled tolerance between 0.67991394 and 0.67991395. Limiting the outlying variance share to one percent raises the threshold above 2.26587. A specific zero-false-alarm screen at deficit 0.001 and miss probability at most 5% takes more than 412 million and at most 415 million exact independent observations. This is conditional on the reference and alternative classes. Both rational checks and five numerical logs replayed, including energy-bin bias. Correlated, inelastic and independent pole errors are outside this model.

## 31. Completing the direct variation law

[Intermediate variation budgets](2026-12-19-variation/README.md) from one to two have exactly one open heat interval where two equilibrated settings strictly beat all static transmissions. With fixed temperature ratio, as the budget increases to two, the interval closes linearly in the remaining variation and the gain at each fixed interior fraction decreases quadratically. The rational checker covers 96 rectangles and an analytic tail. At 15 parameter pairs direct quadrature checks the two supporting values. The conclusion requires adjustable bias and excludes switching costs.

## 32. Count resonances and bound delay at finite heat

[Approaching the two-probe local maximum](2026-12-19-heat-cost/README.md) at fixed temperatures and bias neighborhood requires asymptotically 7 log²(1/loss)/(2π²) determinant poles and peak proper delay of inverse loss order. A harmonic midpoint tracks arbitrary switching on each scale. A weighted projection constructs symmetric rational scatterers meeting both rates. Five adjustable boundaries restore the four probe moments and the heat equality. The eight-neighborhood, 300-cell speed and balance checks pass. The integrated speed bound gives liminf delay times absolute loss above 0.01168. A separate four-gate construction costs 9/7 as many poles to leading order. Five numerical examples replayed after correcting a phase sign in the simulation. The global state optimum, sharp delay constant and finite-order tolerances remain open.

## 33. A strict local minimum of delay under the one-ppm constraint

[The new 42-pole profile](2026-12-19-lag-minimum/README.md) spends the full power allowance. Its peak lies between 1630.21974336114085 and 1630.21974336114087. The proof tests all nearby normalized profiles, including asymmetry and zeros moving into the complex plane. Alignment accounts for both negative curvature directions in the unconstrained matrix. The rational checker passed, and two numerical paths reproduced the 70-place seed. The nearby tradeoff is decreasing and strictly convex. The size of the neighborhood, the global minimum and robustness remain open.

## 34. A global power bracket at matched heat

[The contact formula](2026-12-19-contacts/README.md) reduces the arbitrary finite reciprocal network at fixed bias to four prices. At temperatures 2 and 1, one mode at each external lead and heat 1.520925068455, a completed construction at bias 2.14 gives power 0.431622655403 rounded. The 118-panel global certificate gives power below 0.431628, including both energy tails and bias escape. Lower and upper checks, exact common-temperature examples, independent quadrature and regeneration of both search inputs passed. The supremum survives two prescribed distinct positive probe temperatures and passive rational scattering, even with one mode per probe. A single common temperature in the lead interval forbids a gain. Two probes at a common temperature outside the interval permit a strict gain. The general completion uses the earlier entropy construction, 252 initial contact states and unbounded internal resources. The global two-probe value and the size of a practical network are open.

## 35. Test the integrals that determine delivered power

[Four-port metrology](2026-12-19-moments/README.md) constructs two spectra with identical 99% total routing and opposite decisions. Eight shaped drives probe the balance map and its derivatives. For row 8 a predeclared 99% plan uses 438 paired signal and dark exposures, conditional on variance, independence and systematic limits. Net power in the reference example exceeds 0.32053 with total heat below 1.51787. The first two projected systematic errors must stay below 19.9 millionths. All four rational logs, 16,384 exported mask control records and 576 synthetic trials replayed. Start with calibrated standards. These exposures measure a different observable from the common-shift screening theorem. There are no laboratory data or cost estimates.

## 36. Recover the limiting poles from their moments

[Switch delay spectrum](2026-12-19-delay-spectrum/README.md) gives strict uniqueness of the minimum peak up to constant phases, finite-order product identities, peak corrections and generating functions for all positive integer inverse moments of the limiting heights. The sum of inverse squared heights is 1/4 minus 1/π². A mixed odd-even pair sum is exactly 1/8. The integer replay through moment 141 encloses each of the first four heights to width 10⁻³⁶ conditional on the analytic identities. Independent quadrature covers 480 heights and finite checks cover scalar orders 2–20. Uniform finite-order recovery beyond the leading limit remains open.

## 37. Resolve the excess pole count for a delay limit

[The joint law](2026-12-19-overhead/README.md) gives optimal peak delay up to constants at every pole allowance above the exact minimum. A logarithmic number of extra poles in inverse loss is necessary and sufficient for the free-order delay rate. A rational sharpening argument and a reflected grid prove opposite bounds. Four arithmetic certificates and three numerical logs replayed. If the allowance diverges, the scaled squared delay has limiting bounds 1.226 to 2.24267. Uniform estimates at slowly growing allowance are essential. The best prefactor and finite crossover remain open.

## 38. An exact small-heat frontier

[Jeffreys contact costs](2026-12-19-jeffreys/README.md) give the proposed exact reciprocal power supremum at small heat, half the directional leading power at fixed near-Carnot efficiency and a change in optimizing voltage at every temperature ratio. At temperatures 2 and 1 the onset lies in [0.75, 1.066). All five replays matched, including 1,003 rational rectangles and a finite-voltage witness with four independently integrated moment errors below 1e-13. Next check whether the power curve has a corner. No practical resource guarantee.

## 39. How many channels nearly equal probe temperatures cost

[Sharp mode orders](2026-12-19-temperatures/README.md) cover every fixed power strictly between the direct maximum and the unrestricted supremum, with either heat condition. Two inverse temperatures separated by d require order d⁻⁶ modes. Adding their midpoint improves the order to d⁻⁴. The proposed allocation inequalities exclude a negligible third group at the latter rate. Both array and rank diagnostics replayed. Constants and practical equilibration costs remain open.

## 40. A change of slope and a gain from switching

[The first voltage transition](2026-12-19-corner/README.md) at temperatures 2 and 1 is between heats 1.065979 and 1.065980. Its finite limiting voltages lie in (3.106, 3.114). The power curve has a corner with an upward slope change above 0.020. A 60/40 mix reaches power 0.37280595578 at average heat 1.066, over 0.000068 above every steady design at the same cap before switching costs. Three replays matched, including 2,293,135 direct-excess evaluations. The optimal mix remains open.

## 41. A global two-probe upper bound

[The two-probe ceiling](2026-12-19-two-probe-ceiling/README.md) excludes power above 0.390 even under a heat cap at the direct optimum. It leaves a gap below 0.01962 to the earlier local design. The standard-library and C++17 replay matched all 200 panels, 4,249 binary cuts and 143,054 price bounds with undefined-behavior sanitization. Next narrow the gap while maintaining coverage of hot and cold escaping states.

## 42. Finite networks beyond the two-probe ceiling

[Swap and filter designs](2026-12-19-networks/README.md) give >23.74267% with seven probes at 19 bands, >20.13353% with six probes at eleven distinct poles and >24.75163% with twelve at 21. A four-band family with two distinct states tends to 36.2073086% gain. All eight logs matched. The independent eight-port calculation found maximum balance residual below 5e-15. The next engineering test is robustness to mixer error and broken probe symmetry.

## 43. Probe count, channel count and temperature count

[The three-resource law](2026-12-19-resource-rates/README.md) gives the proposed sharp order of loss to the matched-heat reciprocal supremum, separately for exact heat and the heat cap. At the fastest inverse-fourth-power rate the mode count must grow at least as the seventh power of probe count. The one-mode construction uses arbitrarily hot probes. Both diagnostics matched. Quantitative constants and fixed bandwidth remain open.

## 44. Two free-mode reservoirs and one resonance location

[The two-probe small-heat theorem](2026-12-19-one-resonance/README.md) reduces the exact limit to two affine Fermi costs. At heat 0.75 it gives 0.30045309 versus 0.30067461 with arbitrary probe count. The three replays matched, including eight exact-balance designs with one distinct pole and growing multiplicity. The 0.27 example uses 175 fourth-order pairs. These are sufficient budgets. Next separate the effects of reservoir count and channel count as both grow.

## 45. Four probes beat every pair

[The tighter two-probe ceiling](2026-12-19-two-probe-refinement/README.md) reduces 0.390 to 0.380. Two internal links suffice with four probes. The six-probe smooth design also clears this bound. Both logs reproduced, including signed-integer sanitization. Independent of the heat constraint, power above 0.369 requires absolute bias below 12. The next question is whether three probes suffice.

## 46. Net gain with individually disturbed filters and probes

[Three passive networks](2026-12-19-probe-banks/README.md) retain over 24.07%, 20.62% and 15.38% net gain under three different simultaneous disturbance budgets. The first two designs allow 18 independent heat leaks. All six transcripts matched, including 72 disturbed equilibria and an independent calculation of 2,502 synthetic scattering matrices. Suppressed power must return to the input. With H driven, compare two B outputs at 4.914658 GHz for row W. The next step is to bound absorption and path calibration errors before testing heat transport.

## 47. Distinct resonances versus repetitions

[The allocation theorem](2026-12-19-locations/README.md) gives sharp orders at the two-probe local maximum. The first three budgets require inverse-loss exponents 1, 3/4 and 1/2. The proof uses a determinant estimate at each scale and a continuous construction restoring the five exact moments. Checks cover the first 100 budgets and 8,656 exact pairs of demands. The next issue is what a single prescribed location can realize at arbitrary states.

## 48. Joint limit with two probes and growing channel counts

[The two-probe crossover](2026-12-19-crossover/README.md) gives the first two terms along every joint approach to Carnot with diverging channel count. At unit product and temperatures 2 and 1 the nested correction is 0.868709 versus 0.235611 for a shared switch. Both diagnostic transcripts matched, including the approach to the high-channel asymptotic penalty. Bias escape and smoothness at vanishing product are the principal review points. Next distinguish mode count from rational filter complexity.

## 49. Exact global characterizations at two heat budgets

[The stationary systems](2026-12-19-support/README.md) enclose the matched and unrestricted power suprema within intervals of width 1e−11. A single direct interval and the limiting voltages follow from price convexity, verified voltage curvature and exterior exclusions. At average heat 1.066 a time-sharing example comes within 7.1e−9 of its global bound. During review the zero cold curvature term was changed to a rational zero to avoid type promotion. The six primary and six supplemental replays matched after the correction. The smallest final sign margin exceeds 1.25e−12. The main challenges for review are the analytic quadrature allowances and the limiting passage to exactly balanced finite systems.

## 50. Three probes beat every pair

[The endpoint estimate](2026-12-19-three-probe-separation/README.md) reduces the two-probe ceiling from 0.380 to 0.37530. The strict power gap to three probes exceeds 0.000019. The independent comparison and full undefined-behavior-sanitized replay passed across 200 bias intervals at maximum depth 56. The next challenge is preserving the separation with a small finite passive circuit under simultaneous losses.

## 51. One fixed resonance location and sharp conversion costs

[The prescribed-pole theorem](2026-12-19-prescribed/README.md) realizes every attainable moment vector at any strictly reduced common scale. Peak delay and determinant degree are of inverse-loss order in the worst reciprocal case and inverse square root for directional designs. With r ≥ 3 distinct states, directional currents scaled by 1/(r−1) admit exact reciprocal realization at the prescribed location. No larger factor works uniformly. Exact tests verified 27,750 flows and 16,318 dual witnesses. The continuous synthesis and degree arguments remain analytic. Next minimize orders for concrete balanced engines.

## 52. A four-probe circuit and two settled heat readings

[The six-port design](2026-12-19-bias-trim/README.md) clears 0.37585 net power at the direct heat with simultaneous tolerances, including 0.2% suppression returned to input. The shorter bias rule guarantees above 0.37580 within 0.0007 below the heat cap. Its two readings allow error 0.00026 on a settled local branch. Exact checks and 108 simulated disturbances across three circuits passed. Readback covered 1,600 frequency samples. Test the H-to-C power fraction around 5.026460 GHz before considering a thermal experiment. Acceptance there cannot demonstrate conversion.

## 53. Smaller reciprocal four-ports

[Two simple resonances](2026-12-19-two-poles/README.md) beat the direct maximum by over 1.07% net under the same simultaneous deviations as the earlier three-resonance example. All 380 integration panels and 32 stability pivots passed, with 264 additional two-grid comparisons. A single repeated location gives an ideal gain above 1.60% at determinant degree five. One simple pole with unrestricted background remains open.

## 54. Three probes and a finite rational five-port

[A 171-pole construction](2026-12-19-rational-separation/README.md) exceeds 0.3753016 at the direct maximum-power heat. Proof checks covered 1,245 integration panels and a separate geometric construction with 937 poles. An independent complex-matrix reconstruction gave sampled unitarity error below 3.5 × 10⁻¹¹. The margin over the earlier ceiling is narrow. Reducing order and tolerating errors remain separate problems.

## 55. One internal cycle is necessary and sufficient for the fastest rate

[The ring construction](2026-12-19-ring/README.md) uses one mode per probe and one swap interval per internal link. Six strict rational checks passed for 31 through 480 probes. At 480 the power is 0.431506. The analytic continuation gives finite internal settings without a practical size bound. A forest has loss at least order 1/N for N one-mode probes, compared with order 1/N² for a single cycle. The best forest rate remains open.

## 56. The local proof survives reversed crossings

[Repricing the fixed schedule](2026-12-19-basin/README.md) and integrating the gain across a moving gap extends the radius from 0.00003 to 0.010 in five independent coordinates. The tests cover 2,275 and 2,215 routing cells and 16 and 32 matrix cases. An independent numerical test includes 510 gap reversals among 1,056 points. This handles the center of a proposed global proof. The exterior estimates require separate verification.

## 57. A change of optimizing voltage with temperature ratio

[The general power law](2026-12-19-voltage/README.md) gives a unique three-price problem at each finite voltage and an explicit scalar limit at infinity. Only escaping voltages optimize for cold-to-hot ratio at most 0.00001. Near equilibrium the unique positive optimizing voltage is finite and direct transport provides 55.63% of power in the limit. Three integer replays and a separate stationary search passed. The candidate transition near 0.103224 is numerical. At some prescribed nonoptimal voltages, disconnected direct bands are necessary.

## 58. Four probes change an exponential mode cost into a polynomial

[The joint small-heat laws](2026-12-19-small-heat/README.md) cover arbitrary relative growth of the mode and probe counts. They identify the first change in mode cost, the two- and three-state high-voltage equivalents, and the leading approximation cost even for disconnected contact assignments. All four diagnostic logs reproduced, including density partitions through 4,096 lines. At the smallest heat the constructive four-probe example used about 556/q⁵ modes. The rate advantage does not imply modest laboratory requirements. Check the moving cut and the joint limits independently.

## 59. Temperature is a resource in the ring comparison

[The joint bounds](2026-12-19-thermal/README.md) require temperature of order N³ to reach inverse-square loss with order N internal connections. They also cover arbitrary link counts and give a separate law with a total mode budget. The rational replay verified the eight finite derivative bounds. The rank argument for correcting currents and the joint limit in temperature and link count are analytic. A useful next test is how much remains possible with a single neighbor per probe.

## 60. Closing the global two-probe gap

[The proposed global theorem](2026-12-19-two-probe-optimum/README.md) replaces the earlier ceiling of 0.37530 by the stationary value 0.37038077406153094… at the direct maximum-power heat. Equality and the positive cap agree. All 240 outer bias panels, 60,596 priced boxes, 1,357 local referrals and 1,939,072 vertex tests passed. Removing pruning and doubling three error allowances still excludes power of 0.370380761 outside the local cube. The maximum is unique up to the stated symmetries and phases. This makes the earlier local degree and delay asymptotics global. The most important independent test is the signed curvature estimate and the integer arithmetic ledger, followed by continuation in the heat cap.

## 61. Measure where lost power goes

[All six visible complex transmissions can agree](2026-12-19-absorption/README.md) at every energy, even with equal scattering determinants, while the devices lie on opposite sides of direct power. The hidden electrical debit in the absorbing model exceeds 0.023429. For this exact pair a single hot reflection reading with absolute fraction error at most 0.001 separates the models at 0.0025. Four certificates, 128 positive stability pivots and an independent eight-mode scattering replay passed. The damped designs use five modes on the shared cold bus, also allowed to the comparator. Physical termination and thermal balances need direct tests.

## 62. Which two temperatures should the probes share?

[The two-temperature law](2026-12-19-pair/README.md) identifies the zero set of a quadratic moment and its effect on the joint cost of probes, modes and links. Rational enclosures give opposite moment signs at inverse temperatures (0.57, 0.755) and (0.57, 0.80), proving a unique tuning between them. At a tuned pair, loss of order 1/N² with N probes takes order N³ modes with unrestricted links or N⁴ with order N links. At any fixed untuned pair it takes exponentially many modes. The estimates need not be uniform as the temperatures approach a zero.

## 63. When a transmission window becomes a step

[The moving-cap law](2026-12-19-moving-edge/README.md) tracks determinant degree and peak delay at fixed interior heat caps, maximum power and intermediate joint limits for a direct elastic engine. With one resonance location the loss orders at fixed interior heat and at maximum power are d⁻² and (log d)⁴/d⁴. Exact allocation tests covered 3,300 cases. Five high-precision prices test the limiting tail estimates. The analytic interpolation between regimes still needs independent scrutiny.

## 64. One resonance location has a sharp loss constant

[The leading coefficient](2026-12-19-single-site/README.md) for the normalized switch loss is 4π² at inverse-square determinant degree. With only a peak delay budget the one-location loss constant is above 4.07360 versus an unrestricted upper bound below 2.24267. An exact calculation checked the delay comparison and eight high-precision finite windows tested the degree equivalent. The exact delay-only constant remains open.

## 65. Two absorption thresholds and a power-only order test

[Continuous redistribution between reflection and cold absorption](2026-12-19-absorption/crossover.md) leaves all six complex transmissions and the determinant unchanged. The fixed-budget break-even absorbed fraction lies in (0.00471430, 0.00471436). At the device's own heat the crossing lies in (0.00471548, 0.00471555). Both strict crossing checks and the auxiliary heat calculation passed. A separate [finite test](2026-12-19-absorption/order.md) at 15 frequencies with four power fractions each and total absolute errors at most 0.001 forces at least six determinant poles for the specified targets. All six compact and wide grids passed, and the synthetic CSV gave the expected lower bound. Neither result establishes measured thermal performance.

## 66. Disconnected probe pairs and unitarity

[Pairs](2026-12-19-disconnected/README.md) suffice even at temperatures strictly between the leads. With one mode per probe the shortfall is of order max(N⁻¹ᐟ², B⁻¹ᐟ²) with N probes and B constant intervals. Relaxing unitarity changes the interval term to B⁻². The clean geometry check covered endpoint signs and 2,027,025 chord intersections. The construction permits ideal switches. The rational case requires a different connection pattern.

## 67. Distinct state exclusions

[At most two, three or four distinct states](2026-12-19-four-states/README.md) give power below 0.43154, 0.43162 and 0.431622 respectively at the direct heat or cap. Repetition and arbitrary finite mode counts are allowed. Both exact comparison programs reproduced their logs from a clean tree. The four-state test uses a mixed-label covering argument. Sharp finite-state bounds remain open.

## 68. Global return to the optimal two-probe state

[Uniqueness](2026-12-19-stability/README.md) requires no storage assumption once the bias and ideal routing are frozen. With bounded positive densities of states on the whole line and instantaneous currents, a relative entropy decays at rate at least 10⁻⁶/M for upper density bound M. The exact check passed 503 boxes. Four startup traces reproduced with maximum quadrature discrepancy below 4 × 10⁻¹³. Finite-band storage and delays remain outside the proof.

## 69. A single simple matrix pole with arbitrary background

[The elastic maximum](2026-12-19-simple/README.md) lies in (0.21799281600, 0.21799281601) both at the cap and without it. Two probes can beat it by over 12.67% at the cap or 12.59% using less heat than every elastic maximizer. This fixes the external modes and one simple matrix pole, allowing two determinant factors instead of one. Neither example beats unrestricted direct power. The clean cover passed 67,573 nodes, 53,022 vertices, eight exclusion rows and five rational scripts. The arbitrary-background unrestricted-probe comparison remains open.

## 70. Seven finite filters have unique equilibria under simultaneous errors

[The stability extension](2026-12-19-stability/radial.md) covers all six designs in the three- to eight-pole study and the two-pole pair, including independent thermal links from zero to 0.05. The clean integer replay with undefined behavior checks reproduced all 5,117 accepted boxes. Global exponential return assumes instantaneous currents and bounded positive densities of states. Time-varying spectra remain outside the result.

## 71. What a finite sweep can and cannot certify

[The 19-frequency test](2026-12-19-identify/README.md) uses six power fractions at each setting and a separately established determinant degree cap of six. The centered band budgets are 25 and 75 ppm of incident power. One row loses at its own heat. The other exceeds 4.3% net gain after specified charges. Higher-order networks can match even the full complex matrices at every point of any finite grid and reverse the verdict. Review caught a subdivision error before publication. The repaired checker verified all 19 basis terms, 320 intervals and 889 panels per reference. Four replay logs matched and all 456 single-reading challenges abstained. No calibration accuracy or hardware order bound has been demonstrated.

## 72. The cost of an ideal forest

[Path length, mode count and temperature](2026-12-19-forests/README.md) determine the order of loss. A single open path with N one-mode probes attains order 1/N, while six-probe trees attain order 1/N⁴ with enough modes. The exact checks reproduced 15 finite examples, including over 30.51% gain at no more than 342 probes and 1,901,748 modes. The largest example needs a conservative allowance of nearly 3.8 × 10¹⁸ modes. These schedules allow ideal switching.

## 73. Breaking reciprocity leaves the fixed-resource leading power unchanged

[Two current projections](2026-12-19-directional-law/README.md) extend the full near-Carnot mode law to directional scattering. The three-cycle obstruction shows why using either projection indiscriminately would fail. With one mode at each lead and two probes of one mode each the same normalized expansion 3 − 8.916863693…√δ + o(√δ) holds. Clean checks passed 37,284 flows, 505,512 cuts, 16,144 independent cases and 11,664 overlap cases at 16 prices each. The many-probe upper estimate is uniform. Equality at finite heat does not follow, and unrestricted leading power can double in the growing-network limit.

## 74. Directionality buys power at finite heat

[One small three-cycle](2026-12-19-directional-heat/README.md) increases the reciprocal objective to first order after correcting the probe and heat constraints. Sorting all four ports gives power 0.37428424456118044, more than 18.31% over direct. The interval checker isolates an exact root and certifies local curvature in 16 sign regions. Independent quadrature on all thirteen bands agreed to within 4e−36 on the constraints. The global directional optimum is open. Any cost for nonreciprocity still needs to fit the margin.

## 75. Four integrated observations replace a pole-count assumption

[Power integrals](2026-12-19-integral/README.md) close a loophole in finite point measurements. The single-profile test passes at a missed fraction of .00113. Three profiles permit .0023 apiece, with a net gain floor above 1.11% at the reference heat cap. This requires a fixed reciprocal law and the stated thermal and cold-bus model. Verification regenerated 2,560 profile cells and all four calculation logs. Both synthetic CSV files reproduced and passed above 3.92%. Increasing the uncertainty gave two inconclusive verdicts. No device has been measured.

## 76. Sharp simultaneous connection costs

[Eight arguments on sparse rational scattering](2026-12-19-sparse/README.md) show where approximating ideal rings or forests changes the graph. A disjoint-word count forces order N log N links for inverse-square loss in the single-mode model. Two levels of contact resolution suffice when modes may share states. The graph counts structural amplitudes. No lower detection floor, order or delay budget is imposed. Checks include 97,336 integer budget choices, 4,608 exact transfers, and finite grid, tree and grouped unitary tests.

## 77. First loss with three or more probes

[Seven chapters](2026-12-19-approach/README.md) determine the coefficient after the leading near-Carnot result. For three one-mode probes and single-mode leads the optimal grouping has two probes near hot. Ten bands attain the first loss, even with all temperatures strictly inside the range. The rule for general counts agreed with 3,804 maximum cuts over 1,024 mode tuples. A separate four-probe rational calculation placed the change of optimal grouping at a temperature ratio between 1.479678820495040699 and 1.479678820495040700. All eight scripts passed in a clean snapshot. A finite-gap transition and a matching bound at the next order remain open.

## 78. Global directional optimum at the reference heat

[Upper and lower bounds agree](2026-12-19-directional-maximum/README.md) at power 0.37428424456118044… under the heat cap and at equality. The high-bias proof uses a two-insertion contact estimate. The compact part checks 240 panels, 21,083 binary cuts, 699,120 whole-cell and 15,252 endpoint leaves. In the middle region 2,983,648 vertices pass. A second replay doubles three numerical allowances and disables the exterior cache at triple occupation scale. The exact derivative test gives a positive, locally increasing and strictly convex absolute advantage. The optimal peak delay order drops from inverse loss for the reciprocal optimum to inverse square root of loss for the directional optimum. These are separate ideal targets.

## 79. Two short cycles explain the first directional advantage

[The first power gain](2026-12-19-cycle-gain/README.md) at fixed small heat is of order $q^{15/8}$. In the efficiency formulation the normalized gain starts at $2.56216039712\ldots\,\delta^{3/4}$. The analytic sign choice in the next order reduces exactly to $4h/f_+$. During review a factor of two in the common quadratic width penalty was corrected before publication. Independent row integration reproduces both absolute fourth coefficients at three temperature ratios. A separate rational interval check certifies the split. These are ideal results for four one-mode terminals. A main remaining question is strict gain at intermediate heat.

## 80. The next term of the directional advantage

The [reciprocal optimum](2026-12-19-cycle-gain/reciprocal.md) is unique at sufficiently small heat or deficit up to the previous symmetries, and both productive joints switch inside overlaps. Subtracting optimized powers, the next normalized correction is between $-0.728162333\delta$ and $-0.728162332\delta$ with remainder $O(\delta^{5/4})$. An interval calculation and independent finite-deficit integrations on both signs of the return geometry passed. The onset scale remains open.

## 81. The cost of a repeated pole

[Derivative bound and construction](2026-12-19-repeated-poles/README.md) give $d_k=\max(cL^2,2cL^2-k)+o(L^2)$ for $k/L\to\infty$, $c=3/\pi^2$ and $L$ the log of inverse power loss at the directional maximum. The proof permits arbitrary pole positions in the lower half-plane. A repeated-pole test passes ten exact moment identities, a real root count and eight quadratures. The separate simple-pole simulation has power loss $7.41\cdot10^{-8}$ at degree 348, with the largest of five residuals below $5\cdot10^{-15}$. This is a numerical check. The sharp coefficient when $k/L$ has a finite positive limit remains to be determined.

## 82. Weighted polarization fixes the resonance distribution

[The new curve](2026-12-19-polarization/README.md) determines minimum degree and forces the limiting pole distribution when $k/L$ has a finite positive limit. For $k/L\to1$ the coefficient lies in $[2.235760718,2.235761341]$, with two more rational brackets at ratios 2 and 6. The independent replay used 2,048 cells per bound. The circle test passed 201 elliptic periods and 1,980 weighted trials. A separate argument covers $\sqrt L\ll k\ll L$. The next question is what happens when a single shared pole can affect the leading cost.

## 83. Nine simple resonances suffice

[Three directional cascades](2026-12-19-nine-poles/README.md) beat the global reciprocal maximum with the same four unit ports, temperatures 2 and 1, heat 1.520925068455… and two floating probes. The simplest design at bias 1.52660134 gives 0.37042613 gross power or 24.355% efficiency to the displayed precision. Two independent integration methods enclose all three powers. At fixed spectra and adjusted bias the first losses of advantage under uniform return occur near 0.01673%, 0.70326% and 0.88066%. Four globally attracting equilibria in the instantaneous model cover these three examples and the ideal directional optimum. An integer replay accepted 613 stability boxes. The search and the simulated four-port readings are diagnostics. The low cost test is a two-way measurement at 5.05 GHz. Check absorption and directional hardware costs before drawing any conclusion about useful power. Degree eight remains open.

## 84. Two stable states under the same lead conditions

[Coupled voltage and temperature probes](2026-12-19-bistability/README.md) can have more than one balanced reading. One active probe is unique if solvable. Two suffice for two local attractors and a saddle. At lead settings (2.2, 11.11) and (0.1, 0.737), with one mode per terminal and fixed reciprocal six-pole scattering, both states take heat from the hot lead. One consumes about 6.63 × 10⁻¹¹ of power and the other generates 1.96 × 10⁻¹¹. The heat inputs differ. Both probe temperatures and potentials lie within the corresponding lead ranges. A second design gives two positive powers with ratio above 2,700 by making one very small. Interval replay enclosed nine finite-band roots and twelve finite rational roots, with all four linearized modes isolated at each. Two real-axis quadratures agree. The examples require narrow energy selection. Test basin size, thermalization and noise before considering device applications.
