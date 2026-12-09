# Effective modules for the Eulerian square at weight one

This note concerns only λ=1 in the [eventual real-root theorem](eventual-real-rootedness.md). It does **not** certify a finite cutoff for all its stages or the remaining gap above the revised finite check through row 1120. It makes the entire upper-edge endpoint effective at that baseline, quantifies the theta obstruction in a direct absolute-error treatment, and gives an exact-threshold alternative for the large-curvature overlap.

## The upper cutoff v=n/11 works for every n≥1024

With v=log(−x) at the large-root side, there are **exactly twenty** roots of P_n of modulus greater than exp(n/11), and all twenty are simple negative. The continuous saddles I,H in the eventual proof have floor(I−1/2)=floor(H−1/2)=10 at this cutoff. The result does not rely on an eventual n^{-6} bound or enumerate rows beyond 1024.

Write R_n(z)=z^nP_n(1/z), B_{n,j} for its j-th coefficient, and M_j=max_i(i+1)(j−i+1). For each i, put h=j−i. The term in B_{n,j}/M_j^n is bounded above by
$$
 {1\over(h+1)^i}\left({(i+1)(h+1)\over M_j}\right)^n
$$
by the Eulerian increasing-run injection and row symmetry. Let C_j be the sum of 1/(h+1)^i over the maximizing choices of i. For the balanced factors use the explicit relative error
$$
 \left|\frac{A(N,k)}{k^N}-1\right|\le E(N,k)=2(N+1)((k-1)/k)^N
$$
provided (N+1)((k−1)/k)^N≤1/2. This follows from the explicit alternating Eulerian formula and the binomial bound on the sum of the discarded absolute terms, using 1−r/k≤(1−1/k)^r and e^x−1≤2x for 0≤x≤1/2. The error is zero for k=1. Every displayed error decreases as N increases from 1024−40, for every k used below.

For the high-edge group s, put a=s+1, q=a/(a+1), m=2s, (c=q^s), (d=1/a), and w=z/q^n. On 1/8≤|w|≤4a+4, compare the normalized reversal
$$
 {R_n(q^n w)\over C_m(M_m q^m)^n w^m}
 \quad\hbox{with}\quad
 L(w)=1+(c+d)w+qcd\,w^2 .
$$
For each j<4a, use the explicit sum above, multiplied by (M_j q^j/(M_mq^m))^n max((1/8)^{j−m},(4a+4)^{j−m})/C_m. For j=m,m+1,m+2 use just the error: replace a balanced term of weight c_{i,h} by its product error bound c_{i,h}(E₁+E₂+E₁E₂), and keep all unbalanced upper terms. For j outside the group the full term is an error. For j≥J=4a, use (B_{n,j}≤(j+1)M_j^n), successive ratios at most (alpha=2a/(2a+1)) for M_j q^j, and (j+1≤(J+1)2^{j-J}). The tail is bounded by
$$
 \frac{(J+1)(4a+4)^{J-m}}{C_m}\,
 \frac{(M_J q^J/(M_m q^m))^n}{1-2(4a+4)\alpha^n}.
$$
All these upper bounds decrease as n increases, since M_j q^j attains its maximum at the group and the only ratios equal to one there multiply decreasing errors. Thus a single exact rational evaluation at n=1024 applies forever.

The checker bounds the total error against three margins: a lower modulus on |w|=1/8, a lower modulus on |w|=4a+4, and the magnitude of L at its negative real minimum, w=−(c+d)/(2qcd). It succeeds for s=0,…,9. The two circles give the exact group ranks by Rouché; the two circle endpoints on the negative axis have positive sign, while the minimum is negative. The two sign intervals provide distinct real roots, so both are simple. In the final group a=10 every reversed root has |w|<44; consequently its original log modulus exceeds
$$
 n\log(11/10)-\log44>n/11
$$
for n≥1024. Indeed log(11/10)−1/11≥9/2200, and log44<4. Earlier verified groups are farther out by rank.

To get the **exact** cut count, a separate Rouché test on |z|=e^{-n/11} compares every term to the single term indexed m=20. The lower bound on its leading amplitude is C₂₀(1−E(n,11)−E(n−10,11))M₂₀^n, just from its balanced summand. For each other j<40 use the full normalized upper sum with pure exponent ratio ((M_j/M_{20})e^{(20-j)/11}). Enclose e^{1/11} rigorously between 1095169/10^6 and 1095170/10^6 using its exponential series, using the upper endpoint for j<20 and the lower endpoint for j>20. All the resulting exponent ratios are <1. Beyond j=40 the same bound has successive ratio at most (22/21)/(1095169/10^6)<1; use the geometric tail as before. The exact majorant in the receipt is at most 0.162679 of the lower bound at n=1024, improving for all larger n. Thus exactly twenty reversed roots are inside the cut circle.

At v=n/11 the continuous saddle H=(n+1−I)/v is below 11 for I>1. The first equation's residual n/I−v−log H is positive at I=85/8, since (n(8/85−1/11)>3>log 11), and negative at I=11. It is decreasing on this interval. Thus 85/8<I<11 and H>11(1−10/n)>21/2. Both integer counts floor(I−1/2), floor(H−1/2) equal ten.

Run `python3 verify-effective-high-cut.py | diff -u effective-high-cut-replay.txt -`. The source checks exact Fractions at a single starting row plus the indicated analytic monotonicity, not the full real-rootedness of any new row. The largest group error/margin bound is 544872 millionths. These bounds replace the published theorem's asymptotic outer-cut estimates at the actual finite baseline.

## An explicit annular theta estimate and its limiting constants

Write the one-variable threshold-normalized power-sum model as
$$
 F_{p,k}(t)=\sum_{j\ge1-k}(-1)^j\exp\!left(p[\log(1+j/k)-j\log(1+1/k)]-tj\right),
 \qquad A=p/k^2,\quad B=p/k^3.
$$
Compare it to the Jacobi function Θ_A(t)=Σ_{j∈ℤ}(−1)^j exp(−A j(j−1)/2−tj). For k≥8, p/k≥8 log 2, and |t|≤min(A/8,1/8), a safe uniform bound is
$$
 |F_{p,k}(t)-\Theta_A(t)|\le800B(1+A^{-2})+8e^{-p/256}.
$$
To verify this, the exact real exponent, on |j|≤k/2 and at integer j, is at most −2A j(j−1)/9: add 2A j(j−1)/9, note concavity and the zeros at 0,1, and compare outside [0,1]. The exponent error from replacing it by −A j(j−1)/2 is at most (2B/3)(|j|³+|j|) by Taylor. The larger real exponent after adding −tj is at most −Aj²/24 for j outside {0,1}; those two terms agree exactly. Summing a Gaussian times its first and third moments by integral plus twice the maximum bounds this portion by 800B(1+A^{-2}). At each endpoint j=±floor(k/2), its Gaussian bound is ≤e^{-p/256}, and the exact adjacent log ratios beyond there go downhill at rate at least p/(8k), also after the allowed t-shift. For instance on the positive tail use log(1+1/(k+j))≤1/(k+j) and log(1+1/k)≥1/k−1/(2k²); on the negative tail use log(1−1/(k+j))≤−1/(k+j). The theta ratios satisfy the same geometric bound. This gives the last term.

The Jacobi product yields, on the same disc,
$$
 |\Theta_A(t)|\ge (|t|/2)e^{-\pi^2/(2A)},\qquad
 \Theta_A'(0)=\prod_{m\ge1}(1-e^{-Am})^3 .
$$
For the lower bound use |1−e^{-t}|≥|t|/2, and bound the remaining product factors in modulus by (1-e^{-Am}) and (1-e^{-A(m-1/2)}). Right-endpoint and midpoint sums for the increasing concave function log(1−e^{-x}) dominate the integral −π²/6. Conversely the left-endpoint sum starting at A, and 1−e^{-x}≥x/2 for 0<x≤1, give
$$
 \Theta_A'(0)\le(2e/A)^3e^{-\pi^2/(2A)}\qquad(0<A\le1).
$$
Thus the exponential smallness of the slope for small A is genuine. The comparison of an absolute direct error with this slope is very inefficient. Even with A=1 and |t|=1/8 the displayed sufficient Rouché test has error bound about 1600/√p versus a certified margin about 0.00045, so this *sufficient inequality* requires p of order 10^13. This is not a necessary limit on the method or a failure of an actual row.

There is also cancellation to exploit. For A in a fixed compact positive interval, a cubic Taylor expansion before taking absolute values gives uniformly on a small disc
$$
 F_{p,k}=\Theta_A+\frac{B}{3}(-\Theta_A'''+\Theta_A')+O(k^{-2}).
$$
Indeed expand p[log(1+j/k)−j log(1+1/k)] through its cubic term on |j|≤log k and use the Gaussian envelope and bounded moments for the remainder and tail. The product formula therefore gives the actual first shift of its zero:
$$
 t_*=-2B\sum_{m\ge1}\frac{e^{-Am}}{(1-e^{-Am})^2}+O(k^{-2}).
$$
Here Θ_A'''(0)/Θ_A'(0)=1−6Σe^{-Am}/(1−e^{-Am})². The leading shift has absolute value at most π² k/(3p) by sinh x≥x. Unlike the crude absolute estimate, this leading correction does not carry an inverse exponentially small theta derivative. A full reduced-error contour proof would need relative control on the residual and on the two-saddle coupling perturbation as well.

## An exact threshold surrogate in large curvature

The continuous peak approximation p/(k+1/2) to the true adjacent threshold p log((k+1)/k) differs by O(p/k³). At the fixed high cut v=n/11, k can remain near ten as n grows; it is therefore wrong to transplant the old theta approximation uniformly all the way to that cut. For this range, use exact adjacent thresholds and two-term estimates.

A suitable proposed continuous threshold interpolation is to replace 1/x by D(x)=log((x+1/2)/(x−1/2)) in the two saddle equations. At I=k+1/2, nD(I) is the exact first adjacent threshold, and at H=k+1/2, (n+1−I)D(H) is the exact second. This removes the O(n/k³) fractional-label mismatch; the model with the other index rounded incurs just its rounding change in log H or n−i₀. The simple bound (0<D(x)-1/x≤1/(11x^3)) for x≥9 follows by the odd-power series for log((1+t)/(1−t)), t=1/(2x). Passing from this interpolation to an effective exact lower-cut winding and event count still has to be checked.

For the one-variable root itself, if A=p/k²≥16 and k≥4, the two terms j=0,1 in F are 1−e^{-t}. On |t|≤r≤1/8 the right omitted tail is at most
$$
 \frac{e^{-p/(k+1)^2+2r}}{1-e^{-p/(k+1)^2+r}},
$$
because the j=2 ratio at t=0 is (1−1/(k+1)^2)^p and each further ratio decreases. Similarly the left omitted tail is at most e^{-A+r}/(1−e^{-A+r}). These are uniform and exponentially small at large curvature, without any n/k³ requirement. In a two-saddle coincidence the exact four-term coupling has its mixed monomial multiplied by (h+1)/(h+2)<1, giving a strict quadratic split before small tail errors. An effective treatment of that coupled tail, of the moderate-curvature transition, and of the exact lower-cut phase is what remains.

**Cutoff status.** The large-root endpoint is now effective at n=1024. The existing annular absolute theta comparison is the dominant obstruction to connecting the eventual theorem to the finite baseline, together with the need to use its exact-ratio replacement at high curvature when the endpoint index is fixed. No full explicit cutoff or all-degree claim follows from these modules.
