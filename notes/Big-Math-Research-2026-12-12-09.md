# Big Math Research checkpoint 09

**12 December 2026 · six independently reviewed proof proposals · external review pending**

This run records four complete answers in their stated scope and two quantitative partial theorems. Every package contains editable source and exact checks. Separate GPT-6.3 Astra/xhigh referees rebuilt the computations and challenged the infinite arguments. Two draft defects were found and corrected before publication: a provisional carry bound in the eighth greedy term and a missing term in the tree local-move identity.

## The eventual eighth greedy term

For every (h\ge15{,}000), the [eventual formula](../Greedy-Bh/eighth/tail/README.md) gives a degree-seven quasipolynomial for (gamma_8(h)) with least period 600. Its step signs have least period 300. A decrease occurs precisely when

- (h\bmod30\in\{0,4,10,14,20\}), or
- (h\bmod300\in\{23,58,73,88,103,109,173,208,223,238,253\}).

Thus the eventual density of decreases is (61/300). All 600 polynomials, 3,344,251 coverage boxes, 559,948 carry choices and two distant finite periods replay exactly. The referee found an early unjustified provisional-coordinate bound. The corrected proof derives a uniform carry bound before widening the search, and a separate sign-splitting verifier obtains the stronger bound 19. The last exceptional order below 15,000 remains unknown.

## First tree outside the path and unit-arm tripods

For every (n\ge21), the unique total-transmission-irregularity maximizer outside the path and unit-arm tripods is [a path on (n-2) vertices with two leaves at the same center](../Tree-transmission/outside/README.md). Its arms are

[
1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil.
]

The cutoff is sharp and all smaller orders are tabulated. The proof supplies an exact rank formula and a simultaneous tail gap for all diameter-at-most-(n-4) trees. Two recurrences reproduce 3,071 finite tail bounds, a direct census covers 32,508 trees through order 16, and 109,234 diameter-(n-3) placements were checked.

The referee caught a missing (tU/2) term in equation (6). The corrected coefficient is (a-(2t-1)/2-\chi); both sign cases remain strict, and independent rerooting checks confirm the repaired identity. Determining every later tie with a unit-arm tripod remains open.

## A369303 has no fixed-point density

Let (A(N)) count fixed indices of Shannon's sequence A369303 through (N). The [new theorem](../A369303/density/README.md) proves

[
\frac1{81}\le\liminf\frac{A(N)}N\le\frac1{36},qquad
\frac19\le\limsup\frac{A(N)}N\le\frac29,
]

so the natural density does not exist and the oscillation is at least (8/81). The proof classifies each sufficiently large decimal block as having a sparse or dense leading-8 block and proves that leading digits 1 through 7 are sparse. It applies to any fixed finite list of at least two distinct positive seeds. The leading-8 choice for Shannon's seeds remains open. A relaxed 7,745-state search and an independently encoded 9,207-state audit verify the finite transition obstruction without substituting for the asymptotic proof.

## A rational finitely based class with a transcendental limit

The [five-cell permutation class](../Derangement-limits/transcendental/README.md) is proper, has exactly 92 basis elements of length six and has a rational ordinary generating function. Its limiting derangement proportion is

[
\frac{243}{400}+\frac{3\arcsin(1/3)}{200\pi},
]

which is transcendental; the derangement generating function is transcendental as well. This answers the project's finite-basis rational-series refinement of Vatter's attainable-limit question. A 2,622-state transfer certificate proves the counting series, a 681-state automaton proves the basis claim, and an independent census reaches length 13. Vatter's general convergence classification and D-finiteness of the derangement series remain open.

## Erdős #614: a sublinear saving

For (g(n)=\binom n2-f(n,13)), the [new incidence theorem](../Erdos-614-fifteen-vertices/incidence-saving/README.md) gives

[
g(n)\le(n/2)^{6/5}+\frac{11}{20}n
-\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
]

A quadrilateral-free incidence graph controls simultaneous heavy path multiplicities across ten-cycles. The negative term dominates the former (O(n^{4/5})) remainder. The limsup linear-coefficient interval remains ([2/5,11/20]); this is not the exact coefficient or a solution for general (k).

## Shankar 9.3: cutoff reduced by 104 orders of magnitude

The [paired-mark transport theorem](../Shankar-lattice-words/log-concavity/paired-marks/README.md) proves strict log-concavity of (Q_j/\binom Dj) whenever (kp(1-p)\ge360{,}000). Combined with the previous edge bands, every row is covered for

[
k\ge41\cdot10^{18},
]

improving the previous sufficient cutoff (10^{124}). Conjecture 9.3 remains open in the explicit finite gap. The independent audit checked 190,662 feasible transport moves and all missing-parent cases.

## Strongest next questions

1. Determine the last exceptional order before the eventual (gamma_8) formula.
2. Decide the leading-8 alternative and exact cluster interval for A369303.
3. Classify every unit-arm tie with the centered double-leaf tree.
4. Improve the (11/20) linear coefficient in Erdős #614.
5. Close Shankar 9.3's remaining finite gap and decide D-finiteness of the new derangement series.

No external submission or correspondence was made in this run.
