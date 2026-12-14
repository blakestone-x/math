# All transitions on rays of prescribed three-area partitions in rectangles (3084)

## Abstract

For arbitrary positive areas in a free-wall rectangle, a three-wall Y is optimal on at most one interval of a fixed-ratio ray. It appears as an interval of strict optimality precisely above a universal small-to-middle area ratio \(q_*\); at \(q_*\) it ties at just one point. We determine every phase in order, including two other distinguished ratios, prove strict derivative drops and piecewise analytic transition curves, and exhibit four consecutive strict phases on a single fixed-fraction ray. A pressure bound controls the entire three-wall chart, including its small-area end.

## 1. Setup and theorem

Scale the short side to one. In \((0,W)\times(0,1)\), \(W\ge1\), prescribe three positive label areas \(m\le n\le l,\ m+n+l=W\). Minimize half the sum of their relative perimeters among labeled BV partitions modulo null sets, with no connectivity restriction. Walls are free. We use the unrestricted selection theorem of [3079], which also specifies the drawings. The value depends only on \(m,n\) subject to these constraints.

Write
\[
 q=m/n\in(0,1],\quad n=m/q,\quad
 \beta=\pi/6,\quad \alpha=1/\pi,\quad K=\sqrt{4\pi/3-\sqrt3},
 \quad g=\pi/6+\sqrt3/4,\quad m_0=K^{-2},\quad m_1=(2-g)/2 .
\]
A **ray** holds \(q\) fixed and increases \(m>0\). Every such pair of areas is allowed by taking \(l\ge n\) sufficiently large. For fixed label fractions \(p\le p'\le p''\) summing to one use \(q=p/p'\), \(m=Wp\), hence retain only \(m\ge p\). The normalized diagram changes back to a physical rectangle by multiplying lengths and areas by the short side and its square, respectively.

Use these four entries and their exact costs:

* \(C\), the **corner entry**, cost \(C(m,n)=\sqrt n\,f(q)\) where
  \[
    f(q)=\min\{F(1,q),\sqrt\pi(1+\sqrt q)\}.
  \]
  Here \(F(A,B)\) is the adjacent-wall Y length in [3079, §3][3079], with corner area \(A\), one-wall area \(B\). Use that Y for \(q<\tau\), separate quarters for \(q>\tau\), both at \(q=\tau\), where \(.2920970946<\tau<.2920970947\).
* \(Y\), the **three-wall Y**, cost \(\Lambda(m,n)\) of [3079, §4][3079]; its stem lies between the two smallest labels. Take \(+\infty\) outside the inverse chart.
* \(P\), the **cap Y**, cost \(1+K\sqrt m\).
* \(S\), **strips**, cost 2. Write \(U(m)=\min\{1+K\sqrt m,2\}\).

In particular \(Y\) means the three-wall geometry, not all one-junction partitions. We allow the corner score at every \(n\) for algebraic comparison: for \(n\ge\alpha\) it exceeds \(U(m)\) by [3079, (6)][3079] and \(K<\sqrt\pi\). No inadmissible drawing is thereby added.

Define
\[
 u(q)=f(q)-K\sqrt q,\qquad
       a(q)=q/u(q)^2,\qquad b(q)=1/u(q)^2 .
\]
At \(m=a(q),\ n=b(q)\), the corner and cap scores agree. Let
\[
 q_0=1/\chi,\qquad
        1.580196077<\chi<1.580196078 ,
\]
where \(\chi\) is the terminal crossover denoted by \(R(m_0)\) in [3053, (2)][3053]. Below \(R(q)\) denotes instead the upper **mass** at fixed ratio.

**Theorem.** The equation
\[
                 \Lambda(a(q),b(q))=1+K\sqrt{a(q)}                       \tag{1}
\]
has exactly one root \(q_*\), with
\[
 .0583647247<q_*<.0583647248,\qquad 0<q_*<\tau<q_0<1 .
\]
For \(q>q_*\) there are unique numbers \(L(q)<a(q)<R(q)\) given by
\[
 \begin{array}{ll}
 \Lambda(m,m/q)=C(m,m/q),&0<m<a(q)\quad (m=L(q)),\\
 \Lambda(m,m/q)=U(m),&m>a(q)\quad (m=R(q)).
 \end{array}                                                           \tag{2}
\]
Set \(L(q_*)=R(q_*)=a(q_*)\). The full list in increasing \(m\) is as follows. Arrows show the transition locations.

\[
\begin{array}{c|l}
 q & \text{successive strict entries and transitions}\\ \hline
 0<q<q_* & C\xrightarrow{a(q)}P\xrightarrow{m_0}S\\
 q=q_* & C\xrightarrow{a(q)}P\xrightarrow{m_0}S
                  \quad(Y\text{ also at }a(q))\\
 q_*<q<q_0 & C\xrightarrow{L(q)}Y\xrightarrow{R(q)}P\xrightarrow{m_0}S\\
 q=q_0 & C\xrightarrow{L(q)}Y\xrightarrow{m_0}S
                  \quad(P\text{ also at }m_0)\\
 q_0<q\le1 & C\xrightarrow{L(q)}Y\xrightarrow{R(q)}S .
\end{array}                                                             \tag{3}
\]
At a transition take both neighboring entries and exactly the indicated extras. Within \(C\), the tie at \(\tau\) applies throughout its winning interval, including its endpoint. Thus at \(q=\tau,\ m=L(\tau)\) both corner types and \(Y\) coexist. At \(q=q_0\) one has \(R(q_0)=m_0\). No omitted type occurs at a triple tie.

Take every rectangle isometry, including the exchange of axes only for the square, and every label assignment consistent with the areas, also when areas coincide. The adjacent-wall Y allows either order of its two sides at each corner, not just isometric copies. Whenever two quarters win, **every** choice of two distinct corners fits. The geometry, including the order of the strips and the cap and stem placements, is otherwise exactly as in [3079]. For a fixed-fraction ray simply intersect (3) with \(m\ge p\), retaining ties at the initial endpoint if present. Strictness refers to the entry, not a unique labeling or placement.

**Regularity.** At every switch the derivative of the minimum in \(m\) along the ray has a strict downward jump, hence also in \(W\) for fixed positive fractions at interior switches. The curves \(L,R\) on \([q_*,1]\) are continuous and strictly increasing. The companion \(L(q)/q\) strictly decreases; \(R(q)/q\) strictly increases to \(q_0\) and strictly decreases thereafter. These curves are real analytic on the open pieces cut by \(\tau\) for \(L\) and \(q_0\) for \(R\), with finite one-sided derivatives at the ends. The slope of \(L\) jumps up at \(\tau\), and that of \(R\) jumps down at \(q_0\). In particular
\[
          L(1)=\tfrac14(\sqrt\pi-\sqrt{\pi-2g})^2,\qquad R(1)=m_1 .
\]

## 2. Corner and cap crossing

Let \(f\) be as above. On its two smooth pieces,
\[
              f'(q)>\frac K{2\sqrt q},\qquad f(q)-2q f'(q)>0.         \tag{4}
\]
For the adjacent-wall entry the first follows from the strictly increasing squared scaled pressure \(Z\) starting at \(K^2/4\) in [3079, §3][3079]. The second is \(2F_A(1,q)>0\) by degree-\(1/2\) homogeneity. For two quarters both are direct. The inequalities also hold one-sidedly at \(\tau\). Thus \(u\) increases from its limit \(\sqrt\pi\) to \(2\sqrt\pi-K\), \(a\) strictly increases and \(b\) strictly decreases. More explicitly
\[
     a'=(u-2q u')/u^3>0,\qquad b'=-2u'/u^3<0 .
\]
Consequently
\[
       0<a\le b<\alpha<m_0,\qquad b\ge(2\sqrt\pi-K)^{-2}>.25 .
\]
At fixed \(q\), \(C(m,m/q)=c\sqrt m\) with \(c=f(q)/\sqrt q>K\). The equality with \(P\) occurs at \(m=(c-K)^{-2}=a(q)\). Therefore the better non-\(Y\) score is \(C\) until \(a\), then \(P\) until \(m_0\), then \(S\), with the specified ties.

## 3. The three-wall chart and a uniform pressure inequality

For reference use [3079, §§4–6][3079] at separation 1, writing
\[
\begin{gathered}
 J(v)=v/\sin v,\quad M(v)=(v-\sin v\cos v)/(2\sin^2v),\quad
 J(0)=1,\quad M(0)=0,\\
 \mu=M(\beta),\qquad \nu=M(2\beta),\qquad
 .18<\mu<.182,\qquad .4<\nu<.41 .
\end{gathered}
\]
For \(0<x<1,\ 1/2\le y<1\), put \(z=1-y,\ t=2y-1\),
\(\delta=\arctan(t/(\sqrt3+2yz/x)),\ v_\pm=\beta\pm\delta\). Then
\[
\begin{aligned}
 n=A&=xy+y^2 M(v_+)-x^2 M(\delta),\\
 m=B&=xz+z^2 M(v_-)+x^2 M(\delta),\\
 T&=m+n,\qquad
 \Lambda=xJ(\delta)+yJ(v_+)+zJ(v_-),\\
 d\Lambda&=p_A\,dn+p_B\,dm,\qquad
 p_A=\sin v_+/y,\quad p_B=\sin v_-/z,\quad p_B-p_A=\sin\delta/x .
\end{aligned}                                                           \tag{5}
\]
The inverse is unique and analytic locally by its nonsingular Jacobian. At \(y=1/2\) use local analytic continuation across the symmetric axis; the formulas have removable singularities at zero arguments.

### 3.1. One open interval on each ray

For a fixed \(q\), write \(m=\omega T,\ \omega=q/(1+q)\). The allowable values of \(T\) form a single open interval. Indeed, by the range test in [3079, §4][3079] require \(\mu/2<T<1+\nu\) and the following bounds on \(B/T\).

* For \(T<\mu\), the excluded lower endpoint is \(z^2/(y^2+z^2)\) with \(T=\mu(y^2+z^2)\). It falls from \(1/2\) to 0. Thus the lower threshold in \(T\) is \(\mu(1+q)/(1+\sqrt q)^2\). For \(\mu\le T\le\nu\) the lower endpoint is zero; above \(\nu\) it is \(\mu(T-\nu)^2/T\), strictly increasing.
* The upper endpoint is \(1/2\), included for \(T<1+\mu/2\). At and above that threshold it is excluded and equals \(B(1,y)/T\) with \(T=A(1,y)+B(1,y)\). It strictly decreases since \(T\) increases and \(B(1,y)\) strictly decreases with \(y\) by the derivative estimates of [3079, §4][3079], also valid at \(x=1\).

These constraints give the claimed interval, including for \(q=1\). At its low end \(x\to0,\ y\to1/(1+\sqrt q)\), with limiting length \(J(\beta)=\pi/3\) strictly above the two-quarter score \(\sqrt{\pi\mu}\), hence above \(C\). At the high end either \(x\to1\), giving length greater than 2, or \(y\to1\) with \(x\to x_0>0\). Then \(m\to\mu x_0^2\), and the length tends to \(J(2\beta)+x_0 J(\beta)>1+K x_0\sqrt\mu\). These limits follow from (5), or by considering subsequences as in [3079, §5][3079]. Both give strict exclusion against \(U\).

The central pair \(m=a,\ n=b\) always belongs to the interval. Indeed \(.25<T<2\alpha<.637\), so only the lower bound when \(T>\nu\) could interfere. There \(m=T-b>\nu-\alpha>.08\), whereas \(\mu(T-\nu)^2<.011\).

### 3.2. A sharp scaled pressure bound on the formal chart

On this entire chart,
\[
               0<p_A\le1,\qquad
               m p_B^2<\tfrac12+\mu/4<K^2/4 .                        \tag{6}
\]
For the first use \(p_A=\cos\delta\,(1-zt/(\sqrt3 x+2yz))\), from (5). Put
\[
        s=\sin\delta,\qquad d=xp_B=xp_A+s,\qquad e=zp_B=\sin(\beta-\delta).
\]
Then \(0\le s<1/2,\ d<1+s,\ e\le 1/2-.866s\). Convexity of \(M\) and concavity of the sine on \([0,\beta]\) yield
\(M(\delta)\le\mu\delta/\beta\le2\mu s\).
Thus
\[
 m p_B^2=de+e^2 M(v_-)+d^2 M(\delta)
   < (1+s)(1/2-.866s)+\mu(1/2-.866s)^2+2\mu s(1+s)^2=:P(s).
\]
Here \(P(s)\le P(0)=1/2+\mu/4\): the polynomial quotient
\((P(s)-P(0))/s\) is a convex quadratic, negative at both endpoints 0 and \(1/2\). This proves (6), with sharp first upper constant on the formal chart as \(y=1/2,\ x\uparrow1\). No assertion of sharpness on the smaller winning set is needed.

## 4. One critical ratio

Let \(G(q)=\Lambda(a(q),b(q))-1-K\sqrt{a(q)}\). It is continuous, and by (4)–(6)
\[
       G'(q)=\big(p_B-K/(2\sqrt a)\big)a'(q)+p_A b'(q)<0 .           \tag{7}
\]
This applies also on either side of the corner switch. The small-\(q\) limit inferior is positive: (5) gives \(\Lambda\ge T+\pi/4\) by [3079, (10)][3079], and \(a\to0,\ b\to\alpha\) with \(\alpha+\pi/4>1\). At \(q=1\), \(\Lambda=2a+g<1+K\sqrt a\) with \(a=(2\sqrt\pi-K)^{-2}\), using \(y=1/2\). Thus there is exactly one root.

Here are exact rational witnesses for the bracket in §1. In each row use \(v=\tan(\theta/2)\) in the adjacent-wall formulas [3079, (3)][3079]. If those unit-radius areas are \(A_c,B_c\) and length \(D_c\), take \(q=B_c/A_c\) and \(f(q)=D_c/\sqrt{A_c}\). Both \(q\)'s are in the claimed bracket and below \(\tau\). Evaluate (5) at the indicated test junction:
\[
\begin{array}{ccc|ccc}
 v & x & y & B & A & \Lambda(B,A)\\\hline
 .116501925405 & .123580507500 & .875654137267
                       & <a & <b & >1+K\sqrt a\\
 .116501925473 & .123580507570 & .8756541371853
                       & >a & >b & <1+K\sqrt a
\end{array}
\]
The segments joining the central and test pairs are in the inverse chart: both endpoints are strictly ordered and their sums are between \(.32\) and \(.34\), inside \((\mu,\nu)\). By (5) the test length therefore bounds the central length from below in the first row, from above in the second. These opposite strict signs and (7) prove the bracket, without an approximate root assumption.

## 5. Monotone comparisons on either side

Until \(m=a(q)\) one has \(T\le a+b<.637\). On the chart the identity
\[
   E:=\Lambda-2n p_A-2m p_B
     =(\sqrt3/2-x)\cos\delta-\tfrac12 t\sin\delta
\]
follows from (5), equivalently [3079, (11)][3079]. It is strictly positive here: the bound from the tangent line of \(M\) in [3079, §6][3079] is
\[
             E/\cos\delta\ \ge\
             g-T+\big(.09+1/6-1/(2\sqrt3)\big)t^2>0 .
\]
Therefore \(d(\Lambda/\sqrt m)/dm=-E/(2m^{3/2})<0\) along this portion of the ray, whereas \(C/\sqrt m=c\) is constant.

From \(a(q)\) onward, \(\Lambda-U\) strictly **increases** as long as the chart is defined. To prove this, put \(\rho=1/q=n/m\). At fixed ray ratio the slope of \(\Lambda\) is
\[
             p_B+\rho p_A=\frac{\sin(\beta-\delta)}z
                               +\rho\frac{\sin(\beta+\delta)}y .
\]
For fixed \(y,\rho\) this expression is positive and concave in \(\delta\) on \([0,\arctan(t/\sqrt3)]\), since its second derivative is its negative. At zero it is \(1/(2z)+\rho/(2y)\ge(1+\sqrt\rho)^2/2\) by Cauchy. At the other endpoint it is \((1+\rho)\cos\delta\ge\sqrt3(1+\rho)/2\). Both bounds exceed
\[
             \frac K2\big(\sqrt\pi(1+\sqrt\rho)-K\big)
                 \ \ge\ \frac{K(c-K)}2=\frac K{2\sqrt a}.            \tag{8}
\]
For the first bound set \(w=1+\sqrt\rho\) and use
\(w^2-K\sqrt\pi\,w+K^2>0\) by \(\pi<4\). For the second put \(r=\sqrt\rho\); the quadratic
\(\sqrt3(1+r^2)-K\sqrt\pi(1+r)+K^2\)
is positive and increasing for \(r\ge1\), as checked at 1. The right side of (8) bounds both baseline slopes for \(m\ge a\), including the one-sided slopes at \(m_0\).

At the lower and upper ends of the chart, §3 gives strict losses against the relevant alternatives. At the central point \(a\) the two comparisons both have the sign of \(G\). Thus:

* If \(G>0\), \(Y\) never wins. If \(G=0\), \(Y\) ties only at \(a\).
* If \(G<0\), there is exactly one root on each side as in (2), with strict \(Y\) optimality between and no \(Y\) minimizer outside the closed interval.

To determine the upper phase, evaluate at \(m=m_0>a\). This lies in the terminal range of [3053, §§1 and 8][3053], regardless of the size of \(n=m_0/q\). The three-wall entry beats, ties, or loses to the baseline according as \(\rho<\chi,\ \rho=\chi,\ \rho>\chi\). In the last case a missing chart also counts as a loss. This proves all the orderings in (3).

## 6. Boundary regularity, slope drops and placements

At the switch \(C\) to \(Y\), the comparison via \(E>0\) gives a strictly larger slope for \(C\) than for \(Y\). At \(Y\) to \(U\), (8) gives a strictly larger slope for \(Y\), including at \(m=m_0\). At \(C\) to \(P\) the slope falls from \(c/(2\sqrt m)\) to \(K/(2\sqrt m)\), and at \(P\) to \(S\) from \(K/(2\sqrt m)\) to zero. This proves strict jumps also at the stated triple ties: at \(q_*\) the slope of the isolated \(Y\) lies strictly between the neighboring slopes; at \(q_0\) the same holds for the cap slope. At \(\tau\), the two corner scores coincide along the ray, with identical radial slopes. Multiplication by \(p>0\) converts slopes to derivatives in \(W\).

We give the boundary shapes explicitly. At a lower tie define \(H=\Lambda-C\) in coordinates \(m,n\). Then
\[
                  H_m<0,\qquad H_n<0 .
\]
Indeed \(C_m\ge K/(2\sqrt m)>p_B\) by (4) and (6). Also \(n<b(q)<\alpha\) at \(L(q)<a(q)\), with \(n=b(q)<\alpha\) at \(q_*\). Thus \(C_n=\sqrt\pi/(2\sqrt n)>1\) for two quarters. For the adjacent-wall Y, (3)–(4) of [3079] give \(C_n=1/r_c>1\), since the corner radius \(r_c\) satisfies \(r_c^2<1/2\) there. Use \(p_A\le1\). Both derivative signs hold one-sidedly at the corner switch. At an upper tie take \(H=\Lambda-U\); here
\[
           H_n=p_A>0,\qquad H_m<0\text{ on the cap side},
                         \quad H_m>0\text{ on the strip side}
\]
by (6). In both comparisons the derivative along the ray, \(H_m+H_n/q\), is nonzero by the preceding slope tests.

For a transition \(m=h(q)\), \(n=h(q)/q\), implicit differentiation gives
\[
       h'=\frac{m H_n}{q^2(H_m+H_n/q)},\qquad
       (h/q)'=-\frac{n H_m}{q(H_m+H_n/q)} .                          \tag{9}
\]
The signs prove the claimed strict monotonicities. The analytic implicit function theorem applies on each stated open piece and on the respective continued branches up to each endpoint. At \(q=1\) use analytic extension through \(y=1/2\); at \(\tau\) and \(q_0\) the two adjacent formulas match in value with nonzero radial derivatives. At \(q_*\), (7) and the strict radial signs at the common point give
\[
                  L'(q_*+)<a'(q_*)<R'(q_*+) .
\]
Indeed for either \(H\), differentiating its central value gives \(G'\); the difference between the transition derivative and \(a'\) equals \(-G'/(H_m+H_n/q_*)\). Thus the branches enter their required sides and these continuations are the actual unique roots. The same local reasoning applies at the internal changes of formula: the lower comparison uses the specified side of \(\tau\); at \(q_0\) both continued upper roots increase through \(m_0\), so the cap formula is the correct one below and strips above. This proves continuity and finite one-sided derivatives everywhere claimed.

To check the two internal slope changes, [3079, §3][3079] shows that the gain of the adjacent-wall entry over two quarters has strictly negative derivative at the positive zero. Thus \(f'\) jumps down at \(\tau\). At a lower tie \(C_n=(f-2qf')/(2\sqrt n)\) jumps up there, whereas the radial derivative of \(C\) is just \(C/(2m)\), continuous along the tie. In (9) the numerator for \(L'\) jumps down with a continuous negative denominator, so \(L'\) jumps up. For \(R'\) at \(q_0\) the numerator is continuous and positive; the positive denominator jumps up as \(U'\) drops to zero, so \(R'\) jumps down.

At \(q=1\), \(y=1/2\) and \(\Lambda=2m+g\). Solving the lower equality with \(2\sqrt{\pi m}\) using the smaller root and the upper equality with 2 gives the endpoint values in §1. The lower root is below \(.12<a(1)\); the upper is \(m_1>m_0\); both lie in the chart. If two quarters win, \(q\ge\tau\), so \(m\le L(q)\le L(1)<.12\). Their cost is at most \(1+K\sqrt{.12}<\pi/2\). Hence their radii sum, twice that cost divided by \(\pi\), is strictly below 1, proving the claim about all corners. All other fit and exclusion statements, including no pinches, collapsed arms or extra components at a transition, are those of [3079].

## 7. Actual rays and scope

For fixed fractions \((1,2,17)/20\), the ratio \(q=1/2\) is between \(\tau\) and \(q_0\). At the square, the two quarters cost \(\sqrt\pi(\sqrt{1/20}+\sqrt{1/10})<1\), while each spanning geometry costs at least 1. Thus the square lies **strictly before** \(L(q)\). The four strict phases as the rectangle lengthens are
\[
            \text{two quarters}\ \to\ Y\ \to\ P\ \to\ S
\]
with strictly ordered widths \(1<20L(1/2)<20R(1/2)<20m_0\). For \((1,10,189)/200\) one has \(q=1/10\in(q_*,\tau)\) and the separate quarters already cost below 1 at the square. The adjacent-wall Y is cheaper still, giving the other four-phase sequence with this corner type first. No ray has more than four consecutive strict entries.

Run `python3 -IB verify.py | diff -u replay.txt -` for rational interval enclosures, including the witnesses of §4. The checker does not substitute for the global selection theorem, the monotonicity arguments or the transition analysis. Exact source pins are in [sources.tsv](sources.tsv).

This extends the high-mass part of the ray analysis in [3053] to all positive area ratios and all widths, using the unrestricted value and geometry prescription of [3079]. We make no claim of historical priority, external peer review or quantitative stability.

[3053]: https://github.com/blakestone-x/math/blob/9206ed30b3565c7377de7b2a47da0c741bbcbe66/equal-area-square-partitions/three-area-phases-above-cut-floor-3053/theorem.md
[3079]: https://github.com/blakestone-x/math/blob/d8ea520ce19bb4e64b811c26f945bd78655b7c9d/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
