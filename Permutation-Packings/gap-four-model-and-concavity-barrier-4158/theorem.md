# Gap-four compact transfer: a solvable model and two exact obstructions

Scope: these are results on the fixed-boundary compact normalization strategy suggested by Cinna Davis's [gap-three transfer](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/transfer/) and [length-six theorem](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/six/). They do not disprove or prove the physical quadratic weight \(f=x(1-x)\), or [Blitvić–Kammoun–Steingrímsson Conjecture 10.6](https://arxiv.org/html/2611.12829v1). Davis's [large-\(p\) theorem](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/from-zero/) does not cover \(p=2,c=4\). Targeted checks did not find the exact model counterexamples below.

## 1. Exact Liouville reduction

For positive smooth \(f\), solve \(P_{xxxx}=w fP\), with \(P=1\) and first three derivatives zero at the initial point. Let \(S=P_{xxx}/w\) with its removable value at \(w=0\); then
\[
 [w^n]S(x_1)=\int_{x_0<t_0<\cdots<t_n<x_1}\prod_{j=0}^nf(t_j)
  \prod_{j=0}^{n-1}\frac{(t_{j+1}-t_j)^3}{6}\,d\mathbf t.
\]
This is immediate by four integrations of the ODE to obtain \(P\), and one for \(S\). Set \(\tau' =V=f^{1/4}\), let \(D\) mean differentiation in \(\tau\), and write \(a=D\log V\). From \(D S=V^3P\) and \(P_{xxx}=wS\),
\[
 (D-a)(D-2a)(D-3a)D S=wS.
\]
Put \(S=V^{3/2}V_0^{3/2}Y\), where \(V_0\) is the value at the initial endpoint. Conjugating gives
\[
 (D+a/2)(D-a/2)(D-3a/2)(D+3a/2)Y=wY.
\]
Thus \(Y''=RY+Z,\ Z''=-QZ+wY\) with \(Q=-a'/2-a^2/4,\ R=-3a'/2+9a^2/4\). Initial data \(Y=Z=Z'=0,\ Y'=1\) follow from \(S=0,D S=V_0^3,D^2S=3aV_0^3,D^3S=(9a^2+3a')V_0^3\); equivalently \(Y''=0,\ Y'''=R\). All rescaling factors are independent of \(n\).

## 2. Constant \(R\ge Q\ge0\) gives a compact law

Take these two constants as an abstract model on \([0,L]\), with the preceding initial conditions. The Laplace transform in the interval coordinate is
\[
 \widetilde Y(s)=\frac{s^2+Q}{s^4-(R-Q)s^2-RQ-w}.
\]
Put \(A=R-Q\), \(B=RQ\). Expand the denominator geometrically in \(A/s^2\), \(B/s^4\), and \(w/s^4\). The normalized coefficients \((4n+1)![w^n]Y(L)\) are sums over \(i,j\ge0\) of
\[
 L^{4n}\frac{A^i B^j L^{2i+4j}}{i!j!}\,
 \frac{(n+i+j)!}{n!}\frac{(4n+1)!}{(4n+2i+4j+1)!}
\]
and the same term with coefficient additionally \(QL^2\) and the final denominator factorial advanced by two. The power series convergence follows either directly by factorial domination for fixed parameters or by uniqueness of the analytic initial-value solution, comparing Taylor coefficients.

Each factor depending on \(n\) is a moment sequence of a finite positive measure on \([0,1]\) after extracting \(L^{4n}\). Pair \((n+k)\), \(1\le k\le i+j\), with \(4n+k+1\), whose shift is \(b=(k+1)/4\le k\). Their ratio equals \(\frac14(1+(k-b)/(n+b))\); the reciprocal is the moment of \(x^{b-1}dx\) on \([0,1]\). Remaining inverse linear factors similarly act as positive moments. Products are realized by multiplying variables; scaled sums are positive measures supported on \([0,L^4]\), with finite mass by the \(n=0\) coefficient. This is a model theorem, not a variable-coefficient result.

## 3. A short pulse defeats the abstract variable criterion

Let \(Q=0\), and let \(R_\varepsilon\ge0\) be smooth, supported in \([1/2-\varepsilon,1/2+\varepsilon]\), with integral 1. Write \(F(w,r)=\sum_{n\ge0} w^n r^{4n+1}/(4n+1)!\). Duhamel gives \(Y(w,x)=F(w,x)+\int_0^x F(w,x-t)R_\varepsilon(t)Y(w,t)\,dt\); it follows by twice differentiating and using \(F''=w\int_0^x(x-t)F(w,t)\,dt\). On the pulse support, uniformly for \(w\) in any fixed compact disk, the operator has sup norm \(O(\varepsilon)\) since \(F(w,0)=0\) and the mass is one. Thus \(Y(w,t)=F(w,t)+O(\varepsilon)\) there. Evaluating at 1 gives locally uniform analytic convergence to \(F(w,1)+F(w,1/2)^2\), hence convergence of each Taylor coefficient.

The fourth-root-of-unity filter on the binomial expansion gives
\[
 (4n+1)![w^n](F(w,1)+F(w,1/2)^2)=1+\frac{1+(-1/4)^n}{8(2n+1)}.
\]
Indeed \(\sum_{k\equiv1\pmod4}\binom{4n+2}{k}=(2^{4n+2}+2^{2n+2}(-1)^n)/4\). For this limiting sequence \(b_n\), \(b_1-2b_2+b_3=-11/2560<0\). A nonnegative-support measure would give \(\int x(1-x)^2\,d\mu\ge0\). The strict violation persists at small positive \(\varepsilon\), so pointwise \(R_\varepsilon\ge Q\ge0\), even with \(R_\varepsilon\) smooth, cannot imply the compact moment theorem.

## 4. Strictly concave analytic physical weights also do not suffice

Define \(M_n(f)=(4n+1)![w^n]S(1)\) using the fixed interval \([0,1]\). Let \(g(x)=\min(x,1-x)\) and \(f_\epsilon=1+\epsilon g\). Because the factors \((t_{j+1}-t_j)^3/6\) integrate the three intermediate uniforms in each gap, \(M_n(f)\) is the expectation of \(\prod_{j=0}^n f(U_{(4j+1)})\) for order statistics from \(4n+1\) iid uniforms. In particular at \(f=1\), all moments are 1. The derivative in \(\epsilon\) there is
\[
 D_n=2N\sum_{j=0}^n\binom{N-1}{4j}
      \sum_{h=0}^{N-1-4j}
       \frac{(-1)^h\binom{N-1-4j}{h}}
        {(4j+h+2)2^{4j+h+2}}, \qquad N=4n+1 .
\]
This follows by symmetry of the anchor ranks and integrating the beta density against \(x\) on \([0,1/2]\). For \(n=1,2,3\) these are \(31/96,369/640,2943/3584\), so \(D_1-2D_2+D_3=-487/53760\). When \(0\le\epsilon\le1\), the remainder in expanding a product of \(k\le4\) factors \(1+\epsilon g\) beyond its linear term is nonnegative and bounded by \(\epsilon^2[(3/2)^k-1-k/2]\). Therefore
\[
 M_1(f_\epsilon)-2M_2(f_\epsilon)+M_3(f_\epsilon)
 \le -\frac{487}{53760}\epsilon+\frac{37}{16}\epsilon^2<0
 \quad(\epsilon=1/1000).
\]
For an analytic strictly concave example replace \(g\) by
\[
 g_\delta(x)=\frac12-\sqrt{(x-\tfrac12)^2+\delta^2},\qquad \delta=10^{-5}.
\]
It is real analytic on a neighborhood of \([0,1]\), \(g_\delta''<0\), and \(\|g_\delta-g\|_\infty\le\delta\). The new \(f\) is positive. Telescoping its \(k\)-fold products bounds the change in each of the three moments by \(4(1+\epsilon/2)^3\epsilon\delta\). The change in their \(1,-2,1\) combination is below \(2\cdot10^{-7}\), whereas its previous upper bound is below \(-6\cdot10^{-6}\). Thus the same shifted-Hankel witness is negative even for positive analytic strictly concave \(f\). If the transformed moments are normalized by a geometric factor \(L^{-4n}\) to unit support, failure still holds, since positive scaling of the variable preserves Stieltjes existence.

This rules out replacing the physical weight by arbitrary concavity, even analytic strict concavity, in the length-seven quartic fixed-boundary normalization strategy. It does not rule out the specific quadratic weight or a direct unnormalized law for BKS.


[Extension of the concavity obstruction to every integer gap at least four](all-gaps.md). Both model proofs and the strict witnesses were independently checked internally. Run `node check.cjs` for exact arithmetic guards.
