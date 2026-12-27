# Sharp bounds for Fitzpatrick and Fenchel–Young gaps

**26 December 2026 · research manuscript and continuation notes**

[16-page paper](paper.pdf) · [Editable source](paper.tex) · [Review of metric and sharp profile claims](reviews/area-audit.md) · [Independent finite-order audit](reviews/area-stairs-check.md) · [Legendre and angle estimates](../README.md)

## What a gap measures

A supporting slope at a point makes a certain nonnegative error, the Fenchel–Young gap, exactly zero. How close is a pair with a small gap to any true supporting point and slope? The answer depends on the two errors allowed, in location and slope. Draw the acceptable pairs in the positive quadrant, allowing all smaller errors along with each acceptable pair. For a nonempty compact set of this kind the exact threshold for the gap is its area. A graph point is guaranteed even at equality.

For the usual Euclidean combination of the two errors the sharp inequality is
\[
   f(x)+f^*(p)-\langle x,p\rangle\ \ge\
   \frac{\pi}{4}\operatorname{dist}((x,p),\operatorname{gra}\partial f)^2.
\]
This holds for proper lower semicontinuous convex functions on arbitrary real Banach spaces. Each factor uses its own norm. The squared-distance coefficient \(1/2\) is sharp for the smaller Haraux function.

## What the higher-order results add

* [Theorem 6](stairs.tex) uses the higher-order Fitzpatrick functions. The exact constant at order \(k+1\) is the largest area covered by \(k\) rectangles inside the acceptable set, all anchored at the origin. It applies to maximal monotone operators of type (NI). A single scalar example attains all the product norm constants simultaneously.
* [Theorem 9 and Corollary 10](stairs.tex) determine when satisfying the finite-order threshold with equality still guarantees a graph point. If the last rectangle increases the best area, this property for convex subdifferentials characterizes reflexivity. Otherwise the endpoint holds throughout the stated class.
* [Theorem 11](rate.tex) computes the first-order deficit from the full area even for profiles with jumps or a singular continuous part. [Theorem 12](rigidity.tex) describes equality for the full area. In Hilbert space it forces an entire straight trajectory with a prescribed subgradient profile.
* [Theorem 13](failure.tex) rules out a positive universal constant without the operator hypothesis, even with full domain and all finite-order gaps finite everywhere. A cubic potential controls every finite chain for the perturbed Gossez operator.
* [Theorem 14](smooth.tex) gives the optimal constants under two quadratic curvature bounds. A scalar derivative following the least admissible majorant of the boundary profile realizes all of them. For the Euclidean combination and bounds \(0\le m\le L\), \(L>0\), the sharp Fenchel–Young coefficient is \((\arctan L-\arctan m+m+1/L)/2\).

## Literature, checks and remaining questions

Turinici's weighted variational principle already implies the [metric implication](metric.tex) after a preliminary strict descent. The review explains that reduction. The [bibliography](references.tex) records the recent Haraux bounds of Combettes–Mayrand and Yang and the chain representation of Bauschke–Singh–Wang. The finite-order argument interpolates displacement lengths in weighted quasidensity, selecting successive rectangles instead of fixing a single resolvent parameter. For the upper examples a descending scalar profile gives the exact optimum by deleting backward steps. Mere numerical agreement with the area below a profile would miss the equality and reflexivity questions.

The reviews concern the underlying proofs before final assembly. The audit extends the asymptotic beyond the initial continuous case. The cubic example and curvature section were added after that review. For the last section the key additional checks are the radial derivative and approximate stationarity estimates. The former follows by evaluating the same direction on the two adjacent radii. For the latter penalize by the negative derivative of the radial infimum times the distance. Both arguments use only approximate minimizers, so no reflexivity is being assumed.

~~~sh
bash check.sh
python3 -B verify.py | diff -u checks.txt -
~~~

The [tests](verify.py) compare two exact finite optimizations on every six-entry decreasing integer profile with levels from zero through five. They also test special formulas and the cubic estimates. These are supporting checks. There is no Lean certification of these results. External peer review, full assessment of earlier stability papers including Deville, and priority remain outstanding.

A next operation is to examine whether the rectangle selection in the proof of Theorem 6 follows for operators of Brøndsted–Rockafellar type without quasidensity. Proximity by itself gives only an upper bound on a displacement. The proof needs a step with almost maximal pairing in the requested rectangle when the rectangle is missed. At equality, investigate whether the finite-order optimal chains impose one-dimensional rigidity under strict convexity. Test polygonal norms first, where ties yield the most latitude.
