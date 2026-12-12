# A parent-only entropy barrier for binomial-power cancellations

Let \(a=2b+1\ge3,\ m\ge2\), and \(w_i=w_{a+1-i}\) be **arbitrary complex numbers of modulus one**, \(1\le i\le a\); no root-of-unity condition is imposed. Normalize the center to \(w_{b+1}=1\), and put \(\sigma_i=(-1)^{b+i-1}\). If
\[
                      \sum_{i=1}^a w_i\binom{a-1}{i-1}^m=0,
\]
there is a last discrepancy \(j\le b\) with \(w_j\ne\sigma_j\), and it satisfies the strict necessary bound
\[
 \boxed{\quad ma\log(R_j/G_m)>2/5,\qquad
       R_j=\frac{a}{2j^{j/a}(a-j)^{(a-j)/a}},\
       G_m=\cos(\pi/(2m)).\quad}
\]
In particular \(m(a-2j)/a<\pi/2\). This is an exclusion condition for a *single* powered row, not a claim that all such partitions fail. It does not address the classical \(m=1\) bisection problem.

Use the notation \(t=(a-2j)/a,\ R=e^{-D(t)},\ G=G_m,\ \lambda=m\log(R/G)\) and normalized probabilities of [the common-bisection theorem](no-common-bisection.md). Positivity of the ordinary centered alternating convolution \(J_1\) gives the mismatch, and central triangle domination gives \(m<a/2\). A vanished parent implies \(J_1/c_1^m\le4/(1-e^{-2mt})\), using only the upper bound 4 on paired phase discrepancies and successive tip ratios. For \(3\le a\le199\) odd, the [integer checker](verify-parent-only-barrier.cjs) computes the largest \(j_0\) satisfying the conservative rational predicate
\((5m-2)a^a<5m(2g)^a j^j(a-j)^{a-j}\), \(g=1-y^2/2+y^4/24,\ y=157/(100m)\). This includes **every** index with \(\lambda a\le2/5\), since \(g>G\) and \(e^{2/(5m)}<5m/(5m-2)\). The exact global parent alternating numerator exceeds four times the unnormalized mass of all tips through \(j_0\) at every one of the 4,851 profiles. There is no real-sign or child-zero assumption in this finite comparison.

For \(a\ge201\), assume to the contrary \(\lambda a\le2/5\), even allowing \(\lambda\le0\). First \(mt>5/4\). Otherwise \(t\le5/8\) and the entropy series gives
\[
 D(t)\le t^2\left(\tfrac12+\frac{t^2}{12(1-t^2)}\right)
        \le t^2(1/2+25/468).
\]
Hence \(m^2\log(R/G)\ge\pi^2/8-(25/16)(1/2+25/468)>1/5\) (already \(\pi>3\) suffices), contrary to \(m^2\log(R/G)=(m/a)\lambda a<1/5\). At \(n=a-1\ge200\), using the explicit two-lift bound (3) of [the common-bisection proof](no-common-bisection.md) and \(c_1/x_1\le R^a e^{-t}\),
\[
 J_1/c_1^m\ge2\alpha\sqrt{\pi n/(2m)}G^{-1}
                                             e^{mt-\lambda a}.
\]
For \(m\ge8\) this is greater than \((6/5)(17/10)e^{17/20}>4.5\) since \(e^{17/20}>9/4\) by a positive Taylor sum; for \(m\le7\) it exceeds \((1/2)6e^{17/20}>4.5\). But \(4/(1-e^{-2mt})<4/(1-e^{-5/2})<4.5\), since \(e^{5/2}>9\). This proves the strict bound. Finally \(D(t)>-\log\cos t\), so \(G<R\) implies \(mt<\pi/2\).

**Quantitative consequence for arbitrary complex phases at a second odd width \(T>a\).** If that signed width-\(T\) sum also vanishes, the size of the same last discrepancy in the chosen embedding satisfies
\[
 |w_j-\sigma_j|<
 2500\sqrt{aT/m}\,e^{-2T/5}+\frac4{e^{2mTt}-1}.
\]
Indeed the signed outer block at \(j\) has modulus \(\ge c_T^m/2\), with reflection factor 2; all earlier corrections are \(\le4c_T^m/(e^{2mTt}-1)\). The upper Gaussian lift estimate and lower tip inequality bound \(J_T/c_T^m<2500\sqrt{aT/m}e^{-\lambda aT}\) as in [the sign-run proof](first-last-sign-runs.md); \(mt<\pi/2\) controls the lower-tip exponential loss. This is a size constraint on arbitrary unit phases, not an assertion they cannot cancel. For \(T\ge35\), for instance, it is \(<1/5\): \(\sqrt{aT/m}<T\), \(T e^{-2T/5}\) decreases there, \(e^{14}>10^6\), and \(2mTt\ge4T/a>4\) with \(e^4>50\). This explains why roots of unity are especially restrictive: some embedding of any nonzero cyclotomic discrepancy has modulus at least 1.

[Recorded replay](parent-only-barrier.out).