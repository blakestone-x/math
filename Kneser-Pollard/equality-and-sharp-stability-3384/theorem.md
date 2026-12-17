# Equality, defect and sharp stability for the Kneser–Pollard model

This is a separate consequence of [the all-threshold theorem](https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md). It uses the same hypotheses and notation. The argument is analytic; finite enumerations are optional checks only. The equality tests below concern the period \(H=\operatorname{Stab}(S_t)\) of the top popular sumset, not a possibly larger stabilizer of \(S_u\).

## 1. An exact error identity for the finite trial model

In the finite symmetric model of Theorem 2, write \(d_0(x)\) for the degree in the model relative to the specified coordinate. Regard all points as tagged by their coordinate. Let \(\mathcal E\) be the set of holes and \(\mathcal L\) the set of outliers, of respective sizes \(E,L\). Define:

* \(R\) is the sum, over all zero-sum model triples containing at least one hole, of their numbers of holes minus one.
* For \(x\in\mathcal L\), \(b(x)\) counts model neighbor pairs of \(x\) with at least one missing entry.
* \(J\) counts actual zero-sum triples having at least two outliers.

Then
\[
\begin{aligned}
(u-L)(h-E-u)-F_t
={}&\sum_{x\in\mathcal E}(M-d_0(x))+R\\
&+\sum_{x\in\mathcal L}\bigl(d_0(x)-M-h\bigr)
 +\sum_{x\in\mathcal L}(E-b(x))+J .
\end{aligned} \tag{1}
\]
Indeed the actual count with no outliers equals the model count minus the sum of the hole degrees plus the overcount \(R\). The count with exactly one outlier equals the sum of the outlier model degrees minus the sum of \(b(x)\). Add \(J\) and use \(\sigma=2M+h+L-E,\ T_0=M(M+h)\).

All terms are nonnegative integers. The degree deviations are multiples of \(h\) since model coordinates are \(H\)-periodic. Also \(b(x)\le E\), as each hole eliminates at most one neighbor pair at \(x\). Thus equality in the refined product bound is equivalent to all of the following:

1. Each hole has model degree \(M\), and no zero-sum model triple contains two holes.
2. Each outlier has model degree \(M+h\); for each such outlier every hole eliminates a model neighbor pair, and the eliminated pairs are distinct.
3. No actual zero-sum triple contains two or more outliers.

In particular, if the refined slack is below \(h\), then every hole and outlier already has the indicated extremal model degree.

## 2. Pair equality and the canonical completion

For Theorem 1 put \(X=S_t\), \(u=t-M\); write \(E_A=U\setminus A,\ E_B=V\setminus B,\ L_A=A\setminus U,\ L_B=B\setminus V\), so \(\rho=|E_A|+|E_B|,\ \ell=|L_A|+|L_B|\). Every retained \(H\)-coset in \(U\) has more than \(u\) actual points of \(A\), every other one fewer than \(u\). This follows from \(h-\rho>u>\ell\). Thus the filled sets \(U,V\) are uniquely determined, even when the two popular levels have different periods.

For a first-coordinate point put \(d_0(x)=|(x+V)\setminus X|\), and for a second-coordinate point use \(U\) instead. In (1) use \(C=-(G\setminus X)\) as in the proof of Theorem 1; it has no errors. Therefore
\[
\begin{aligned}
 (u-\ell)(h-\rho-u)-D={}&
 \sum_{\text{holes}}(M-d_0(x))+\sum_{\text{outliers}}(d_0(x)-M-h)\\
 &+n(E_A,E_B)+n(L_A,L_B)\\
 &+\ell\rho-n(L_A,E_B)-n(E_A,L_B),
\end{aligned} \tag{2}
\]
where \(n(Y,Z)\) counts pairs in \(Y\times Z\) whose sum lies outside \(X\). For \(X=G\) we have \(M=\ell=0\) and the formula holds directly. For infinite groups apply the same finite quotient as in Theorem 1: all participating points lie in \(A+H,B+H\), so their sums and tests against \(X\) are preserved.

Consequently, besides the extremal model degrees, refined equality requires and suffices that all hole–hole and outlier–outlier pairs across the two coordinates sum into \(X\), and that every outlier–hole pair has different coordinate tags and sums outside \(X\). The last condition includes that if both error types occur then all outliers lie in one coordinate and all holes in the other.

In the scalar inequality one has
\[
 D=u(h-u)\quad\Longleftrightarrow\quad A,B\ \text{are both }H\text{-periodic}.
\]
Indeed any error strictly reduces the product. Conversely if the inputs are periodic then both error counts are multiples of \(h\) and strictly below \(h\), so are zero. Formula (2) gives equality.

## 3. Sharp stability as a function of the total number of edits

Let \(v=\min(u,h-u)\), \(w=\max(u,h-u)\), \(k=\ell+\rho\). Then \(0\le k\le h-2\), and
\[
 D\le
 \begin{cases}
 v(w-k),&0\le k\le w-v,\\
 \left\lfloor(h-k)^2/4\right\rfloor,& w-v\le k\le h-2.
 \end{cases} \tag{3}
\]
To prove this, maximize the product of the two positive integers \(u-\ell,h-u-\rho\) with sum \(h-k\) and respective caps \(u,h-u\). They are optimal as close to equal as allowed by the smaller cap. In particular a nonperiodic pair loses at least \(v\) from the scalar bound (whenever errors are possible), and for scalar slack \(s_*=u(h-u)-D\),
\[
 \ell\le \left\lfloor\frac{s_*}{h-u}\right\rfloor,\qquad
 \rho\le\left\lfloor\frac{s_*}{u}\right\rfloor.
\]
These follow directly by bounding one factor of the refined product by its cap.

All the products, and hence (3), are sharp for every allowed integer parameter. Given \(h\ge2\), \(M=mh\) with \(m\ge0\), \(1\le u<h,\ 0\le\ell<u,\ 0\le\rho<h-u\), take a finite abelian \(H\) of order \(h\) and
\[
 G=H\times\mathbb Z/(m+2)\mathbb Z,\qquad U=V=G\setminus H
\]
identifying \(H\) with the zero slice. Add any \(\ell\) elements of \(H\) to \(U\) to form \(A\), and delete any \(\rho\) elements of \(V\) to form \(B\). The filled counts equal \(M+h\) on \(H\) and \(M\) off \(H\); the actual counts are at least \(M+h-\rho>t\) on \(H\), at most \(M+\ell<t\) off it. Thus \(X=H\), with stabilizer exactly \(H\). Each deleted point has filled degree \(M\) outside \(X\), each added point has filled degree \(M+h\), and every added–deleted pair sums outside \(X\). Equivalently computing the off-level mass directly,
\[
 \sum_{z\notin H} r_{A,B}(z)=M(M+h)-\rho M+\ell(M+h-\rho).
\]
It follows that \(D=(u-\ell)(h-\rho-u)>0\), as claimed.

## 4. The \(9/8\) threshold

[Grynkiewicz and Wang, §2.1](https://arxiv.org/html/2601.17922v1#S2.SS1) explain the significance of the \(9/8\) threshold and the prior obstruction to improving it. The numerical theorem makes their conditional implication unconditional. When \(h\le t\), write \(t=mh+u\), \(m\ge1\). Then
\[
 D\le u(h-u)
   =\frac{tu-(m+1)u^2}{m}
   \le\frac{t^2}{4m(m+1)}
   \le\frac{t^2}{8}.
\]
Equality at the last bound requires and suffices, under the stated hypotheses, that \(m=1,\ u=t/4,\ h=3t/4\) and both inputs be \(H\)-periodic. Thus \(D>t^2/8\) forces \(h>t,\ u=t\), and the reduced-level core is the actual top-level core. The strict cutoff cannot be weakened to equality: take the construction of §3 with \(m=1,\ h=3d,\ u=d,\ \ell=\rho=0\), for any positive integer \(d\). Then \(t=4d,\ D=t^2/8,\ X=H\). To have two nonempty subsets of \(A,B\) whose sum is \(H\), each must lie in a single \(H\)-coset. This requires at least \(2h>t\) total deletions rather than fewer than \(t\).
