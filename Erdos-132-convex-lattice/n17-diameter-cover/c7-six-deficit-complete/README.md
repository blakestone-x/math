# No six-deficit seven-diameter trunk with at most eight distances

**Theorem.** There do not exist seven distinct planar points forming a seven-cycle of Euclidean diameter edges and determining at most eight distances, for which exactly six distinct diameter-star turn deficits occur. Diameter edges and the distance count may be taken in the seven points themselves. No bound on the order or maximum diameter degree of a larger ambient set is used.

Use the usual strict convex diameter-cycle geometry: the geometric order is the convex order reindexed by star steps of size three; with the correct orientation each successive unit direction changes by $\pi-a_i$, where $a_i\in(0,\pi/3)$ and $\sum a_i=\pi$. The earlier offset-maxima lemma in convex order places a label above all convex side lengths but below diameter, so in star order the largest three-step length exceeds every two-step length. For this top-gap fact one can also take a longest convex side and its immediately preceding and following vertices. Their convex quadrilateral has two offset-two diagonals, whose sum is strictly greater than the sum of the opposite longest side and the unit offset-three chord, by the triangle inequalities at the diagonal crossing. Thus one offset-two diagonal exceeds the longest side.

The arguments joined in this packet are:

1. [Ranked ledger and exclusion of repeat rank six](../c7-six-deficit-ranked-ledger/README.md).
2. [Triangle and angular contraction ledger; exclusion of repeat rank five](../c7-six-deficit-contraction/README.md). It leaves 214 necessary profiles at repeated ranks 1 through 4. All profile indices here are zero-based in lexicographic enumeration of rank, word, and label assignment.
3. The certified interval cover and explicit boundary charts below, excluding all 214 remaining profiles.

The at-most-eight premise leaves precisely the six old short squared lengths $S(a)=2-2\cos a$, a single possible longer nonunit length, and the unit diameter. The independent maximum argument forces the longer nonunit label to occur. Call its angular representative $h\in(a_{\max},\pi/3)$, so its squared length is $S(h)$. In a given profile the seven distinct-angle variables are $x=(a_1,\ldots,a_6,h)$. Repeating a ranked angle in the cyclic word is not the same as repeating a length variable in this list. The profile specifies one equality $F(a,b)=S(c)$ for each distinct adjacent pair type of deficits; $c$ is its assigned angular label. The unit-direction closure is
$$
\sum_{j=0}^6 (-1)^j e^{-is_j}=0,
\quad s_j=\sum_{\ell<j}a_{w_\ell}.
$$
The weighted angle sum is $\pi$, with weight 2 on the repeated angle, weight 1 on the others, and weight 0 on $h$.

## Exact box cover

The verifier covers the whole closed domain for each necessary profile using real angular coordinates measured in ticks of $\pi/(3W)$, $W=2^{40}$. Box endpoints and all decisions are integers or exact rationals; this is an enclosure of the continuous domain, not a mesh test. In particular, linear right-hand sides are rounded down when relaxed to integer ticks and division-derived bounds are rounded outward. The aperture $a_6>\pi/5$ permits initial lower tick bound $\lfloor 3W/5\rfloor$ for $a_6$ and $h$; all bounds other than these start at 0 and $W$. Each bisection covers both closed children, including their common boundary.

The base interval gates preserve every physical solution:

- Ordered coordinates and the weighted total can only narrow a valid box. Optional linear inequalities are the exact relaxed inequalities verified in the contraction packet.
- For each metric equality, $G=F(a,b)-S(c)$ is nonincreasing in all its participating variables on the closed angle range. A corner test or restriction of one coordinate to a midpoint therefore certifies an outward bound or rejects the box for missing zero. Repeated variable indices in an equality do not affect this monotonicity.
- For closure, use every prefix range and its complement, since the total angle is $\pi$. Cosine is decreasing on $[0,\pi]$; sine decreases only after $\pi/2$, so its range uses both ends and the maximum 1 when appropriate. The independent real and imaginary interval sums must both contain zero.

Point trigonometry uses an integer bracket on $\pi W/3$. A rational enclosing decimal is checked with 36-term alternating arctangent sums and Machin's identity. Conversion of a tick to radians incurs less than four output ticks for prefix angles at most $\pi$. At the rational converted phase evaluate the sine or cosine Taylor polynomial through order 40 using outward integer term bounds. The scalar Taylor remainder is less than one tick, as $W\,4^{41}<41!$. Adding five ticks on both sides therefore encloses the exact trig value. Exact special values at 0, $\pi/2$ and $\pi$ are harmless shortcuts.

## Boundary charts and why they exclude physical points

Some closed boxes approach degenerate formal roots. Treat them only through exact local arguments for the following two vectors in units of $\pi/3$:
$$
B_0=(0,0,0,1,1,1,1),
\qquad B_1=(0,0,\tfrac12,\tfrac12,1,1,1).
$$
At each selected row and each specified center, the verifier substitutes into the exact total, all $F-S$ equalities and both closure equations to check a genuine formal root. All evaluations and Jacobian entries are in $\mathbb Q(\sqrt3)$, by the usual sine and cosine values at multiples of $\pi/6$. The code verifies each exact selected inverse; norms are rationally bounded using a sign-checked bracket on $\sqrt3$.

Let $\delta$ be the displacement in radians, $T=\|\delta\|_\infty$. In each $F-S$ equation, the first-order Taylor remainder is at most $7T^2$: the four cosine arguments have shifts at most $T,T,2T,T$, with absolute coefficients 2. In each scalar closure equation, the first-order remainder is at most
$$
\tfrac12 T^2\sum_{j=0}^6 j^2 <46T^2.
$$
The total has zero remainder. The assigned integer $C$ is the maximum inverse-row sum of these weights times absolute inverse entries, rounded up. Thus all bounds for $T$ and the ray error are rigorous.

In 14 charts, seven independent rows give $T\le C T^2$. The verifier can discard every box within radius $1/(2C)$: the inequality there gives $T=0$, and the center violates strict positivity, rank ordering, and the strict upper bounds.

In five charts (indices 62, 63, 65, 66, 68), the Jacobian has rank six. Its exact null vector is
$$
v=(1,1,1,-2,-1,-1,0).
$$
Adjoin the independent coordinate row for $\delta_1=t$. The actual $t$ is positive, because the first true deficit is positive and the center gives zero. The weighted inverse argument yields $\|\delta-tv\|_\infty\le C T^2$. Choose radius $\rho=\min(1/100,1/(10C))$. If $T\le\rho$, then $\|\delta-tv\|_\infty\le T/10$, so $T\le 20t/9$ and the coordinatewise error is at most $2t/9$.

All five rows have $F(a_5,a_6)=S(a_k)$ for $k=2$ or 3. Write $u=\pi/3-a_5$, $v'=\pi/3-a_6$. The first order phase comparison forces $u,v'\ge7t/9$ and $a_k\le11t/9$. Taylor expansion at $(\pi/3,\pi/3)$ gives the exact quadratic part $u^2+uv'+(v')^2$. Its error is at most $\bigl(u^3+(v')^3+(u+v')^3\bigr)/3\le(10/3)T^3$. As $S(a_k)\le a_k^2$, we obtain the contradiction
$$
F(a_5,a_6) \ \ge\ \left(3(7/9)^2-\tfrac{10}{3}\rho(20/9)^2\right)t^2
\ >\ (11/9)^2t^2\ \ge\ S(a_k).
$$
The strict numerical comparison uses just $\rho\le1/100$. For all charts, tick distance multiplied by $11/(10W)$ bounds the radian distance since $\pi/3<11/10$. No box is removed merely for being close to a formal root.

## Replay and scope

The standalone standard-library Python program incorporates the necessary-profile checker, then the box cover. Run `python verify.py | diff -u replay.txt -` for the default check of all 214 profiles. Optional arguments $i,j$ check exactly the half-open range of indices $[i,j)$; the four ranges used during independent construction were 0–60, 60–120, 120–180, and 180–214. A case with an uncovered leaf raises an assertion; terminal depth and node caps do not count as exclusions. The default replay has 14,934 nodes, 7,574 rejecting leaves and zero hold, with maximum depth 28. The repeat ranks five and six are rejected by the related packets, not by these 214 profiles.

This is an exactly-six-deficit theorem on the diameter trunk itself. In the separate 17-point maximum-degree-at-most-three problem, the conclusion that a $C_7$ trunk must have exactly five deficits combines it with previous exclusions for one through four deficits and the offset-maxima bound ruling out seven. It does not exclude the five-deficit case, other trunk lengths, or the full Erdős–Pach problem.
