# A frozen affine prefilter on the positive mixed branch

Fix the integer prefix coefficients \(H,S,W=2U\), next odd base \(v\), exponent factors \(C=c+1,D=d+1\), \(w=v-1,\ X=v^c\). The exact through-\(v\) gap controlling a possible last-base ceiling is, after multiplication by \(w^2\),
\[
 \mathcal G=\bigl[D E(C)-V\bigr]X-DH+Sw,\qquad
 E(C)=W Cw^2-Hv(wC-1),\quad V=Svw .
\]
Indeed the three scaled local factors in the formula are \(v(wC-1)X+1,\ w(vX-1),\ Cw^2X\). A solution requires \(\mathcal G>0\). Whenever the already chosen exponent threshold guarantees \(X>DH+Sw\) for the full last-exponent interval, any negative integer \(DE(C)-V\) forces \(\mathcal G<0\). Consequently there is no solution if \(E(C)\le0\), and otherwise it is necessary that
\[
 D\ge\left\lceil \frac{V}{E(C)}\right\rceil .
\]
Retain the equality \(DE(C)=V\) rather than making a claim about its residual sign. The threshold \(\mathrm{f0}\) from the existing positive-gap tail bounds already guarantees this power comparison throughout the admitted \(D\) range, so no new power must be formed for this affine filter.

After this exact lower bound, independently apply the [periodic masks](periodic-exponent-mask.md), including the [normalized modulo 32 filter](normalized-two-adic-mask.md), whenever the actual last prime is a unit at the selected modulus. Each skipped exponent fails a necessary condition, and all remaining exponents are passed to the ordinary exact last-ceiling test. This is distinct from the inverse jump on the bounded negative side: here the affine step changes the left endpoint but does not need a fixed prior last-prime cap.

In the [dyadic twenty-nine replay](verify_v2_twentynine_other.js), the thresholded positive scan uses this filter on a hard \((p,b,q)=(29,12,641)\) branch. The 1,628,848 ordinary pair slots in the original bounded rectangle reduce by 422,362 affine rejections and 1,196,366 modular rejections, leaving 10,120 ordinary pair calls. These counts are separate from the bounded negative mask counters. This is an exact workload comparison, not a claim about elapsed time.
