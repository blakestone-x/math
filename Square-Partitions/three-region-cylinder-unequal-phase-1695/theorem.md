# The unequal-volume phase diagram for three regions on a finite cylinder

## 1. Statement

On the flat cylinder $C_H=(0,1)\times(\mathbb R/H\mathbb Z)$ the two walls are free. Prescribe three positive labeled areas, in increasing order
$$
a\le b\le H-a-b,\qquad a\ge1/\sqrt3 .
$$
For measurable partitions minimize $L=\frac12\sum_i P(E_i;C_H)$, so an internal boundary counts once. No connectivity, regularity or equilibrium assumptions are imposed. For wall separation $w$ first normalize lengths by $w$ and areas by $w^2$.

Put
$$
c=\frac{\pi}{6}+\frac{\sqrt3}{4},\qquad
g=\frac{\pi}{6}-\frac{\sqrt3}{4},\qquad
\Phi=cH+\frac{4a}{H}.
$$

**Theorem.** If $\Phi>3$, the minimum is $3$ and only transverse strips minimize. If $\Phi\le3$, define the scalar $b_{\rm crit}=b_{\rm crit}(H,a)$ as follows. On the interval $a\le B\le a+0.011$, the strictly increasing half-chain length $\mathcal L(H,a,B)$ of §2 satisfies
$$
\mathcal L(H,a,a)=\Phi,\qquad
1.08<\partial_B\mathcal L(H,a,B)<1.20 .
$$
There is exactly one $b_{\rm crit}$ on that interval with $\mathcal L(H,a,b_{\rm crit})=3$. Then:

* If $b<b_{\rm crit}$, the minimum is $\mathcal L(H,a,b)$ and only the unequal-pressure half-chains of §2 (including the equal-pressure limit) minimize.
* If $b>b_{\rm crit}$, the minimum is $3$ and only transverse strips minimize.
* If $b=b_{\rm crit}$, both families, and no others, minimize at length $3$.

Strips have the prescribed widths across the full wall separation, in any cyclic order. In a half-chain the two smaller labels are the consecutive wall cells and the largest fills the remainder. Use either wall, both periodic orientations and all common translations of the pattern. Any ties in area permit all corresponding choices of the labels. Statements are modulo null sets. The scalar $b_{\rm crit}$ may exceed the largest possible second-smallest volume $(H-a)/2$; it is defined using a comparison family, not a new restriction on the data.

This completes the unequal-smallest branch left undetermined by the [three-region comparison, batch 1671](../sharp-three-region-cylinder-transition-1671/theorem.md), denoted T below. For instance, at the same circumference $H=1.748$ and smallest area $.578$, the triple $(.578,.582,.588)$ has only half-chain minimizers whereas $(.578,.583,.587)$ has only strips. These follow directly from the derivative bounds and $\Phi$; no numerical optimization is needed.

The shape itself is half of a standard chain on doubling across the free wall. The point is to compare it globally even when its two pressures differ and the minimum is strictly above T's lower bound. See [sources and scope](sources.md).

## 2. The comparison chain

By T, §1, the case $\Phi>3$ is settled. Assume $\Phi\le3$ henceforth. Since $H\ge3a$, $\Phi$ increases with $H$ at fixed $a$. We have
$$
1.732<H<1.78,\quad .57735<a<.581,\quad \Phi>2.9901 .
\tag{1}
$$
For construction only, let $A=a$, $a\le B\le a+.011$; it is harmless if $B$ exceeds the remaining area. Write $p=H/2$.

For $0\le\xi\le.007$ put
$$
\theta_1=\pi/6-\xi,\quad\theta_2=\pi/6+\xi,\quad
\alpha=2\sin\theta_1,\quad\beta=2\sin\theta_2,\qquad
h=(\alpha+\beta)/2=\cos\xi .
$$
Use the segment functions
$$
G(\theta)=\frac{\theta-\sin\theta\cos\theta}{4\sin^2\theta},\quad
G_i=G(\theta_i),\qquad
J(\xi)=2G(\xi),\qquad G(0)=0 .
$$
Here $G(\theta)$ is the area cut off by a circular arc of unit chord and central angle $2\theta$. For a variable $x\in[0,.018]$, put
$$
T_1=p-x,\quad T_2=p+x,\quad
d=\frac{A+B-G_1T_1^2-G_2T_2^2}{H}.
$$
First for each $\xi$ solve
$$
x=\tan\xi\left(\sqrt3 p+\frac{p^2-x^2}{2d}\right). \tag{2}
$$
Next solve for $\xi$ by
$$
B-A=2dx+G_2T_2^2-G_1T_1^2-4d^2 J(\xi). \tag{3}
$$
Both equations have unique solutions in the indicated intervals, proved below. Write
$$
r_*=\alpha/T_1,\quad l_*=\beta/T_2,\quad
M_*=r_*-l_*=\sin\xi/d .
$$
The last equality for $M_*$ is exactly (2). In particular $M_*\ge0$. The length used in the statement is
$$
\mathcal L(H,A,B)=T_1\frac{\theta_1}{\sin\theta_1}
+T_2\frac{\theta_2}{\sin\theta_2}
+2d\frac{\xi}{\sin\xi}, \tag{4}
$$
with the continuous convention at zero.

To draw the chain against the wall $x=0$, now using $x$ as a Cartesian coordinate, place junctions at $(d,0),(d,T_1)$ modulo $H$. The outer loop consists of arcs bulging to the right, one on each consecutive interval of length $T_i$ with midpoint $y_i$. With $r_1=r_*, r_2=l_*$, their equations are
$$
x=d+\frac{\sqrt{1-r_i^2(y-y_i)^2}-\cos\theta_i}{r_i}.
$$
The two seams from the wall to the junctions are
$$
y=-\int_x^d\frac{M_* u}{\sqrt{1-M_*^2u^2}}\,du,\qquad
y=T_1+\int_x^d\frac{M_*u}{\sqrt{1-M_*^2u^2}}\,du
\quad(0\le x\le d).
$$
All curves fit: $.56<d<.61$, $.848<T_i<.91$, $1.08<r_i<1.20$, $M_*<.013$ by the estimates below. The bulges have height below $.14/1.08$ and either seam's vertical displacement is less than $.005$. Integration gives the two areas
$$
A=dT_1+G_1T_1^2+2d^2J(\xi),\qquad
B=dT_2+G_2T_2^2-2d^2J(\xi). \tag{5}
$$
Indeed their sum and difference are the defining equations; the seam integral $\int_0^d M_*u^2/\sqrt{1-M_*^2u^2}\,du$ equals $d^2J(\xi)$. Their boundary lengths give (4). At equal areas the construction has $\xi=0$, $T_1=T_2=p$, $d=A/p-gp$, hence is precisely T's half-chain of length $\Phi$.

### Construction guards

Here are details to avoid an implicit assumption of chain uniqueness. The identity
$$
G(\theta)=\int_{-1/2}^{1/2}
\frac{2\sin\theta\,u^2}{\sqrt{1-4\sin^2\theta\,u^2}}\,du
$$
gives $0<G'(\theta)<.27$ on the interval of the two angles, by differentiation and $\int_{-1/2}^{1/2}u^2du=1/12$. Also $J(\xi)=\int_0^1\sin\xi\,u^2/\sqrt{1-\sin^2\xi\,u^2}\,du$. Thus
$$
.987<\alpha,\beta<1.013,\quad .088<G_i<.093,\quad
0\le J<.0024,\quad 0<J'<.34 .
$$
For the $G_i$ bounds use $G(\pi/6)=g$. Throughout the box for (2),
$$
.56<d<.61,\qquad |d_x|<.20,\qquad |d_\xi|<.25
$$
by direct differentiation at fixed $A,B,H$. Writing $K$ for the parenthesis in (2), these give
$$
2.10<K<2.26,\qquad |K_x|<.29,\qquad |K_\xi|<.32.
$$
Since $\tan\xi<.0071$, (2) is a contraction into $[0,.018]$. Its solution depends smoothly on the parameters and
$$
x'(\xi)=\frac{\sec^2\xi\,K+\tan\xi\,K_\xi}{1-\tan\xi\,K_x}\in(2,2.4).
$$
Consequently the total derivative $|d'(\xi)|<.8$. The right side of (3) starts at zero and has derivative at least
$$
2(.56)(2)-2(.018)(.8)-8(.61)(.8)(.0024)-4(.61)^2(.34)>1.6 .
$$
Here the derivative of $G_2T_2^2-G_1T_1^2$ is nonnegative. Thus the value at $.007$ exceeds $.011$, proving existence, uniqueness and smooth dependence, with one-sided derivatives at endpoints. The radius and seam bounds above now follow.

### Why the critical area is scalar

For $s=H-t$ put
$$
I(r,t)=\int_{-t/2}^{t/2}\sqrt{1-r^2u^2}\,du,\quad
F(M,z)=\int_0^z\sqrt{1-M^2u^2}\,du ,
$$
and define
$$
W(r,l,t,z)=rA+lB+I(r,t)+I(l,s)+2F(r-l,z)-z(rt+ls).
$$
At $(r_*,l_*,T_1,d)$ this equals (4), and all four partial derivatives vanish. In fact $I_r(r_*,T_1)=-G_1T_1^2$, $F_M(M_*,d)=-d^2J$, so the two pressure derivatives vanish by (5). The $t$ derivative is $\cos\theta_1-\cos\theta_2-dM_*=\sin\xi-dM_*=0$, and the $z$ derivative is $2\cos\xi-\alpha-\beta=0$. The value follows by integration or by equality in the four tangent tests of §4 below. Differentiating along the constructed family at fixed $H,A$ therefore gives $\partial_B\mathcal L=l_*\in(1.08,1.20)$. In view of (1), $\mathcal L(H,a,a+.011)>3$, proving the asserted scalar switch exists. In particular
$$
\frac{3-\Phi}{1.20}\le b_{\rm crit}-a\le\frac{3-\Phi}{1.08}.
$$

## 3. Reduction to two seams, with tighter guards

First use exact-area polygonal networks in the convention of T, §2. For the global lower bound and all limiting equality cases it suffices to consider
$$
L\le3.0001 .
$$
Use the reduction of [T, §§2–4](../sharp-three-region-cylinder-transition-1671/theorem.md), including its [crossing lemma](../sharp-three-region-cylinder-transition-1671/bands.md). A crossing branch before or after repair costs at least three, and sequences in that branch tending to three approach transverse strips after a subsequence. In the repaired case the cost saved tends to zero and hence the changed area tends to zero by T, §3. The only remaining branch consists of a winding face and two disk faces $X,Y$ on the other wall, with two connecting seams. No assumption that the outer loop is a graph is made.

Use $\sigma$ for T's length saved in recoloring, $\delta$ for its largest counted area loss, and $A'_X,A'_Y$ for the two surviving disk areas. Let $X$ have the smaller of these two labels' **original** prescribed areas. Then $A'_X\ge a-\delta$, $A'_Y\ge b-\delta$. Label the junctions so that the positively oriented outer loop has $X$ arc first and $Y$ arc second, of signed periodic increments $t,s$ with $t+s=H$. Write their lengths $e_X,e_Y$ and their endpoint horizontal coordinates $z_0,z_1$ measured from the disk wall. As in T,
$$
.63<t,s<1.10,\quad e_X,e_Y<1.10,\quad z_0+z_1\le1.27,\qquad
|\mu_0|=|1/t-1/s|<.68 .
$$
The estimate (5) of T gives
$$
\begin{aligned}
.01>L-\Phi\ \ge\
&\ \sigma/2+.01\mu_0^2+Q_0\\
&+(A'_X-a+\delta)/t+(A'_Y-a+\delta)/s ,
\end{aligned} \tag{6}
$$
where $Q_0$ is the length-minus-test-integral error for the four fields in that proof. Thus
$$
\sigma<.02,\qquad \delta\le2\sigma^2/\pi\le.013\sigma,\qquad b-a<.011 .
$$
In particular if $b-a\ge.011$, only the crossing branch need be considered. For the remaining argument set $A=a$, $B=b$ and construct the comparison of §2. Put
$$
P=A'_X-A+\delta+A'_Y-B+\delta .
$$
Both summands are nonnegative and $P\le.011$ by (6).

We improve the guard on $\mu_0$ before changing the tests. On either outer arc with increment $t_i$ ($t$ or $s$), write $y_m$ for the midpoint of the endpoint ordinates in a lift. The unit test in T is $V=(-\phi,\sqrt{1-\phi^2})$, $\phi=(y-y_m)/t_i$. Along the arc,
$$
|\phi|\le e_i/(2t_i)<.88
$$
by the sum of the distances in $y$ to the two endpoints, and on at least one arc the bound is $.64$ since $t_i\ge H/2$ on that arc. With arclength parametrization $\gamma$, the integral of $|\gamma'-V|^2$ equals twice the arc error. The derivative of $x-t_i\sqrt{1-\phi^2}$ vanishes in direction $V$ and its gradient has norm $1/\sqrt{1-\phi^2}$. Since the square root is equal at both endpoints, Cauchy–Schwarz on each arc yields
$$
Q_0\ge\frac{2-.88^2-.64^2}{2(1.10)}(z_0-z_1)^2 .
$$
It follows that $|z_0-z_1|<.17$, each $z_j\le.72$, and $z_0^3+z_1^3\le.72^3+.55^3<.54$.

In T, §4, the loss on the two seams is therefore at most
$$
\frac{.54\mu_0^2}{3(1+\sqrt{1-.68^2})}<.105\mu_0^2
$$
for $\mu_0\ne0$, and zero at zero. The available gain there is at least $.21\mu_0^2$. Thus in (6) replace $.01\mu_0^2$ by $.105\mu_0^2$. This gives $|\mu_0|<.31$, $|t-p|=ts|\mu_0|/2<.123$ and
$$
.74<t,s<1.02,\qquad 1/t+1/s<2.4. \tag{7}
$$
The last follows by convexity using $t+s>1.732$ and $\min(t,s)>.74$.

## 4. A two-pressure comparison

Set
$$
r=\alpha/t,\quad l=\beta/s,\quad M=r-l,\quad
\Delta=t-T_1,\quad D_j=z_j-d,\quad
K_t=r_*/t+l_*/s .
$$
These are tests on the *actual* polygonal arcs; only the dimensionless angles come from the comparison chain. By (7),
$$
r,l>.96,\quad r+l<2.44,\quad |M|<.35,\quad
M-M_*=-K_t\Delta,\quad 2.4<K_t<2.88. \tag{8}
$$
Indeed $|M|\le|\mu_0|+.013(1/t+1/s)$, and $K_t>1.08\cdot4/H$.

On the $X$ arc use the unit vector $(-\phi,\sqrt{1-\phi^2})$ with $\phi=r(y-y_m)$ and on the $Y$ arc use the analogous field with $l$. Both satisfy $|\phi|<.76$ since $|\phi|\le1.013(1.10)/(2\cdot.74)$. On the seams directed from the wall to junctions $0,1$ use
$$
(\sqrt{1-M^2x^2},Mx),\qquad
(\sqrt{1-M^2x^2},-Mx)
$$
respectively. Let $Q$ denote the sum of the four length-minus-test-integral errors, all nonnegative.

To check the signs, write $J_X,J_Y$ for the two outer arc integrals $\int x\,dy$ and $b_0,b_1$ for the seam integrals with the indicated orientations. Then $A'_X=J_X+b_0-b_1$ and $A'_Y=J_Y+b_1-b_0$. The test on $X$ integrates by parts to
$$
rJ_X+I(r,t)-\frac{\alpha}{2}(z_0+z_1).
$$
The $Y$ test gives $lJ_Y+I(l,s)-\beta(z_0+z_1)/2$. The seam sum is $F(M,z_0)+F(M,z_1)+M(b_0-b_1)$, giving exactly the two volume terms with pressures $r,l$. Put
$$
\Psi=rA+lB+I(r,t)+I(l,s)
+\sum_{j=0}^1\big[F(M,z_j)-hz_j\big],\qquad Z=Q+P+\sigma .
$$
Thus
$$
L=\Psi+Q+\sigma +r(A'_X-A)+l(A'_Y-B)
\ \ge\ \Psi+.95 Z. \tag{9}
$$
Here the area terms are at least $.96P-(r+l)\delta$ and $\delta\le.013\sigma$.

### A convexity margin with the endpoints held near the comparison

For $0\le z\le.72$ and $|M|\le.35$, direct differentiation gives
$$
\begin{aligned}
|F_{zz}(M_*,z)|&\le.0002,\\
|F_{Mz}(M_*,z)|&\le.007,\\
|F_{MM}(M,z)|&\le z^3/[3(1-.35^2\cdot .72^2)^{3/2}].
\end{aligned}
$$
Indeed $F_z=\sqrt{1-M^2z^2}$, $F_{MM}=-\int_0^z u^2(1-M^2u^2)^{-3/2}\,du$. First expand in $M$ at fixed $z_j$, then estimate the constant and linear terms at $d$. Since $F_z(M_*,d)=h$ and $z_0^3+z_1^3<.54$, the sum of the two $F-hz$ terms is bounded below by
$$
\begin{aligned}
2[F(M_*,d)-hd]+2F_M(M_*,d)(M-M_*)
&-.101(M-M_*)^2\\
&-.007|M-M_*|\sum_j|D_j|-.0001\sum_j D_j^2 .
\end{aligned} \tag{10}
$$

The first two terms of (10), together with the nonsummed part of $\Psi$, are a function of $t$ of the form
$$
\frac{\alpha(A-2d^2J)}{t}
+\frac{\beta(B+2d^2J)}{H-t}
+\text{an affine function of }t .
$$
Here $J=J(\xi)$; $I(\alpha/t,t)$ and $I(\beta/s,s)$ are linear in the corresponding increments. At $t=T_1$ the value is $\mathcal L$ and the derivative is zero, since this is the first-order expansion of $W(\alpha/t,\beta/s,t,d)$ in the seam term and all its derivatives vanish at the comparison. The exact reciprocal remainder, using (5), is therefore
$$
\Delta^2\left[
\frac{r_*(d+G_1T_1)}t+\frac{l_*(d+G_2T_2)}s
\right]\ge .56K_t\Delta^2 .
$$
As $.56(2.4)-.101(2.88)^2>.5$, (8)–(10) imply
$$
L-\mathcal L\ge .95Z+.5\Delta^2
-.021|\Delta|\sum_j|D_j|-.0001\sum_jD_j^2. \tag{11}
$$

### Controlling the endpoints without assuming graph arcs

On the $X$ arc the function
$$
x-\frac{\sqrt{1-r^2(y-y_m)^2}-\cos\theta_1}{r}
$$
has gradient orthogonal to the unit test and of norm at most $1/\sqrt{1-.76^2}$. As in §3 its oscillation is at most $2.3\sqrt{Q_X}$, where $Q_X$ is the $X$ arc's error. The function equals $z_j$ at either corresponding endpoint. Integrating against $dy$ and using total vertical variation at most $1.10$ gives
$$
|J_X-tz_j-G_1t^2|\le2.53\sqrt{Q_X}
$$
for **either** $j$. The reference integrand in $y$ has a primitive, so backtracking is harmless. Similarly $|J_Y-sz_j-G_2s^2|\le2.53\sqrt{Q_Y}$. Adding, the actual seam integrals cancel. Since $J_X+J_Y=A+B+P-2\delta$, (5) yields
$$
\begin{aligned}
|D_j|
&\le\frac{P+2\delta+2.53\sqrt{2Q}}{H}
 +.186|\Delta|\\
&\le 2.2\sqrt Z+.2|\Delta| .
\end{aligned}
$$
For the last bound use $P+\sigma<.04$, $\delta\le.013\sigma$ and $(P+2\delta)/H\le.6(P+\sigma)\le.12\sqrt{P+\sigma}$. Substitution in (11), with $2\sqrt Z|\Delta|\le Z+\Delta^2$, proves the uniform estimate
$$
\boxed{\ L-\mathcal L\ \ge\ .8Z+.4(t-T_1)^2.\ } \tag{12}
$$
This estimate charges both the actual length saved by recoloring and any excess of the two assigned volumes over the two smallest ones, without assuming the original faces were connected by label.

## 5. Equality and all measurable partitions

For exact-area polygonal partitions we have proved the following. A partition of cost at most $3.0001$ either lies in a transverse crossing branch with cost at least three, or has $b-a<.011$ and satisfies (12). This proves the desired lower bounds on that class, including the case $\Phi=3$.

Use the exact-area periodic approximation of [batch 1677, §4](../sharp-universal-cylinder-strip-threshold-1677/theorem.md): measurable finite-perimeter partitions admit such finite networks converging in measure and in length with each prescribed area held exactly. The construction uses the periodic seam argument of T, §5, the [polyhedral density theorem](https://arxiv.org/abs/2105.14530) and local area and vertex corrections, not 1677's numerical area restriction. All labels here have fixed positive area. Since strips cost three, any candidate of cost at most three is eventually approximated within the budget above. Infinite length cannot minimize. This proves the same lower bound without any connectivity or regularity assumptions.

Suppose a minimizer is obtained as such a limit. Pass to a subsequence with fixed branch, wall and label roles. In the transverse branch the limit has cost three, and T's [crossing lemma](../sharp-three-region-cylinder-transition-1671/bands.md) gives only transverse strips as already noted. In the chain branch the comparison (4) is admissible, so the excess in (12) must tend to zero. Consequently
$$
\sigma,\delta,P,Q\to0,\qquad
t\to T_1,\quad s\to T_2,\quad z_0,z_1\to d .
$$
The total area reassigned in the repair tends to zero by T, §3. The original disk labels therefore have precisely the two smallest areas, by $P\to0$ and the ordered nonnegative differences in its definition.

We justify the shape conclusion explicitly. Choose lifts with the first junction at a bounded ordinate and pass to a subsequence on which its phase converges. The two arcs and two seams have bounded lengths; their constant-speed parametrizations on $[0,1]$ have uniformly convergent subsequences with lengths converging as well. For a curve $\gamma$ of length $\ell$ and its corresponding test field $V$ in §4,
$$
\int_0^1|\gamma'-\ell V|^2
=2\ell\left(\ell-\int_\gamma V\cdot d\gamma\right)\longrightarrow0.
$$
The fields along the curves converge uniformly by (7)–(8) and the established bounds on their arguments. Thus the limits solve the tangent equations, with positive lengths since the two outer increments and the limiting seam endpoint coordinates are positive. The outer arcs have strictly increasing ordinate, and their horizontal derivative with respect to ordinate is $-r_i(y-y_i)/\sqrt{1-r_i^2(y-y_i)^2}$. The seams have increasing horizontal coordinate and slope $\pm M_* x/\sqrt{1-M_*^2x^2}$. The endpoints now give exactly the four curves of §2.

As in T, §5, close the lifted disk boundaries by their intervals on the wall. The disk lifts fix which copies of the seam endpoints are joined; in particular the wall segment is in the lift, not an arbitrary choice between two cyclic arcs. The boundaries converge uniformly to the two simple disk boundaries just computed. The winding numbers about points off those limiting boundaries eventually agree by straight-line homotopy, giving convergence in area on a bounded region and hence in measure after projection modulo $H$. Therefore no further minimizing configurations occur. The competitors explicitly attain the stated costs, which completes the classification.

All decimal inequalities in the proof are rational guards. Run `python3 -IB check.py` and compare [replay.txt](replay.txt); the checks certify constants and the strict examples, not the analytic comparison or its topological inputs.
