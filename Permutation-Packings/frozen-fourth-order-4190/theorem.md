# Compact moment comparison for fourth-order transfer with frozen potentials

Let \(t>0\), \(p,q\) be real constants, and \(D=d/dt\). Define \(Y(w,t)\) and \(W(w,t)\) by
\[
Y''=pY+W,\qquad W''=qW+wY,\qquad Y(0)=0,\ Y'(0)=1,\ W(0)=W'(0)=0.
\]
Set \(M_n=(4n+1)![w^n]Y(w,t)\). The following are true.

* If \(p\ge q\ge0\), then \(M_n\) has a finite positive representing measure on \([0,t^4]\).
* If \(q=-s<0\), \(p>s\), and, with \(\alpha=st^2,\ \beta=(p+s)t^2\), 
\[
\beta(2-e^{\alpha/4})\ge 2\alpha e^{\alpha/4},
\]
then the same holds. In particular it holds for \(p\ge3s,\ st^2\le4\log(4/3)\), or for each fixed \(p>s\) on sufficiently short intervals.
* If \(q=-s<0\) and \(0\le p<s\), there is no Stieltjes representing measure for any \(t>0\). These assertions do not decide \(p=s\) or all lengths for \(p>s\). The positive comparison has an atom of mass \(t\) at \(t^4\).

## Coefficients and transform

Laplace transform in \(t\), with dual variable \(\zeta\), gives
\[
\widehat Y=(\zeta^2-q)/((\zeta^2-p)(\zeta^2-q)-w),\qquad
[w^n]\widehat Y=(\zeta^2-p)^{-n-1}(\zeta^2-q)^{-n}.
\]
First expand in \(\Delta=p-q\) at fixed \(q\), then expand \(\zeta^{-2}\) at infinity and invert powers individually. This yields the exact, absolutely convergent series
\[
R(n)=\frac{M_n}{t^{4n+1}}=
\sum_{j,k\ge0}\frac{(\Delta t^2)^j (qt^2)^k}{j!k!}
\frac{(n+1)_j(2n+1+j)_k}{(4n+2)_{2j+2k}}. \tag{1}
\]
Here \((z)_k=z(z+1)\cdots(z+k-1)\). This series also follows by expanding the analytic ODE solution at \(t=0\): the inverse transform of \(\zeta^{-m-1}\) is \(t^m/m!\). With fixed nonnegative integer \(n\), absolute values are bounded by the corresponding expansions with \(q,\Delta\) replaced by absolute values; coefficients in the convergent \(\zeta^{-2}\) power series grow at most geometrically, and the time-series factorial guarantees convergence for all finite \(t\).

Cancel the \(k\) factors against the even-index factors of \((4n+2)_{2j+2k}\) following the first \(2j\), giving
\[
R(n)=\sum_{j\ge0}\frac{(\Delta t^2)^j}{j!}\phi_j(n)\Phi_j(n),\quad
\phi_j(n)=\frac{(n+1)_j}{(4n+2)_{2j}},\quad
\Phi_j(n)=\sum_{k\ge0}\frac{(qt^2/4)^k}{k!(2n+j+3/2)_k}. \tag{2}
\]
All formulas use an empty product of one. For each \(h=0,\ldots,j-1\) pair numerator \(n+1+h\) with denominator \(4n+2+2h\), obtaining \(1/4+(1+h-(2+2h)/4)/(4n+2+2h)\). It is the Laplace transform in \(n\) of a nonnegative finite measure on \(y\ge0\), as is each remaining reciprocal linear pole. Products correspond to convolution. In particular for \(j\ge1\), \(\phi_j\) has factor \(1/(4n+3)\) with positive remaining transform, hence a continuous density (right-continuous at zero) bounded by \((3/4)\phi_j(0)\). For \(j\ge2\) its density vanishes at zero because at least two uncancelled reciprocal factors remain. \(\phi_0=1\) is the unit atom at zero. Each \(k\ge1\) reciprocal Pochhammer factor in \(\Phi_j\) is also a product of positive reciprocals. When \(p\ge q\ge0\) all terms represent positive measures with finite total mass by (1) at \(n=0\). Pushing forward by \(y\mapsto t^4e^{-y}\) and multiplying by \(t\) proves the first assertion.

## Signed case

For \(q=-s<0\) write \(\Phi_j=1+\mathcal L\eta_j\) in (2), where beta integration with \(x=e^{-y/2}\) gives the explicit signed continuous density
\[
\eta_j(y)=\tfrac12 e^{-(j/2+3/4)y}
\sum_{k\ge1}\frac{(-\alpha/4)^k(1-e^{-y/2})^{k-1}}{k!(k-1)!}.
\]
In particular
\[
|\eta_0(y)|\le (\alpha/8)e^{\alpha/4}e^{-3y/4},\qquad
\int_0^\infty e^{3y/4}|\eta_j(y)|\,dy\le e^{\alpha/4}-1\quad(j\ge1).
\]
For the second inequality integrate termwise with absolute values: each beta denominator is \((j)_k\ge1\). The first follows by dropping the factor \(1-e^{-y/2}\) and using \(1/(k!(k-1)!)\le1/(k-1)!\); the same uniform density bound holds for every \(j\). The exponential density of the factor \(1/(4n+3)\) convolved with \(|\eta_j|\) is pointwise bounded by \(e^{\alpha/4}-1\) times itself (truncate the weighted integral at the evaluation point). Convolution with the remaining positive measure therefore yields a lower bound \(2-e^{\alpha/4}\) times the original density of \(\phi_j\). In particular,
\[
\phi_1(n)=\tfrac{1/2}{4n+2}-\tfrac{1/4}{4n+3}
\]
has density \(\tfrac18 e^{-y/2}-\tfrac1{16}e^{-3y/4}\ge\tfrac1{16}e^{-3y/4}\). Hence when the sufficient inequality holds, \(j=1\) alone absorbs the possible negative \(j=0\) density \(\eta_0\); all \(j\ge2\) contributions are nonnegative. The \(j=0\) atom remains. If \(p>s\), the inequality holds strictly at \(\alpha=0\) after dividing by \(t^2\), and hence for sufficiently small \(t>0\).

The signed series indeed defines a finite measure for all \(t\) here: \(\|\eta_j\|_1\) is uniformly bounded using the stated pointwise bound, \(\phi_j(0)=j!/(2j+1)!\), and the signed series is absolutely convergent in total variation. It also converges uniformly in the continuous densities on \(y\ge0\): the bare \(\phi_j\) densities have the uniform weighted bound above, and the convolution \(\phi_j*\eta_j\) has supremum at most \(\phi_j(0)(\alpha/8)e^{\alpha/4}\). For \(j\ge1\), the convolution density vanishes at zero by bounded continuous densities; for \(j\ge2\), the bare density vanishes there too. Thus the signed density at \(0+\) is exactly
\[
-\alpha/8+\beta/16=(p-s)t^2/16.
\]
If \(p<s\), it is negative on a short interval. After pushforward the total variation bound implies \(|M_n|\le C t^{4n}\); any positive Stieltjes measure would therefore be supported on \([0,t^4]\). Polynomial density on that interval makes its finite signed moment representation unique, contradicting the negative interval. This proves nonexistence, not just failure of a particular construction.

## Link to the packing equation and scope

For a positive smooth weight \(f\), the gap-four all-anchor integral has generating function \(S=P'''(x)/w\), where \(P''''=wfP\) and initial data at \(x_0\) are \(P=1,\ P'=P''=P'''=0\) in \(x\). Iteration of the fourth-order Volterra equation verifies the coefficient \([w^n]S\) is the ordered integral with \(n+1\) anchors each weighted by \(f\) and \(n\) gap kernels \((\Delta x)^3/6\). Put \(v=\int f^{1/4} dx\), \(V(v)=f(x(v))^{1/4}\), \(a=D_v\log V\), and \(Y=S/(V(v_0)V(v))^{3/2}\). From \(D_xS=fP\),
\[
P=V(v_0)^{3/2}V(v)^{-3/2}(D_v+3a/2)Y .
\]
Conjugating \(D_x^3=V^3(D_v+2a)(D_v+a)D_v\) then gives
\[
(D_v^2-q)(D_v^2-p)Y=wY,\qquad p=(9/4)a^2-(3/2)a',\quad q=(1/4)a^2+(1/2)a'.
\]
The two middle factors in the original product are kept in order: the outer pair is \((D_v+a/2)(D_v-a/2)\), and inner pair \((D_v-3a/2)(D_v+3a/2)\). Directly \(Y(v_0)=0,Y'(v_0)=1,W(v_0)=W'(v_0)=0\); the last two follow from \(P'_x\) being a nonvanishing scalar multiple of \(W\) and \(P'_x=P''_x=0\) initially. Thus the first theorem applies to actual weights with affine \(\log V(v)\). For the physical two-sided beta weights \(x^A(1-x)^B\) with positive \(A,B\), \(p,q\) vary, with \(q<0\) and \(p+3q=3a^2\); the constant result is only a comparison, not a result for those variable potentials, no raw length-seven moment positivity, and no proof of Conjecture 10.6. Prior art: BKS [Part II](https://arxiv.org/html/2611.12829v1); Davis [third-order transfer](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/transfer/) and [six-letter theorem](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/six/), which use a differentiated third-order system and include no fourth-order result of the above scope. Formula (1), or direct recurrence of ODE Taylor coefficients as an independent reproduction, is suitable for an exact rational checker.

**Independent internal audit and replay.** A separate referee reconstructed the constant-coefficient resolvent, the beta-kernel domination, the uniform convergence and signed-density endpoint obstruction, and checked the physical factorization without assuming constant physical potentials. The companion `check.cjs` verifies 2,352 exact integer coefficient identities by an independent differentiated-ODE recursion. No external peer review.
