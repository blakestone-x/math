# Lean formalization: complete finite Green 95 estimates

Parent manuscript: [immutable source](https://github.com/blakestone-x/math/tree/9ef903a9cfd503838c22b24d613e506162518cfb/Number-Theory/Zakharov-CillerueloLucaBaxter-Green95-TwoPalindromeSums-SharpSquareRootLogarithmicOrder-20270101).

This package establishes the complete finite combinatorial and probabilistic proof mechanisms for the sharp two-palindrome sum order. All digit sequences are exact positive base-g palindromes and all sumset cardinalities refer to actual finite sets of integer values. For g≥2, m≥1, d≥0 let P be the ordered pairs of numeric palindromes of lengths m+d and m, and let N be their sumset cardinality. With a=((g−1)/g)^4 and J=floor((m/2−1)/(2g^d+d+2)), the actual theorem `Palindrome.finite_upper_bound` proves

N ≤ |P| (1−a/(1+8a))^J.

Here the divisions in J are natural-number operations (including truncated subtraction). The actual theorem `Palindrome.finite_lower_bound` proves for d≥2

N ≥ |P| [1−2(m+d)/g^(d−2)−2d/g^(floor(d/2)−1)].

The preceding modules prove literal reflected digit switches, collision rigidity, the 2^S representation count, positive length cardinality and size bounds, exact uniform single-window probabilities and all overlapping-window pair probabilities (zero, full product, or the appropriate shared-endpoint correction), the quantitative second moment lower bound, arbitrary disjoint-support independence and its application to full source block layout, selecting one successful start per block, reciprocal representation averaging, and the complete bad-window union bound using same-side and crossing mirror counts. Slightly weaker explicit constants than the prose lower bound are used, which retain the required order.

Only the subsequent analytic conversion of these finite estimates to the sharp asymptotic order X/sqrt(log X) across all positive integers remains prose; this is not a claim that Theorem 1's analytic conclusion is fully Lean formalized. The new 17 files extend the earlier exact 67 source reports; no previous theorem is changed.

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Build via MATHLIB_ROOT=... LEAN_BIN=... bash build.sh. Worker direct monolithic source replay returned exit 0, 136 standard-only axiom reports, no warnings. The build script independently compiles each module, exercises fresh imports and compares all reports.
