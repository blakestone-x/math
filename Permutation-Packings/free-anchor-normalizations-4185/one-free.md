# Integrating just one physical anchor does not rescue the compact factorial

For an integer \(c\ge2\), \(0<u<D<1\), and weights \(f,g>0\) on \([u,D]\), define
\[
 I_n(u,y)=\int_{u<x_1<\cdots<x_n<y}
 \prod_{j=0}^{n}\frac{(x_{j+1}-x_j)^{c-1}}{(c-1)!}
 \prod_{j=1}^{n} f(x_j)\,dx_j,\qquad x_0=u,\ x_{n+1}=y,
\]
\[
 J_n=\int_u^D g(y) I_n(u,y)\,dy,\qquad
 C_n=\frac{(c(n+1))!\,J_n}{c!\,J_0},\qquad
 U=\left(\int_u^D f(x)^{1/c}\,dx\right)^c.
\]
In particular \(C_0=1\). This is the one-free-anchor factorial scale: for constant weights the unnormalized \(J_n\) is proportional to \(D^{c(n+1)}/(c(n+1))!\) at \(u=0\).

**Theorem.** For \(f(x)=x^a(1-x)^b\), \(g(y)=(1-y)^b\), and any of the triples
\[
(c,a,b)=(3,1,2),\quad(3,2,1),\quad(4,1,1),
\]
the sequence \((C_n)\) is not a Stieltjes moment sequence whenever \(0<D\le 1/1000\) and \(0<u/D\le1/1000\). More precisely, \(C_1>U\) in the first and third cases, and \(C_2>U^2\) in the second. An unshifted or shifted adjacent \(2\times2\) Hankel log-convexity test fails at some finite index. Multiplying \(f\) or \(g\) by fixed positive constants does not change any conclusion.

## The support restriction

Put \(V=f^{1/c}\), \(\tau(x)=\int_u^x V\), \(\Lambda=\tau(D)\). The argument requires \(V\) log-concave, true for these weights. On \(u\le x\le y\le D\), the averaged log-linear lower bound gives
\[
 \tau(y)-\tau(x)\ \ge\ (y-x)\sqrt{V(x)V(y)}.
\]
Change each internal variable in \(I_n\) to \(\tau(x_j)\). The two adjacent gap factors cancel the \(V^{c-1}\) Jacobian-weight factor at each interior anchor, leaving the boundary factor \((V(u)V(y))^{-(c-1)/2}\). The remaining elementary Dirichlet integral over the \(n+1\) gaps has value \(\tau(y)^{c(n+1)-1}/(c(n+1)-1)!\). In the last integration set \(t=\tau(y)\); then
\[
 (c(n+1))!\,J_n\ \le\ V(u)^{-(c-1)/2}\ \sup_{[u,D]}\!\big(g V^{-(c+1)/2}\big)\ \Lambda^{c(n+1)}.
\]
The supremum is finite because the window is strictly inside \((0,1)\). Thus \(C_n\le M U^n\) for a fixed finite \(M\ge1\), and any nonnegative probability measure representing \(C_n\) must be supported in \([0,U]\). Also if all adjacent log-convexity tests held, the ratios \(C_{n+1}/C_n\) would be nondecreasing and \(C_n^{1/n}\) nondecreasing, by the arithmetic averages of log ratios and \(C_0=1\). So one value \(C_j>U^j\) forces a finite adjacent failure, not merely a support contradiction.

## Homogeneous exact ratios and transfer to the physical windows

For the comparison model \(u=0\), \(f(x)=x^a\), \(g=1\), set \(d=c+a\). Direct induction from the one-step integral and the beta identity gives
\[
 I_n(0,y)=\frac{y^{dn+c-1}}{(c-1)!\,\displaystyle\prod_{s=1}^n\prod_{r=0}^{c-1}(ds+r)}.
\]
Indeed \(I_0(0,y)=y^{c-1}/(c-1)!\); in the next step the exponent of \(x\) in \(I_{n-1}(0,x)x^a\) is \(dn-1\), giving the beta ratio \(\Gamma(dn)/\Gamma(dn+c)\). Integrating \(y\) adds the divisor \(dn+c\); also \(c!J_0=D^c\) and \(U=((c/d)D^{d/c})^c\). Consequently in the homogeneous model
\[
 \frac{C_n}{U^n}=R_{c,a,n}:=
 \frac{(c(n+1))!\,(d/c)^{cn}}
 {(c-1)!(dn+c)\prod_{s=1}^n\prod_{r=0}^{c-1}(ds+r)} .
\]
The three ratios used here are exact:
\[
 R_{3,1,1}=\frac{64}{63},\qquad
 R_{3,2,2}=\frac{12500}{11583},\qquad
 R_{4,1,1}=\frac{625}{576}.
\]
For example \(R_{c,1,1}=[c/(2c+1)]((c+1)/c)^c\), while \(R_{3,2,1}=125/126<1\), explaining why the mirror gap-three case uses the second moment.

Return to the physical weights, with \(\delta=D-u\). Lower \(J_n\) by replacing each \((1-x)^b\) (including the terminal factor) by \((1-D)^b\), and each \(x^a\) by \((x-u)^a\). The resulting integral is the homogeneous model on \([0,\delta]\), times \((1-D)^{b(n+1)}\). Independently \(c!J_0\le\delta^c\) and \(U\le(c/d)^cD^d\), the latter by replacing \(V\) by \(x^{a/c}\) and extending the integral to zero. Hence on the claimed window
\[
 \frac{C_n}{U^n}\ge R_{c,a,n}(1-D)^{b(n+1)}(1-u/D)^{dn}
 \ \ge\ R_{c,a,n}\left(1-\frac{b(n+1)+dn}{1000}\right).
\]
For the three witnesses the subtracted integers are \(8,13,7\) respectively, and all three lower bounds exceed one. These rational inequalities, the integral evaluations and the support argument prove the theorem; they are not finite numerical conjecture screens.

## General endpoint mechanism

For each real \(a>0\), the same homogeneous formula has \(R_{c,a,n}\asymp n^{(c-1)a/(2(c+a))}\). To see this, apply the Gauss multiplication formula to \(\Gamma(cn+c+1)\), and write
\(\prod_{s=1}^n(ds+r)=d^n\Gamma(n+1+r/d)/\Gamma(1+r/d)\) for \(0\le r<c\). Exponential factors cancel in \(R_{c,a,n}\). The numerator gamma arguments are \(n+1+j/c\), \(1\le j\le c\); the denominator arguments are \(n+1+r/d\), \(0\le r<c\). Subtract the exponent one from \(dn+c\), and use \(\Gamma(n+s)/\Gamma(n+t)\sim n^{s-t}\). Thus one can first take a finite \(n\) with \(R_{c,a,n}>1\). For any positive continuous \(L\) and \(g\) near zero with \(L(0),g(0)>0\), and \(f(x)=x^a L(x)\) with \(f^{1/c}\) log-concave on the windows, the analogous obstruction holds for sufficiently small positive \(D\) and \(u/D\): scale \(x=Dz\) and use continuity or dominated convergence in the fixed \(n\)-fold integral. \(L(0)^n\) and \(g(0)\) cancel against \(U^n\) and the zeroth normalization. This describes the nonuniformity in the approach to a vanishing-weight endpoint; it does not imply failure on sufficiently short intervals about an arbitrary fixed positive \(u\).

## Pattern origins and exact scope

For overlap one with increasing endpoint ranks, \(a\) is the number of ranks below the first rank, \(b\) the number above the last rank, and \(c\) their difference. Order-statistic integration contributes \(x^a/a!\) at the left of one occurrence, \((1-y)^b/b!\) at its right, and the intervening rank integral \((y-x)^{c-1}/(c-1)!\). Multiplying occurrences gives \(f(x)=x^a(1-x)^b/(a!b!)\) at each interior anchor, \(g(y)=(1-y)^b/b!\) at the terminal free anchor; the first-anchor weight at fixed \(u\) cancels in the zeroth normalization. Reflection interchanges \(a,b\) and converts freeing the initial rather than the terminal anchor to the same setup at the opposite physical boundary. The two genuine seven-letter gap types correspond to the three triples listed above, counting both orientations of gap three.

Sources checked: [BKS Part II, Conjecture 10.6](https://arxiv.org/html/2611.12829v1) (actual overlap-one raw packing counts, not a conditional normalization), [Davis's fixed-anchor transfer](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/from-zero/) (ordinary fixed-boundary kernel), [Davis's through-six result](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/six/) (different integrated positive transfer where applicable), and [batch 4173](../fixed-anchor-compact-obstruction-4173/theorem.md) (both endpoints fixed, with \((cn+c-1)!\) normalization). The earlier two-fixed-anchor failure does not imply the present one-free-anchor failure by mixing: the normalizations are different and one integration genuinely changes the moment functional. No direct one-free-anchor boundary obstruction was located in those sources. The actual length-seven raw counts use \((6n+7)!\) at index \(n\), integrate both physical endpoints and have a different normalization. This is **not a counterexample to Conjecture 10.6**, to all-orders positivity of any whole-domain integrated law, or to the fixed-positive-endpoint short-window finite positivity result. It specifically prohibits an all-interval conditional positive compact law for this one-free-anchor factorial construction.

**Independent cold audit.** A separate reviewer reconstructed the beta and gamma formulas, the exact constants, and the moment-law arguments. The audit passed. This is internal verification, not external peer review. Run `node check.cjs` for the three rational obstruction witnesses and 315 exact prefix checks at the homogeneous threshold; the checks are not proof dependencies.
