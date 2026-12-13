# Second review of the five-cell derangement limit

12 December 2026 · **PASS** · AI-assisted mathematical review, pending human scrutiny

I found no counterexample or missing inference in the proposed result. The statement supplies an attainable value in the follow-up to [Vatter, p. 18](https://dmtcs.episciences.org/en/articles/17543/download#page=18). It leaves the general convergence question and D-finiteness open.

## Finite certificates

Both supplied certificate transcripts reproduced byte for byte with assertions enabled. The manuscript rebuilt successfully. An [independent check](direct.py) enumerates pairs of horizontal and vertical words, forms permutations by assigning actual values, and deduplicates by the entire permutation, retaining the lexicographically largest cut tuple. It uses neither the automata nor the extension-mask recurrence. All fixed-point histograms through length 10 agree, including 157,763 derangements among 333,878 length-ten permutations. Taking the complement in the symmetric group at six recovers the full supplied list of 92. The [output](direct.txt) includes the number of griddings satisfying the endpoint tests.

Run from the directory containing the supplied basis and avoidance transcript, using Python 3.10 or later with assertions enabled. If the review is stored alongside the manuscript, run
~~~sh
python3 -B direct.py . | diff -u direct.txt -
~~~
Alternatively pass the source directory as the first argument.

The ordinary class is closed under pattern deletion, infinite because the bottom cell alone contains every increasing permutation, and proper because even the gridded counts grow only exponentially. For each fixed gridding the two word projections determine all relative comparisons. The common central letters are paired in order, and writing each horizontal gap before the corresponding vertical gap gives a unique word. The pairwise mask conditions are sufficient for a target gridding since the ordered columns and rows force contiguous position and value intervals. Each outer cell occupies an initial or final segment of one of these two orders. On every consistent prefix, its alternative membership set and its original membership set are nested. Thus the highest-priority change cannot cancel, so the signed-priority test implements the desired comparison exactly.

The canonical automaton has 2,622 reachable states and 214 accepting states. The vector identity at degree 14, multiplied on the left by any later power of the transition matrix, proves all subsequent coefficients of the denominator times the series vanish. The prefix and factorization checks give the claimed rational fraction with leading coefficient $16/27$ at the simple pole $1/4$.

For the marked automaton, fixing a star cell makes each transition inclusion-preserving on masks and reduces each mask. Keeping maximal masks preserves every possible continuation. Deleting an unchanged transition does not spoil the marked comparisons, even if deletion breaks gap order, since the decoder preserves pairwise comparisons on arbitrary subwords. Thus strict descent bounds all minimal exclusions. The 681 states, longest strict path of 16, bit-consistent search, first-rejection pruning and complete single deletions justify the finite basis statement independently of the length-ten count. The finite avoidance checks cannot by themselves bound the length of a minimal exclusion.

## An independent check on the gridding bias

The witness argument is sound. The key point is to apply the polynomial bound on griddings per permutation before comparing two choices, so that both have witnesses. There is also an independent check using the certified rational fraction.

For every size, each canonical cut satisfies the event $E$ of neither endpoint transfer being available. If one transfer is available, moving the corresponding central point alone improves the tuple while keeping both horizontal sizes fixed. Set
$$
A=(1-2z)^{-2},\qquad W=A-(1-z)^{-1}.
$$
A free gap pair contributes $A$. When a central point exists, its first gap pair must exclude an empty horizontal word accompanied by a vertical word consisting only of bottom letters. Its last gap pair has the reflected exclusion. Thus the exact series for griddings satisfying $E$ is
$$
G_E=A+\frac{zW^2}{1-zA}.
$$
Relative to all griddings $A/(1-zA)$, the leading-pole ratio is $(W(1/4)/A(1/4))^2=4/9$. Hence $G_E$ has the same simple leading pole and coefficient $16/27$ as the canonical fraction. Their difference is analytic on a disk strictly larger than radius $1/4$. By the inclusion, the error from replacing canonicity by $E$ is exponentially small under the uniform gridding law. This check uses the exact ordinary fraction. The manuscript's separate witness proof keeps the limit independent of the computer calculation.

## Limiting fixed points

Expanding the smaller root gives
$$
\rho=1/4-(u^2+v^2)/16-uv/24+O((|u|+|v|)^3).
$$
Consequently the covariance matrix after normalization has diagonal $1/2$ and off-diagonal $1/6$. The common positive angular sector has width $\pi-\arccos(1/3)$, giving $q=1/4+\arcsin(1/3)/(2\pi)$. The shrinking forbidden interval around a zero sign has negligible probability by continuity of the Gaussian limit. The upper truncation uses tightness.

The arm fixed-point equations use opposite ends of the horizontal word. The center matches the two occurrences of the same central index. On the typical positive arm ranges, the revealed endpoint windows precede the arm stopping thresholds, and the arm tests finish before the $n^{2/3}$ end blocks are exhausted. The center stop lies at distance of order $n$ from those blocks. The remaining target distances exceed $m-2g-2$ up to endpoint equality and tend to infinity. Using at most $m$ more letters per word suffices, since the positions increase strictly. The argument exposes only observed prefixes and suffixes, so the unseen pools remain conditionally uniform. It charges atypical histories unconditionally. Conditioning on a future gap bound could invalidate this reasoning, but the manuscript avoids doing so.

The probability of local mismatch is $O(m(n^{-1/4}+m/n))=o(1)$. The independent waiting times have span one. The arm renewal denominator factors as $(1-z)(4+z)$, giving limit $1/5$, and the center probabilities equal $1/4$ from distance two. Successive conditioning is enough for the product of local factors. The two arm signs must still be averaged jointly. At zero the resulting probability is $(3/4)(4/5+q/25)=0.6091226017195409\ldots$.

## Arithmetic

For $a=\arcsin(1/3)/\pi$, rationality forces $2/3$ to be an algebraic integer. Algebraic irrationality contradicts [Niven, Theorem 10.1](https://doi.org/10.5948/9781614440116.011) at the value $\exp(i\pi a)$ of $(-1)^a$. Thus the affine rational expression for the limiting probability is transcendental. The Abel limit of $(1-4z)D(z)$ is its nonzero rational multiple. Dividing a putative polynomial relation by the highest common power of $1-4z$ before specializing guarantees a nonzero polynomial at the boundary. This proves transcendence over the rational function field without any D-finiteness claim.
