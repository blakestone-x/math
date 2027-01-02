# Research programs

Selected connected lines of independent mathematical research. Each program develops a reusable proof mechanism, then applies it to distinct questions and records the exact scope of each result. The [ranked results](TOP-RESULTS.md) and [full catalog](RESEARCH-CATALOG.md) retain the wider portfolio.

## Tomographic nonuniqueness

**Mechanism:** quadratic Boolean switching puts exponentially many sites in exposed convex position; determinant-one shears preserve the relevant fibers exactly. A separate entropy argument compares possible discrete measurement arrays with the number of convex lattice hulls.

| Result | What the mechanism gives |
| :--- | :--- |
| [Continuous hyperplane X-rays](Geometry/Gardner-FiniteHyperplaneXRays-NegativeAllDimensions-ConvexQuadraticSwitchingShearedCaps-20270101/paper.pdf) | Negative answer to Gardner's 2013 question: finite prescribed hyperplane slices never determine all convex bodies in dimension ≥3, even smooth, centrally symmetric, positively curved bodies near a sphere. |
| [Discrete higher-dimensional X-rays](Geometry/GardnerGritzmann-DiscreteTomography-FiniteHigherDimensionalXRays-NegativeConvexLatticeSwitching-20270101/paper.pdf) | Negative answer to Gardner–Gritzmann (1999), for every fixed finite collection of rational beams of dimension ≥2; sharp logarithmic multiplicity exponent. |
| [Slice moments and silhouettes](Geometry/Gardner-FiniteHigherDimensionalXRays-SliceMomentSilhouetteInvisibility-20270101/paper.pdf) | The same ambiguity persists with all polynomial slice moments up to any fixed degree and additional exact silhouettes. |

Remaining directions include ordinary line X-rays, adaptive measurements and analytic boundaries. None is implied by the above results.

## Affine symmetry from sections and projections

**Mechanism:** glue the unique horizontal symmetry spaces through a nonelliptic plane, then recover the global metric and axis. For projections, pass through the difference body and polarity.

| Result | Contribution |
| :--- | :--- |
| [Montejano–Zawalski central sections](Geometry/BorMontejanoZawalski-AffineRevolutionSections-FullConvexNonsymmetricAllDimensions-20270101/paper.pdf) | Full convex theorem in every dimension ≥4, removing both symmetry and smoothness assumptions. |
| [Montejano hyperplane projections](Geometry/Montejano-AffineRevolutionProjections-FullConvexAllDimensions-DifferenceBodyPencil-20270101/paper.pdf) | Full converse for arbitrary convex bodies, including nonsymmetric constant-width bodies, in dimension ≥4. |
| [Minkowski chirality](Geometry/CarageaGrundbacherJahn-MinkowskiChirality-TightnessClassification-SimplicesAndSymmetricThreeDimensions-20270101/paper.pdf) | Two tightness questions answered via simplex reflection flags, subgroup rank and 3D orthogonality. |

## Spectral inverse problems and mathematical physics

**Mechanism:** isolate the finite or convex data that actually governs spectra, then use exact algebraic factorization, oscillatory averaging, and controllable spectral constructions.

| Result | Contribution |
| :--- | :--- |
| [Audenaert–Kittaneh inverse singular values](Linear-Algebra/AudenaertKittaneh-CartesianSingularValueInverseProblem-ExactOneExceptionalHermitianEigenvalue-PolynomialSpectralFactorDecision-20270101/paper.pdf) | One exceptional Hermitian eigenvalue: exact real-polynomial factor and probability-residue feasibility. [Full constrained theorem A in Lean](Linear-Algebra/AudenaertKittaneh-CartesianSingularValueInverseProblem-ExactOneExceptionalHermitianEigenvalue-PolynomialSpectralFactorDecision-20270101/LeanFullHermitianSpectralTransfer/README.md). |
| [Free Schrödinger embedded spectra](Mathematical-Physics/AtkinsonEveritt-Liu-KiselevLastSimon-SimultaneousEmbeddedEigenvalueFeasibility-ExactConvexCoulombEnvelope-RationallyIndependentCountableSpectrum-20270101/paper.pdf) | Convex feasibility region with a sharp fixed asymptotic width for rationally independent target momenta, including countably many states. |
| [Periodic Schrödinger embedded spectra](Mathematical-Physics/LiuOng-KiselevRemling-PeriodicSchrodingerEmbeddedEigenvalues-ExactBlochWeightedConvexWidth-GroupVelocityThreshold-20270101/paper.pdf) | Weighted Bloch support function and exact group-velocity threshold, under joint nonresonance. |
| [Sharp semiclassical resolvent growth](Mathematical-Physics/HitrikSjostrandViola-SemiclassicalResolvent-ExactSharpDimensionExponent-FixedAnalyticIsospectralOscillatorSymbol-20270101/paper.pdf) | Hitrik’s 2015 dimensional sharpness question: one fixed analytic symbol with real oscillator spectrum has resolvent growth exp(c h^−n) at fixed spectral distance. |
| [Hansmann’s Cauchy-transform conjecture](Mathematical-Physics/Hansmann-Kato-ArbitraryRankOnePerturbations-TraceClassSpectralVariationEndpoint-WhitneyRationalPairing-FullCauchyConjecture-20270102/paper.pdf) | Full 2013 zero-distance conjecture, plus the arbitrary rank-one trace-class endpoint for even unbounded self-adjoint base operators. |
| [Periodic Jacobi embedded spectra](Mathematical-Physics/LiuOng-Lukic-ChuLyu-PeriodicJacobiSimultaneousEmbeddedEigenvalues-ExactBlochWeightedConvexCoulombWidth-20270101/paper.pdf) | The periodic discrete analogue: exact Bloch-weighted Coulomb envelope and critical threshold, including countably many nonresonant states. |
| [Nonreal embedded-eigenvalue bifurcation](Mathematical-Physics/FrankHowlandMarletta-EmbeddedEigenvalues-ExactNonrealFirstOrderBifurcation-LocalSpectralAtomFormCriterion-20270101/paper.pdf) | First-order nonreal spectral bifurcation without weak limiting absorption; local atom/form criteria. |
| [Quantum ping-pong](Mathematical-Physics/Soffer-Liu-QuantumPingPong-PositiveTimeDependentPotential-NoFrozenBoundStates-ExactLocalizedSolution-AllDimensionsCoulombTail-20270101/paper.pdf) | Time-dependent repulsive potential with no frozen eigenstates but an exactly localized orbit, at the uniform Coulomb envelope. |
| [PT-symmetric Hill operators](Mathematical-Physics/BorisovTaimanov-WeikardChenLin-PTSymmetricPeriodicSchrodinger-ExactCompatibleMonodromyJetInterpolation-ArbitraryOrderFloquetExceptionalPoints-20270101/paper.pdf) | Exact compatible finite matrix jets and arbitrary-order real Floquet exceptional points. |
| [Indefinite inverse-square spectral phase](Mathematical-Physics/LevitinSeri-IndefiniteInverseSquareTails-ArbitraryEvenCompactCore-ExactPhaseAndWeierstrassDiscriminant-TunableTransition-20270101/paper.pdf) | Compact-core tunability of the imaginary and off-axis accumulation regimes. |

Remaining directions include resonant spectral tuples, faster uniform spatial decay and global spectrum constraints. These are mathematical results, not physical-device validations.

## Graph recognition, complexity and exact algorithms

**Mechanism:** identify the structural local constraint, isolate its independent pieces and exploit exact reductions or bounded-width algorithms. This combines graph decomposition, SAT-style witnesses and reusable finite proof verification.

| Result | Contribution |
| :--- | :--- |
| [Planar clique-graph recognition](Graph-Theory/AlconFariaFigueiredoGutierrez-RobertsSpencer-PlanarCliqueGraphRecognition-PolynomialAllPlanar-BoundedGenusFPT-TriangleClusterDecomposition-20270101/paper.pdf) | Resolves the 2009/2013 planar restriction via triangle-connected four-clique clusters; fixed-parameter tractability by Euler genus. |
| [Maximum-degree-five clique-graph recognition](Graph-Theory/AlconFariaFigueiredoGutierrez-CliqueGraphRecognition-MaximumDegreeFive-PolynomialSlackClusterDecomposition-20270101/paper.pdf) | Polynomial recognition at the first missing degree threshold, with coarser edge-cluster decomposition. |
| [Triangle, equistable and strongly equistable recognition](Graph-Theory/KloksLeeLiuMuller-BorosGurvichMilanic-TaoYangZang-TriangleConditionRecognition-coNPComplete-SelfComplementary-20270101/paper.pdf) | coNP-completeness, even for connected self-complementary input. |
| [Weakly triangle and weakly CIS recognition](Graph-Theory/BorosGurvichMilanic-WeaklyTriangleRecognition-NPComplete-CriticalNonedgeSafePair-20270101/paper.pdf) | NP-completeness with a single critical nonedge encoding the decision problem. |
| [Atom versus simplicial-vertex reduction](Graph-Algorithms/BoddyDabrowskiPaulusma-AtomsVersusAvoidingSimplicialVertices-ExactSeparationMinimumVertexCliqueCover-20270101/paper.pdf) | Natural separation using minimum vertex clique cover and a hereditary class. |
| [Upper clique transversal](Graph-Algorithms/JaffkeDeLimaNikabadi-UpperCliqueTransversal-SimultaneousIntervalNumber-XPWeightedCounting-20270101/paper.pdf) | XP algorithm parameterized by simultaneous interval number and weighted counting; [formal sweep core](Graph-Algorithms/JaffkeDeLimaNikabadi-UpperCliqueTransversal-SimultaneousIntervalNumber-XPWeightedCounting-20270101/LeanExactSweepCompression/README.md). |
| [Balanceable graphs](Graph-Algorithms/CaroHansbergMontejano-AhanjidehMilanicServatius-BalanceableGraphs-MaximumDegreeFPT-ExactLargeSizeParityClassification-20270101/paper.pdf) | FPT maximum-degree theorem and large-size parity classification; [formal reserve correction](Graph-Algorithms/CaroHansbergMontejano-AhanjidehMilanicServatius-BalanceableGraphs-MaximumDegreeFPT-ExactLargeSizeParityClassification-20270101/LeanExactReserveCorrection/README.md). |

## Graph pebbling: exact algorithms and optimization

**Mechanism:** pass from legal moves to integral balance tables, cancel cycles, compress local stock and demand information into exact type capacities, and use regional saturation to preserve optimal prices.

| Result | Contribution |
| :--- | :--- |
| [Fixed-diameter planar pebbling](Graph-Theory/LewisCusackDion-Appozai-PlanarPebblingFixedDiameter-ExactFPTBoundedFlowCertificates-20270101/paper.pdf) | Resolves the 2014 Reachable complexity question in every fixed planar diameter, and gives solvability and bounded-genus algorithms. [Lean finite bounded-flow theorem](Graph-Theory/LewisCusackDion-Appozai-PlanarPebblingFixedDiameter-ExactFPTBoundedFlowCertificates-20270101/LeanBoundedFlowComplete/README.md). |
| [Arbitrary-demand twin-template pebbling](Graph-Theory/LewisCusackDion-Appozai-PebblingNeighborhoodDiversity-ExactSemilinearTwinTemplateAndCliqueWidthAlgorithms-20270101/paper.pdf) | Reachability FPT by neighborhood diversity alone, arbitrary binary stock and demand; bounded-width histogram algorithms. |
| [Rooted and bounded-support pebbling numbers](Graph-Theory/LewisCusackDion-Appozai-PebblingNumbers-ArbitraryBinaryDemandBoundedSupport-ExactJointSemilinearTwinCapacity-20270101/paper.pdf) | Exact universal-stock numbers by twin-type capacities and joint semilinearity; arbitrary binary demands with bounded support. |
| [Optimal t-pebbling](Graph-Theory/LewisCusackDion-Appozai-OptimalTPebbling-ArbitraryBinaryDemand-ExactParityThresholdFixedDimensionILP-20270102/paper.pdf) | Fixed-parameter optimal common-stock calculation for arbitrary binary t via exact parity thresholds and fixed-dimensional integer programming. |
| [Minimum-cost twin-template schedules](Graph-Theory/LewisCusackDion-Appozai-MinimumCostPebbling-FullSupportBinaryDemand-ExactTypePairTransportation-20270102/paper.pdf) | Exact optimum and compressed legal schedule, with arbitrary full-support binary stock and demand, rational type-pair prices and a directed twin template. |
| [Minimum-price directed weighted schedules](Graph-Theory/LewisCusackDion-Appozai-MinimumCostWeightedDirectedPebbling-AncestorSaturation-ExactBoundedWidthAlgorithms-20270102/paper.pdf) | Optimum-preserving ancestor saturation and exact bounded-width optimizer, without strong connectivity; FPT in genus, directed demand radius, total demand and numerical consumption/price-ratio parameters. |

The six papers form one program rather than six unrelated observations. General graph complexity, unrestricted graph-product inequalities and unrestricted heterogeneous price optimization are not settled by these results.

## Arithmetic probability and extremal number theory

**Mechanism:** exact arithmetic residue allocation, weighted prime-process limits and sharp deterministic inequalities. Distributional laws and unconditional worst-case questions are explicitly distinct.

| Result | Contribution |
| :--- | :--- |
| [Erdős–Hall separable integers (1978)](Number-Theory/ErdosHall-CambieVanDoorn-SeparableIntegers-FullDensityZeroConjecture-IsolatedPrimeSquarePartnerObstruction-20270101/paper.pdf) | Density-zero proof and [sharp logarithmic order](Number-Theory/ErdosHall-FordGreenKoukoulopoulos-SeparableIntegers-SharpLogLogOrder-QuantitativeIndependentBlockAmplification-20270101/paper.pdf). |
| [Erdős–Tenenbaum block Behrend boundary (1979/1996)](Number-Theory/ErdosTenenbaum-BlockBehrendSequences-FullCriticalBoundary-AllPowerLogarithmicGaps-OrderedLogPrimePairMoment-691-20270101/paper.pdf) | Complete critical power boundary for every gap exponent and logarithmic pair of width/gap exponents; [nonpositive gap powers and log-cell criterion](Number-Theory/ErdosTenenbaum-BlockBehrendSequences-CriticalBoundary-ShrinkingAndPolylogarithmicGaps-GeneralLogCellCriterion-691-20270101/paper.pdf). General Erdős #691 remains open. |
| [Erdős–Graham reciprocal-power partitions](Number-Theory/ErdosGrahamLarsen-ReciprocalPowersSignedZeroSums-ExactAllIntegerPowerTailThreshold-318-20270102/paper.pdf) | Sharp signed-zero-sum tail threshold for every integer power r≥2, extending Larsen’s solved square case and correcting Graham’s 1964 second-order constant. |
| [Erdős #676 (1979)](Number-Theory/ErdosHoweHuffmanKohlmeyerKruer-PrimeSquareRemainders-SharpFullFixedThresholdTailExponent-ExactMaximalRemainder-676-20270101/paper.pdf) | Complete fixed-threshold tail exponent including maximal normalized remainder; the earlier threshold-one theorem is credited. |
| [Erdős #684 (1979)](Number-Theory/ErdosLi-SmallPrimeBinomialParts-FunctionalGaussianLimit-ExactRecordMeanFirstPassage-684-20270101/paper.pdf) | Functional Gaussian fluctuations and record-mean first passage. |
| [Chalk–Moser coprime rectangle (1958)](Number-Theory/ErdosChalkMoser-CoprimeRectangle-CompleteWorstSecondCoordinateDensityProfile-ExactAttainableSpectrum-1958-20270101/paper.pdf) | Exact adversarial-coordinate attainable density profile for typical first coordinates, beyond the prior existence threshold. |
| [Chalk–Moser in all dimensions](Number-Theory/ErdosChalkMoser-PrimitiveLatticeBoxes-AllDimensions-ExactTypicalAdversarialDensityProfile-1958-20270101/paper.pdf) | Exact typical adversarial density spectrum and critical scale for primitive lattice boxes in every dimension. |
| [Erdős #461](Number-Theory/ErdosGraham-SmoothComponentsDistinctConsecutiveIntegers-ExactTypicalAllScaleBuchstabProfile-MultiplicityLaw-461-20270101/paper.pdf) | Exact typical all-scale distinct smooth-component and multiplicity laws; worst-case unrestricted question remains open. |
| [Erdős–Haight multiple packing (1975)](Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/paper.pdf) | Sharp measure and unique extremizer. [Formal uniqueness](Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/LeanCompleteUniqueness/README.md). |

## Sparse matrix inequalities and combinatorial spectral structure

**Mechanism:** convert the matrix problem into local degree penalties or a finite support-graph classification, then identify the exact equality blocks and formalize the structural equivalence.

| Result | Contribution |
| :--- | :--- |
| [Projective-plane determinant bound MI-37](Linear-Algebra/Tripodo-BruhnRautenbach-SparseBinaryDeterminants-ProjectivePlaneBound-AllDensities-ModifiedDegreeNormalization-MI37-20270101/paper.pdf) | Analytic proof for all integer densities r≥15; with Tripodo’s prior r=3–14 theorem, all integer densities ≥3. |
| [Determinant stability](Linear-Algebra/Tripodo-BruhnRautenbach-ProjectivePlaneDeterminants-ExactBlockStability-StrictExponentialGap-NoPlane-MI37-20270101/paper.pdf) | Identifies nearly extremal projective-plane incidence blocks for all densities r≥7, giving strict uniform exponential gaps where planes do not exist. |
| [Horn–Zhan PSD-block spectral classification](Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/paper.pdf) | Exact directed and Hermitian support classifications. [Full relaxed and strict support Lean equivalences](Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/LeanFullExactPDClassifications/README.md) and [rational strict-support witnesses](Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/LeanFullRationalWitnessClassifications/README.md). |

## Critical percolation intersection and marked continuum mass

**Mechanism:** critical arm separation, multiscale conditional exterior sampling and moment bounds. Uniform microscopic IIC comparison combines with an exterior-measurable approximation of the overlap mass; annealed moment tilting then yields decorated Palm laws.

| Result | Contribution |
| :--- | :--- |
| [Finite and mixed intersection tails](Probability/Kelvin-Asselah-Schapira-Triangular-Critical-Site-Percolation-Intersection-Tail-Exponent-5-43-Nineteen-Copies-20270101/README.md) | Sharp triangular-lattice tail exponents for 2–19 independent copies; pure-IIC phase companion separates 19 and 20. |
| [Marked continuum overlap](Probability/Kelvin-Asselah-Schapira-Triangular-Critical-Site-Percolation-Intersection-Tail-Exponent-5-43-Nineteen-Copies-20270101/Marked-Conditioned-Continuum-Overlap-Measure-Conformal-Covariance/README.md) | Conformal-covariant marked measure, with all fixed-order moments and precise connection conditioning. |
| [Tail, dimension and localization](Probability/Kelvin-Asselah-Schapira-Triangular-Critical-Site-Percolation-Intersection-Tail-Exponent-5-43-Nineteen-Copies-20270101/Marked-Continuum-Overlap-Sharp-Power-Exponential-Tails-Exact-Dimensionality-Microscopic-Localization/README.md) | Sharp mass tails, exact dimension and microscopic localization. |
| [Microscopic IIC law](Probability/Kelvin-Asselah-Schapira-Triangular-Critical-Site-Percolation-Intersection-Tail-Exponent-5-43-Nineteen-Copies-20270101/Marked-Microscopic-Product-IIC-Quantitative-Total-Variation-Summable-Overlap/README.md) | Quantitative joint product-IIC convergence at prescribed marks. |
| [Joint frozen exterior, mass and Palm](Probability/Kelvin-Asselah-Schapira-Triangular-Critical-Site-Percolation-Intersection-Tail-Exponent-5-43-Nineteen-Copies-20270101/Joint-Frozen-Exterior-Mass-Annealed-Multi-Palm/README.md) | Conditional data uniform over compatible exteriors; joint mass and ordered all-fixed-order annealed sampled locations with independent IIC decorations. |

The contour factorization, ordinary typical-point IIC and one-root coupling are established earlier work. The macroscopic conclusions concern the specific overlap mass, 2–19 copies, not arbitrary geometry or quenched mass normalization. Conditional 3D results are separate; they do not establish general 3D critical exponents.

## Anisotropic fluid relaxation and nonlinear scattering

**Mechanism:** quantitative mean-free hypocoercive relaxation and time-integrable Reynolds stress, followed by linearly decoupled Fourier pairs and finite-dimensional degree arguments.

| Result | Contribution |
| :--- | :--- |
| [Sharp small-data Boussinesq decay](PDE/Kelvin-Gao-Wu-Zheng-Anisotropic-Boussinesq-Torus-Sharp-Nonlinear-Shear-Scattering-20270102/README.md) | Sharp L² and H^s rates, convergence to a fixed shear and explicit flat witnesses in the doubly periodic anisotropic system. |
| [Nonlinear quadratic response and finite shear synthesis](PDE/Kelvin-Gao-Wu-Zheng-Anisotropic-Boussinesq-Torus-Sharp-Nonlinear-Shear-Scattering-20270102/Quadratic-Scattering-Finite-Fourier-Shear-Synthesis/README.md) | Exact finite Fourier projected targets from zero horizontal mean with sharp square-root initial norm cost and controlled off-target L² error. |

No actuator forcing, general infinite-dimensional target, finite-time controllability, full Navier–Stokes regularity or practical pumping-performance claim.

## Central-fiber trace closure and normalization

**Mechanism:** retain the integral or trace-closed center hypotheses explicitly. The central polynomial can collapse under specialization; branch degrees and local ranks then separate. [Degree-two counterexamples](Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/README.md) and [weighted normalization lifts](Algebra/Kelvin-Ait-Mohamed-Arbitrary-Differential-Ore-Extensions-Azumaya-Rank-Nonnormal-Semisimple-Central-Fibers-20270102/Exact-Normalization-Weighted-Branches-Actual-Simple-Module-Lifts/README.md) give concrete correction and replacement structure. Braun's exact original trace condition and existing weighted bounds are credited.

## Continuum multicopy percolation tangents

**Mechanism:** uniform discrete total-variation coupling, distant-leaf cancellation from marked MST bounds, moment tightness, and frozen-exterior circuit reconstruction combine to construct actual continuum laws. [Mass and inversion](Probability/Kelvin-Asselah-Schapira-Triangular-Critical-Site-Percolation-Intersection-Tail-Exponent-5-43-Nineteen-Copies-20270101/Continuum-Product-IIC-Overlap-Mass-Mobius-Inversion-Radial-Mixing-Joint-Palm-Tangents/README.md) passes through finite-mark Möbius covariance, a controlled missing image point, and annealed sampling. This is not geometric-loop inversion.


## Reproducibility

Each contribution links to its mathematical statement, hypotheses, close prior work and proof. Where formal source exists, the links identify the actual theorem or component checked. Keep method-dependent lemmas reusable and extend them across a coherent body of results; preserve failed approaches with precise counterexamples rather than treating them as proofs of the target conjecture.
