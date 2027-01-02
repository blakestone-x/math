# Math research by Blake Stone

Proofs, counterexamples and Lean formalizations for questions posed in the mathematical literature, grouped by field.

**Status:** these are AI-assisted preprints and have not been peer reviewed. Each paper states its assumptions and the prior work it builds on. **Lean** marks a formalization and links to exactly what it covers, which may be only part of the paper.

**Jump to:** [Start here](#start-here) · [Quick to check](#quick-to-check) · [Results by field](#results-by-field) · [Connected series](#connected-series) · [Browse by subject](#browse-by-subject) · [Corrections and citation](#corrections-and-citation)

## Start here

- **Braun trace-ring profiles and central fibers** (1985; correction to Brown–Yakimov 2018). The original trace-closed additivity theorem is valid. The later unrestricted cardinality bound fails; we give exact admissible profiles, sharp full-fiber minima, complete square-zero central-fiber and arithmetic trace-profile classifications, and sharp radical-depth criteria. [Research program and proof map](Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/PROGRAM-OVERVIEW.md). [Correction](Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/paper.pdf) · [Sharp minimum](Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Exact-Sharp-Peirce-Minimum-Full-Fiber-Dimension-All-Trace-Profiles/paper.pdf) · [Characteristic threshold](Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Normal-Center-Exact-Fixed-Profile-Loewy-Boundedness-Characteristic-Threshold/paper.pdf) [Universal transfer](Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Universal-Split-Order-Domain-Transfer-Exact-Central-Fibers-And-Trace-Profiles/paper.pdf) · [Sharp finite Loewy maximum](Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Normal-Center-Sharp-Bounded-Loewy-Maximum-Nagata-Higman-Sum/paper.pdf)
- **Modular center–Poisson-center conjecture.** In arbitrary dimension, nilpotency class strictly below the characteristic gives a canonical power-center-relative isomorphism; an independent explicit proof works for actual reduced centers over arbitrary commutative base changes. At the characteristic boundary, the unrestricted conjecture fails. [Strict-class proof](Algebra/Kelvin-Braun-Duflo-Conjecture-Characteristic-Two-Boundary-Nonisomorphism-Fitting-Ideals-20270102/All-Nilpotent-Strict-Class-Below-Characteristic-Canonical-Center-Isomorphism/paper.pdf) · [Explicit reduced-center proof](Algebra/Kelvin-Braun-Duflo-Conjecture-Characteristic-Two-Boundary-Nonisomorphism-Fitting-Ideals-20270102/Explicit-Modular-Symmetrization-And-All-Reduced-Center-Base-Change/paper.pdf) · [Counterexamples](Algebra/Kelvin-Braun-Duflo-Conjecture-Characteristic-Two-Boundary-Nonisomorphism-Fitting-Ideals-20270102/README.md)
- **Helffer–Robert–Wang spectral conjecture** (2003). For every positive-elliptic polynomial P, the pencil −Δ + (P(x) − λ)² has infinitely many eigenvalues in every odd dimension d ≥ 3, with the exact order of growth. Even dimensions were already known. The proof averages a regularized log-determinant along the real axis. [Paper](Mathematical-Physics/HelfferRobertWang-AboudRobert-PositiveEllipticPolynomialPencil-OddDimensions-FullNonlinearEigenvalueCountingOrder-20270102/paper.pdf)
- **Faifman's coupled functional Santaló conjectures** (2021). Both are false in every dimension n ≥ 2. The paper finds the exact coupling at which the Gaussian stops being a local maximum. The even and unconditional cases are not affected. [Paper](Geometry/Faifman-CoupledFunctionalSantalo-FullNonsymmetricCounterexamples-ExactGaussianInstabilityThreshold-20270102/paper.pdf)
- **Danzer–Grünbaum–Klee contraction problem** (1963). No finite Helly number exists for continuous contractions in any dimension d ≥ 2. [Paper](Geometry/DanzerGrunbaumKlee-ContinuousContractionHelly-InfiniteAllDimensions-OrientationObstruction-20270101/paper.pdf) · [Lean (planar case)](Geometry/DanzerGrunbaumKlee-ContinuousContractionHelly-InfiniteAllDimensions-OrientationObstruction-20270101/LeanCompletePlanar/README.md)
- **Erdős–Hall separable integers** (1978). Separable integers have density zero. [Paper](Number-Theory/ErdosHall-CambieVanDoorn-SeparableIntegers-FullDensityZeroConjecture-IsolatedPrimeSquarePartnerObstruction-20270101/paper.pdf)
- **Planar clique-graph recognition** (Alcón–Faria–de Figueiredo–Gutierrez, 2009). Recognition takes polynomial time on all planar graphs and is fixed-parameter tractable in Euler genus. [Paper](Graph-Theory/AlconFariaFigueiredoGutierrez-RobertsSpencer-PlanarCliqueGraphRecognition-PolynomialAllPlanar-BoundedGenusFPT-TriangleClusterDecomposition-20270101/paper.pdf)

## Quick to check

Short statements with an explicit example or a one-line inequality.

- **Freyer–Henk lattice-point dilation** (2021). For centered integer dilation of origin-symmetric convex bodies, the conjectured factor (2m−1)^n is false; the sharp factor is (2m)^n−2^n+1. A rational hexagon gives 13 rather than the predicted 9. [Paper](Geometry/FreyerHenk-LatticePointDilation-ExactSharpIntegerMapAndTranslation-GenericVoronoi-20270102/paper.pdf) · [Lean (planar example)](Geometry/FreyerHenk-LatticePointDilation-ExactSharpIntegerMapAndTranslation-GenericVoronoi-20270102/LeanSharpPlanarHexagon/README.md) · [Lean (full sharp theorem)](Geometry/FreyerHenk-LatticePointDilation-ExactSharpIntegerMapAndTranslation-GenericVoronoi-20270102/LeanSharpAttainment/README.md)
- **Erdős–Haight multiple packing** (1975). Can a set in (1, ∞) containing at most one integer multiple of each x > 1 have measure above 3/2? Yes. The sharp value is 1141/720, attained by an explicit union of five intervals. [Paper](Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/paper.pdf) · [Lean (uniqueness)](Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/LeanCompleteUniqueness/README.md)
- **Permanents of PSD contractions** (Ebrahimnejad–Nagda–Oveis Gharan). If 0 ⪯ A ⪯ I, then per(A) ≤ 2^(−tr(I−A)). The constant is optimal and all equality cases are listed. [Paper](Linear-Algebra/EbrahimnejadNagdaOveisGharan-Kripner-PermanentTraceDeficit-ExactLogTwoConstant-EqualityClassification-MI54-20270101/paper.pdf)
- **Kuramoto synchronization** (Wu–Brandes). Adding a universal vertex can destroy global synchronization. The counterexample is an explicit 49-vertex interval graph. [Paper](Graph-Theory/WuBrandes-Kuramoto-UniversalVertexClosure-Counterexample-IntervalGraphs-20270101/paper.pdf)
- **Independence-model fitting** (Boege–Petrović–Sturmfels, 2022). Conjecture 20 is false: strictly positive data can have exponentially many real critical points. [Paper](Algebraic-Statistics/BoegePetrovicSturmfels-Gesmundo-AffineIndependenceFitting-Conjecture20-Counterexamples-ExactExponentialCriticalCounts-20270101/paper.pdf)

## Results by field

### Convex and discrete geometry

- **Ball’s Santaló-type fourth moment.** Sharp joint fourth-moment inequality for even polar pairs and sharp total ℓ4 sensitivity n(n+2)/3, with exact equality cases. The original second moment was previously known. [Paper](Geometry/Ball-L4SharpSensitivity-ExactJointFourthMoment-FunctionalPolarDuality-20270102/paper.pdf)

- **Symplectically self-polar bodies** (Berezovik–Bialy, 2026). A convex Cayley normal form answers three outer-billiard questions: the C¹ converse, nonellipsoidal analytic examples and the topological sphere property without smoothness. [Paper](Geometry/BerezovikBialy-SymplecticSelfPolarConvexBodies-CayleyNormalForm-AnalyticDensity-C1OuterBilliards-20270102/paper.pdf)
- **Gardner's X-ray question** (2013). In dimension 3 and above, no finite set of hyperplane X-rays determines every convex body. [Paper](Geometry/Gardner-FiniteHyperplaneXRays-NegativeAllDimensions-ConvexQuadraticSwitchingShearedCaps-20270101/paper.pdf) · [Discrete version](Geometry/GardnerGritzmann-DiscreteTomography-FiniteHigherDimensionalXRays-NegativeConvexLatticeSwitching-20270101/paper.pdf)
- **Sections of affine bodies of revolution** (Bor–Hernández-Lamoneda–Jiménez de Santiago–Montejano, 2021). If every central hyperplane section of a convex body in dimension n ≥ 4 is a body of affine revolution, so is the body. [Paper](Geometry/BorMontejanoZawalski-AffineRevolutionSections-FullConvexNonsymmetricAllDimensions-20270101/paper.pdf)
- **Soltan’s convex-solid homothety problems** (2022–2024). F-simplices are exactly the polyhedra with at most d+1 facets; countable self-intersection classes already imply this classification. The sharp finite projection-family threshold is m+1. [F-simplices](Geometry/Soltan-FSimplices-CompleteFacetClassification-ThreeClassTheorem-AllConvexCones-20270102/paper.pdf) · [Countable case](Geometry/Soltan-CountableSelfIntersections-FullConvexSolidClassification-LocalConeBridge-20270102/paper.pdf) · [Projection families](Geometry/Soltan-HomotheticProjectionFamilies-FullNegative-SharpFamilyThreshold-20270102/paper.pdf)
- **Kobayashi's Fourier-zero problem** (1986). For convex polytopes, the complex zero set of the Fourier transform determines the polytope up to translation. [Paper](Geometry/Kobayashi-ComplexFourierZeroSet-AllConvexPolytopes-RittNewtonSquarefreeness-MinkowskiDivisibility-20270101/paper.pdf)
- **Graph approximation of Euclidean space** (Burago–Ivanov, 2012). A uniform bounded-degree graph lies at finite Gromov–Hausdorff distance from R³. [Paper](Geometry/BuragoIvanov-UniformGraphApproximation-EuclideanThreeSpace-CurvedKinkDiscrepancy-20270101/paper.pdf)
- **Stability for Petty's projection-volume inequality** (following Chen et al. and OpenAI, 2026). Sharp rates at which a near-minimizer must approach an ellipsoid. Uses the 2026 equality theorems as input. [Paper](Geometry/PettyOAI088-NonpolarProjectionVolume-SharpAffineIsoperimetricStability-AllDimensions-20270102/paper.pdf)

### Analysis, PDE and mathematical physics

- **Linear bosonic channel comparison** (Caruso–Giovannetti–Holevo). Exact pure-target postprocessing order for invertible equal-mode gains at every source, target and relative defect rank; globally unique comparator even with non-Gaussian characteristic zero sets. [Paper](Mathematical-Physics/Holevo-DammeierWerner-Cuesta-GeneralInvertibleLinearBosonicChannels-IntrinsicPureNoise-CompletePostprocessingOrder-AllDefectRanks-GlobalUniqueness-20270102/paper.pdf)
- **Hansmann's Cauchy-transform conjecture** (2013). Proved, along with the trace-class endpoint of the spectral variation bound for every rank-one perturbation. [Paper](Mathematical-Physics/Hansmann-Kato-ArbitraryRankOnePerturbations-TraceClassSpectralVariationEndpoint-WhitneyRationalPairing-FullCauchyConjecture-20270102/paper.pdf)
- **Semiclassical resolvent growth** (Hitrik, 2015). The exp(O(h⁻ⁿ)) upper bound is sharp in every dimension, shown by one fixed analytic symbol. [Paper](Mathematical-Physics/HitrikSjostrandViola-SemiclassicalResolvent-ExactSharpDimensionExponent-FixedAnalyticIsospectralOscillatorSymbol-20270101/paper.pdf)
- **Control of the singular Grushin equation** (Morancey, 2015; Lissy–Lourme, 2026). Exact null-control times from a strip on one side of an interior singularity. In the critical case the condition is T > a²/(4(1−ν)). [Part I](Analysis/Morancey-LissyLourme-Vanlaere-TransmittingSingularGrushin-ExactOneSidedStripNullControlPhase-20270102/critical-paper.pdf) · [Part II](Analysis/Morancey-LissyLourme-Vanlaere-TransmittingSingularGrushin-ExactOneSidedStripNullControlPhase-20270102/subcritical-paper.pdf)
- **Delayed heat-source identification** (Kian–Liu–Yamamoto). Uniqueness can fail for the heat equation when observation starts after time zero. [Paper](Analysis/KianLiuYamamoto-DelayedHeatInverseSource-OpenQuestion-ExactSmoothPositiveTemporalCounterexamples-20270101/paper.pdf)
- **Quantum ping-pong** (Soffer, 2024). A nonnegative time-dependent potential can support a localized state even though no frozen Hamiltonian has a bound state. [Paper](Mathematical-Physics/Soffer-Liu-QuantumPingPong-PositiveTimeDependentPotential-NoFrozenBoundStates-ExactLocalizedSolution-AllDimensionsCoulombTail-20270101/paper.pdf)

### Number theory

- **Binomial and multinomial divisibility, Erdős #728 extension** (Sothanaphan–Pomerance). The sharp typical first-failure scale for r independent summands is exp(√(log(r!) log T)); the same constant governs prescribed gaps. [Paper](Number-Theory/ErdosGrahamRuzsaStraus-Li-Pomerance-MultinomialDivisibility-AllFixedArity-SharpLogFactorialThreshold-20270102/paper.pdf)
- **Cyclic survival of binary gap patterns** (Logvinovich–Perez, v2.3). With at least one odd gap, 21 of 127 seven-gap patterns survive every rotation modulo 3. The limiting fraction is 1/6. [Paper](Number-Theory/Cyclic-Survival-20270101/Cyclic-Survival.pdf) · [Lean (scope and checks)](Number-Theory/Cyclic-Survival-20270101/README.md#lean-verification)
- **Signed sums of reciprocal powers** (Erdős–Graham). Exact criterion for every integer power r ≥ 2 and every starting point M. Extends Larsen's solution of the square case. [Paper](Number-Theory/ErdosGrahamLarsen-ReciprocalPowersSignedZeroSums-ExactAllIntegerPowerTailThreshold-318-20270102/paper.pdf)
- **Prime-square remainders, Erdős #676** (1979). Sharp frequency of large normalized remainders, including the maximal value 3/2. [Paper](Number-Theory/ErdosHoweHuffmanKohlmeyerKruer-PrimeSquareRemainders-SharpFullFixedThresholdTailExponent-ExactMaximalRemainder-676-20270101/paper.pdf)
- **Beatty quotients** (Kátai–Phong, 2015). Proves two conjectures: Beatty quotients generate all positive rationals, and the matching rigidity statement for additive functions. [Paper](Number-Theory/KataiPhong-BeattyRationalRatio-Complete2015GroupAndAdditiveConjectures-20270101/paper.pdf)

### Combinatorics and graph theory

- **Degree-constrained spanning trees.** Arbitrary independent-vertex degree lists have three different sharp tractability thresholds: graph degree 2 for exact counting, 3 for feasibility and optimization, and 4 for parity. At the next degree each becomes hard. [Paper](Graph-Theory/CameronBerman-BojikianFirbasGanianHoangSzilagyi-HuntMarathe-IndependentDegreeSpanningTreeTripleThreshold-ExactCountOptimizationParity-20270102/paper.pdf)
- **Tree spectral deletion flags.** Almost all trees have exponentially many nonisomorphic mates sharing every degree-diagonal pencil on vertex-deleted cards, even for a slowly growing number of deletions. [Paper](Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/paper.pdf)

- **Cut-rank and matroid-connectivity bisection** (Oum–Sokołowski, 2026). Explicit hardness even at degeneracy two; FPT with bounded maximum degree or bounded input rank-width. [Hardness](Graph-Theory/OumSokolowski-BojanczykPilipczuk-CutRankMinimumBisection-W1Hard-ConnectedBipartiteSubdivisionGuards-20270102/paper.pdf) · [Degree](Graph-Theory/OumSokolowski-CyganLokshtanovPilipczuk-CutRankBisection-BoundedDegreeFixedParameterAlgorithm-20270102/paper.pdf) · [Rank-width](Graph-Theory/OumSokolowski-CutRankBisection-RankWidthExactDistribution-SymplecticPortCompression-20270102/paper.pdf)
- **Spectral determination of regular cographs** (Allem–Chen–Tura; Wang–Huang). The least cospectral order is exactly 48; exponential families share eight matrix spectra even in joint vertex-deletion flags of any fixed order (all eight for connected cards). [Minimum and certificates](Graph-Theory/AllemChenTura-WangHuang-MannaMandalTura-RegularCographSpectralDetermination-Negative-SimultaneousEightMatrixExponentialMateFibers-20270102/MinimumOrder48/paper.pdf) · [Deletion flags](Graph-Theory/LvWangWangZhang-WangHuang-Prouhet-CographSimultaneousEightMatrixDeletionFlags-AllOrders-ExponentialMateFibers-20270102/paper.pdf)
- **Tutte polynomial of split graphs** (building on Jaeger–Vertigan–Welsh). Complete exact complexity dichotomy at every fixed complex point in the symbolic field model, with bounded independent-side degree in hard instances. [Paper](Graph-Theory/MannensNederlofJaegerVertiganWelsh-SplitGraphTuttePolynomial-AllFixedAlgebraicComplexPoints-AnchorProjectionTwoSpinTransfer-20270102/paper.pdf)
- **Random loops** (Cameron–Kantor, 1993). The multiplication group of almost every finite loop is the full symmetric group, with sharp exponential failure rates. [Paper](Combinatorics/CameronKantor-GreenhillKwan-RandomLoops-FullMultiplicationGroupConjecture-SharpParityFailureRates-20270101/paper.pdf)
- **Random subset sums** (Erdős–Hall, 1978). Their proposed necessary condition for a Poisson limit is false. The paper gives the exact condition for all finite abelian groups. [Paper](Combinatorics/MaTangKoide-ErdosHall-RandomSubsetSums-ExactPoissonPhaseAllFiniteAbelianGroups-CompleteBinaryResidualLaw-20270101/paper.pdf)

### Probability

- **Alabama paradox** (Janson–Linusson). The probability that some state loses a seat is at most 1 − 2/e, proved by a stronger Poisson comparison. [Paper](Probability/JansonLinusson-AlabamaParadox-SharpPoissonStochasticDomination-AllSeatIncrements-20270101/paper.pdf)
- **Brownian polymers in a Poisson medium** (Comets–Yoshida, 2013). Proves Conjecture 3.3.2 on the strict free-energy gap, in every dimension. [Paper](Probability/CometsYoshida-PoissonianPolymer-Conjecture3-3-2-FullStrictFreeEnergyDerivativeGap-20270101/paper.pdf)
- **Planar edge-reinforced random walk** (Basu–Dhar–Kozma–Velusamy, 2026). Exponential localization at every initial weight. [Paper](Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.pdf)

### Linear algebra and numerical analysis

- **Sra’s q-Gindikin conjecture** (Conjecture 6.1, Part II). The full continuous matrix Laplace region in every dimension follows from shifted factorial-Schur positivity and a Haar-orbit limit. [Paper](Linear-Algebra/Sra-MacdonaldQGindikin-CompleteMatrixLaplaceRegion-ShiftedInterlacingFactorialSchur-HaarOrbitLimit-20270102/paper.pdf) · [Lean (finite positivity)](Linear-Algebra/Sra-MacdonaldQGindikin-CompleteMatrixLaplaceRegion-ShiftedInterlacingFactorialSchur-HaarOrbitLimit-20270102/LeanDirectBranching/README.md) · [Lean (scalar limit)](Linear-Algebra/Sra-MacdonaldQGindikin-CompleteMatrixLaplaceRegion-ShiftedInterlacingFactorialSchur-HaarOrbitLimit-20270102/LeanOrbitScalars/README.md)

- **Sparse binary determinants** (Bruhn–Rautenbach). The projective-plane bound holds at every integer density r ≥ 15. Tripodo had proved 3 ≤ r ≤ 14. [Paper](Linear-Algebra/Tripodo-BruhnRautenbach-SparseBinaryDeterminants-ProjectivePlaneBound-AllDensities-ModifiedDegreeNormalization-MI37-20270101/paper.pdf)
- **Perron property for PSD block matrices** (Horn, 1988). Exact classification of the block patterns that force the spectral radius to be an eigenvalue. [Paper](Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/paper.pdf) · [Lean](Linear-Algebra/HornZhan-BlockPositiveSemidefinite-PerronSpectralRadius-ExactUniversalDirectedAndHermitianPatternClassification-20270101/LeanFullExactPDClassifications/README.md)
- **Three-slice tensor decomposition** (Koiran, 2025). Deterministic polynomial-time exact decomposition for generic n × n × 3 tensors up to rank ⌊6n/5⌋. [Paper](Numerical-Analysis/Koiran-ThreeSliceOvercompleteTensorDecomposition-DeterministicPolynomialTime-KoszulKernelIncidence-20270101/paper.pdf)

### Theoretical computer science

- **Inverse Kostka numbers** (Pak). Computing them is #P-hard and testing for zero is C₌P-complete, even with unary input. [Paper](Algebraic-Combinatorics/Pak-InverseKostka-UnaryGapPComplete-ZeroTest-GraphPolynomialBlocks-20261231/paper.pdf) · [Lean (permanent reduction)](Algebraic-Combinatorics/Pak-InverseKostka-UnaryGapPComplete-ZeroTest-GraphPolynomialBlocks-20261231/LeanIntegerPermanent/README.md)
- **Counter-check automata** (Della Monica–Montanari–Sala, 2017). They are strictly more expressive than ωT-regular expressions. [Paper](Theoretical-Computer-Science/DellaMonicaMontanariSala-CounterCheckAutomata-StrictlyMoreExpressiveThanOmegaT-20270101/paper.pdf)
- **Extending partial permutations** (Cameron, 2004). Solvable by linear algebra with at most two missing points, NP-complete with three. [Paper](Theoretical-Computer-Science/CameronBridsonWilton-PartialPermutationExtension-FixedSetExactNPCompleteness-ThreePointThreshold-20270101/paper.pdf)
- **Saturated sorting networks** (Bundala et al.). Proves the two-layer antichain conjecture. [Paper](Theoretical-Computer-Science/BundalaCodishCruzFilipe-SchneiderKampZavodny-SaturatedSortingNetworks-FullImplicationAntichainConjecture-20261231/paper.pdf) · [Lean](Theoretical-Computer-Science/BundalaCodishCruzFilipe-SchneiderKampZavodny-SaturatedSortingNetworks-FullImplicationAntichainConjecture-20261231/LeanFullReconstruction/README.md)

### Algebra

- **Projective form of Wilde's conjecture** (Malle–Navarro–Tiep). If Tr ρ(g) ≠ 0 for an irreducible projective representation ρ of a finite group G, then o(g) · dim ρ divides |G|. [Paper](Group-Theory/Kelvin-Wilde-Projective-Character-Malle-Navarro-Tiep-Strong-Relative-Order-Divisibility-20270101/paper.pdf)
- **Hyperbolic ternary quartics** (Bernardi–Blekherman–Ottaviani). Catalecticant signature (5, 1) cannot occur. [Paper](Algebraic-Geometry/Kelvin-Bernardi-Blekherman-Ottaviani-Hyperbolic-Quartic-Signature-Nonexistence-Catalecticant-Inertia-20261231/paper.pdf)

## Connected series

**Independent projects:** [Erdős #604](Geometry/Dewar-Frankl-Generalised-Erdos-Distance-Bridge-Obstruction-20261228/README.md), proposed sharp pinned-distance bounds in structured settings; the unrestricted sharp bound remains open. [Chermak–Delgado five questions](Group-Theory/Chermak-Delgado-Equality-20261231/submission/five-questions.pdf), a universal divisor bound with one exception and the exact nonabelian deficit spectrum.

Groups of papers that share a method, with their open directions, are described in [Research programs](RESEARCH-PROGRAMS.md):

- Tomography and nonuniqueness
- Affine symmetry from sections and projections
- Inverse spectral problems and embedded eigenvalues
- Graph recognition and exact algorithms
- Graph pebbling
- Divisors, sieves and arithmetic probability
- Sparse matrix inequalities
- Critical percolation
- Anisotropic fluid relaxation

## Browse by subject

Each folder holds one directory per paper, with the source question in the directory name.

| MSC 2020 | Folders |
| :--- | :--- |
| 05 Combinatorics and graphs | [Combinatorics](Combinatorics/) · [Graph Theory](Graph-Theory/) · [Graph Coloring](Graph-Coloring/) · [Graph Algorithms](Graph-Algorithms/) · [Algebraic Combinatorics](Algebraic-Combinatorics/) · [Discrete Mathematics](Discrete-Mathematics/) · [Matroid Theory](Matroid-Theory/) · [Additive Combinatorics](Additive-Combinatorics/) · [Chromatic Polynomials](Chromatic-Polynomials/) |
| 11 Number theory | [Number Theory](Number-Theory/) · [Arithmetic Dynamics](Arithmetic-Dynamics/) |
| 13–20 Algebra, algebraic geometry, groups | [Algebra](Algebra/) · [Algebraic Geometry](Algebraic-Geometry/) · [Representation Theory](Representation-Theory/) · [Group Theory](Group-Theory/) |
| 15, 65 Linear algebra and numerics | [Linear Algebra](Linear-Algebra/) · [Numerical Linear Algebra](Numerical-Linear-Algebra/) · [Numerical Analysis](Numerical-Analysis/) |
| 35, 37, 93 PDE, dynamics, control | [PDE](PDE/) · [Differential Equations](Differential-Equations/) · [Dynamical Systems](Dynamical-Systems/) · [Control Theory](Control-Theory/) |
| 28–47 Analysis and operators | [Analysis](Analysis/) · [Functional Analysis](Functional-Analysis/) · [Harmonic Analysis](Harmonic-Analysis/) · [Complex Analysis](Complex-Analysis/) · [Operator Algebras](Operator-Algebras/) · [Spectral Theory](Spectral-Theory/) · [Fractal Geometry](Fractal-Geometry/) |
| 51–57 Geometry and topology | [Geometry](Geometry/) · [Convex Geometry](Convex-Geometry/) · [Discrete Geometry](Discrete-Geometry/) · [Metric Geometry](Metric-Geometry/) · [Differential Geometry](Differential-Geometry/) · [Topology](Topology/) |
| 60, 62 Probability and statistics | [Probability](Probability/) · [Random Matrix Theory](Random-Matrix-Theory/) · [Statistics](Statistics/) · [Algebraic Statistics](Algebraic-Statistics/) · [Optimal Transport](Optimal-Transport/) |
| 68, 94 Computer science, information, coding | [Theoretical Computer Science](Theoretical-Computer-Science/) · [Computer Science](Computer-Science/) · [Complexity Theory](Complexity-Theory/) · [Information Theory](Information-Theory/) · [Coding Theory](Coding-Theory/) |
| 81, 82 Mathematical physics | [Mathematical Physics](Mathematical-Physics/) · [Quantum Information](Quantum-Information/) |
| 90, 91 Optimization and games | [Optimization](Optimization/) · [Game Theory](Game-Theory/) · [Combinatorial Games](Combinatorial-Games/) |

Folders named `A000000`-style are notes on individual [OEIS](https://oeis.org) sequences. See the [latest selected research](RESEARCH-HIGHLIGHTS-2027-01-02.md), the [full catalog](RESEARCH-CATALOG.md), the [release index](RELEASE-INDEX.md), or [research output over time](RESEARCH-PROGRESS.md). To rerun Lean builds and computations, see the [reproduction guide](REPRODUCIBILITY.md).

## Corrections and citation

Found an error, or earlier work that should be credited? Please [open an issue](https://github.com/blakestone-x/math/issues) with the paper and the step or reference.

To cite a result, cite the individual paper and the commit you read, along with the original source of the question. Citation metadata is in [CITATION.cff](CITATION.cff). The license is [Apache 2.0](LICENSE).

<!-- Maintainers and agents: this page is a short, selected guide. Put dated batches, audit notes and new releases in RESEARCH-HIGHLIGHTS-*.md or RELEASE-INDEX.md. To feature a result here, add one entry under its field and remove a weaker one. -->
