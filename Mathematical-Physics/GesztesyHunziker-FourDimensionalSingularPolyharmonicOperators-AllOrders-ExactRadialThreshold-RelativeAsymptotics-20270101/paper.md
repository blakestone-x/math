# Exact essential self-adjointness threshold of singular polyharmonic operators in four dimensions at every order

## Abstract

We determine the essential self-adjointness region of $\big((- \Delta)^m+c|x|^{-2m}\big)|_{C_c^\infty(\mathbb R^4\setminus\{0\})}$ for every positive integer $m$ and every real $c$. It is exactly a half-line beginning at the radial threshold: zero for $m=1$, and a positive explicitly characterized coupling for $m\ge2$. This answers the general threshold questions (4.26)–(4.27) of Gesztesy and Hunziker in dimension four for all orders, complementing our two- and three-dimensional companion results and extending the source's previously known lowest orders. A special feature of the four-dimensional radial channel is that at zero coupling one indicial root already lies on the critical line. We treat this endpoint explicitly and prove that every nonzero coupling crossing has the requisite monotone direction on each coupling-sign half-line. All nonradial positive coupling crossings are strictly below the radial threshold for $m\ge2$; the $m=1$ zero threshold is handled separately. The angular comparison is analytic in orders at least sixteen and in the entire unbounded angular tail; 480 remaining comparisons are certified using exact rational Sturm root counts. The threshold has the relative asymptotic $\log(c_m^{(4)}/(2m^2/\pi)^{2m})=(-\pi^2/6+\pi^4/180)m^{-3}+O(m^{-5})$, whose first correction is negative, in contrast to the planar and three-dimensional cases. No assertion is made for all higher spatial dimensions.

## 1. Statement

Consider, in $L^2(\mathbb R^4)$,
$$
\mathcal L_{m,4}(c)=
\left((- \Delta)^m+c|x|^{-2m}\right)\big|_{C_c^\infty(\mathbb R^4\setminus\{0\})},
\qquad m\in\mathbb N,\ c\in\mathbb R.
\tag{1}
$$
The source [1, §4, Eqs. (4.26)–(4.27)] asks whether the essential self-adjointness region in a given order and dimension is a half-line and whether its starting point is the radial threshold. The unrestricted assertion is false, as shown by [1] in dimension twenty and order five. The source proves the positive assertions in lowest orders $m=1,2,3$, but the four-dimensional all-order problem is distinct. The two- and three-dimensional all-order results were obtained in companions [2,3]; in dimension three the radial relative asymptotic was already established by He [5].

**Theorem 1.** For every order $m\ge1$, (1) is essentially self-adjoint if and only if $c\ge c_m^{(4)}$, where $c_1^{(4)}=0$. For $m\ge2$, let $y_m>0$ be the unique solution of
$$
\arctan(2m/y_m)+2\sum_{j=1}^{m-1}\arctan(2j/y_m)=\pi .
\tag{2}
$$
Then
$$
c_m^{(4)}
=y_m\sqrt{y_m^2+4m^2}\prod_{j=1}^{m-1}(y_m^2+4j^2).
\tag{3}
$$
This is exactly the radial threshold. For $m\ge2$, every positive real coupling with a nonradial indicial root on the line $\operatorname{Re}z=-1/2$ is strictly below $c_m^{(4)}$. At $m=1$ there are no nonradial positive critical-line crossings, and every angular channel is essentially self-adjoint at $c=0$.

**Theorem 2.** As $m\to\infty$,
$$
\log\frac{c_m^{(4)}}{(2m^2/\pi)^{2m}}
=\left(-\frac{\pi^2}{6}+\frac{\pi^4}{180}\right)m^{-3}
+O(m^{-5}).
\tag{4}
$$
In particular $c_m^{(4)}\sim(2m^2/\pi)^{2m}$. Since $\pi^2<30$, the displayed first correction is negative: unlike the planar and three-dimensional cases, the leading approximation lies above the true threshold for all sufficiently large orders.

## 2. Indicial reduction

By [1, Proposition 4.1 and Eqs. (4.4)–(4.12)], (1) is essentially self-adjoint exactly when every angular half-line channel $\ell\in\mathbb N_0$ in $L^2((0,\infty),dr)$ is. In dimension four its indicial polynomial is
$$
D_{m,4,\ell}(c;z)=(-1)^m\prod_{j=1}^m
(z-\ell-2j+\tfrac12)(z+\ell-2j+\tfrac52)+c .
\tag{5}
$$
The criterion is exactly $m$ roots, with multiplicities, of real part at most $-1/2$, with all other $m$ roots strictly to the right. For each fixed channel, the middle ordered root real part tends to $m-1/2$ at $c\to-\infty$ and to $-\infty$ at $c\to+\infty$, [1, Eqs. (4.9)–(4.10)]; the source's paired-root identity (4.8) therefore implies eventual failure and eventual essential self-adjointness, respectively. We will bound every positive coupling crossing, not assume monotonicity of individually ordered roots.

The product in (5) is centered at $m-1/2$. With $w=z-(m-1/2)$ and real auxiliary angular parameter $l$, set
$$
b_j(l)=l+2j-m,\qquad d_j(l)=b_j(l)^2-m^2,\qquad j=1,\ldots,m .
\tag{6}
$$
Its centered form is $(-1)^m\prod_j(w^2-b_j(\ell)^2)$. On the critical line $z=-1/2+iy$, i.e. $w=-m+iy$, this is
$$
P_l(y)=\prod_{j=1}^m(y^2+d_j(l)+2imy).
\tag{7}
$$
A crossing has real $c=-P_\ell(y)$. It suffices to take $y\ge0$ by conjugation. The operator channels are integer $\ell$; real $l$ is used only for comparison.

For $y>0$, define the continuous unreduced phase and log modulus
$$
F(y,d)=\sum_j\arg(y^2+d_j+2imy),\qquad
G(y,d)=\sum_j\log|y^2+d_j+2imy|,
\tag{8}
$$
where each argument lies in $(0,\pi)$. The condition for a positive coupling is phase an odd multiple of $\pi$ and $c=e^G$. Each factor modulus strictly increases with $y>0$, since its squared modulus has derivative $4y(y^2+d_j+2m^2)>0$. At fixed angular parameter $F\to0$ as $y\to\infty$. If a positive-$y$ crossing of positive coupling exists, there is a largest positive $y$ with $F=\pi$ by continuity, and its modulus dominates every other positive crossing including a possible one at zero height. When none exists, the zero-height crossing must be tested directly.

## 3. Exact radial crossing dynamics

At $l=0$ the list $b_j=2j-m$ runs from $2-m$ to $m$. Therefore $d_j<0$ for $j<m$, while $d_m=0$. The modulus and phase derivatives for $y>0$ are, writing $q=y^2,\ x_j=q+d_j,\ v=2my,\ A_j=x_j^2+v^2$,
$$
F_y=2m\sum_j(d_j-q)/A_j<0,\qquad
G_y=2y\sum_j(q+d_j+2m^2)/A_j>0.
\tag{9}
$$
The radial phase tends to $(m-\tfrac12)\pi$ at $y\downarrow0$, since the last factor has argument tending to $\pi/2$, the others to $\pi$. It decreases strictly to zero at infinity. For $m\ge2$ its initial value exceeds $\pi$, so there is a unique positive phase-$\pi$ root and its modulus is the largest radial positive coupling crossing. For $m=1$ the phase is below $\pi$ throughout, so there are no nonzero positive radial crossings.

At any real coupling crossing with $y>0$, the product is $P_0(y)=-c\ne0$, since its factors have nonzero imaginary parts. By (9),
$$
D'_z(c;z)=P'_0(y)/i=-c(F_y-iG_y)\ne0,\qquad
\operatorname{Re}\frac{dz}{dc}=\frac{F_y}{c(F_y^2+G_y^2)}
\tag{10}
$$
on the locally analytic simple root, obtained by the implicit function theorem. This is strictly negative at positive $c$ and strictly positive at negative $c$; the conjugate root has the same direction. Thus all positive coupling crossings move roots right-to-left as the coupling increases, and all negative coupling crossings move roots left-to-right. There are finitely many: strict phase monotonicity allows only finitely many integer multiples of $\pi$, and distinct heights give distinct coupling magnitudes. The count of roots on or left of the line includes the boundary roots at each crossing. At positive crossings it thus agrees with the count just after, and at negative crossings with the count just before.

It remains to handle zero height, which is different here from dimensions two and three. Because $d_m=0$, $P_0(0)=0$; thus $y=0$ occurs only at $c=0$. By the explicit roots of (5) at zero coupling and $\ell=0$, these are $2j-1/2$ and $2j-5/2$ for $1\le j\le m$. Precisely one of them lies on the line ($z=-1/2$), none lies strictly left, and that boundary root is simple. Equivalently the derivative of the centered product with respect to $w$ at $w=-m$ is
$$
2m\prod_{j<m}d_j\ne0
$$
with sign $(-1)^{m-1}$. Thus no other root can move across the line near $c=0$. In particular the left-side count at sufficiently small positive $c$ is either zero or one (one when $m$ is odd and zero when it is even, since $dz/dc$ has sign $(-1)^m$). At $c=0$ the count including the boundary root is exactly one.

For $c<0$, (10) and eventual failure at sufficiently negative $c$ imply failure everywhere on the negative half-line: the count is nonincreasing and at every negative crossing the boundary-root convention gives the count before. For $m\ge2$, zero and sufficiently small positive couplings also fail, whereas sufficiently large positive couplings have count $m$. As $c>0$ increases, the count is nondecreasing and every crossing is strictly in the leftward direction. Hence it first reaches $m$ at the last positive crossing and stays there, with equality already included at the crossing. More explicitly it could not reach $m$ before that last crossing, because another leftward crossing would then violate the eventual count $m$, as there are no rightward crossings for positive couplings. For $m=1$, the count is one at zero and there are no positive crossings, so zero is the radial threshold. These arguments exclude a hidden earlier essential self-adjointness island in the radial channel.

The positive threshold formula for $m\ge2$ follows by factoring
$$
P_0(y)=\prod_j (y+i(m+b_j(0)))(y+i(m-b_j(0)))
=y(y+2mi)\prod_{j=1}^{m-1}(y+2ji)^2 .
$$
Each pair has sum of arguments in $(0,\pi)$ at $y>0$, including the pair with one zero offset. Thus the full phase condition $F=\pi$ is (2), and the modulus is (3). We use these exact radial thresholds in the angular comparison.

## 4. Comparison tools

The common-imaginary-part phase estimates from [2,3] apply unchanged to the present offsets. We recall them for completeness. For $q,x_j,v,A_j$ defined above, at any real tuple $d_j\ge-m^2$ and $y>0$,
$$
F_{d_j}=-v/A_j,\quad G_{d_j}=x_j/A_j,\quad
F_y=2m\sum_k(d_k-q)/A_k,\quad
G_y=2y\sum_k(q+d_k+2m^2)/A_k .
\tag{11}
$$
Hence
$$
\begin{aligned}
x_jF_y+vG_y
&=2m\sum_k
\frac{(q+d_j)(d_k-q)+2q(q+d_k+2m^2)}{A_k}\\
&=2m\sum_k
\frac{q^2+q(3d_k-d_j+4m^2)+d_jd_k}{A_k}.
\end{aligned}
\tag{12}
$$
If $q\ge\max d_k$, the first numerator is at least $4q(d_k+m^2)\ge0$, because $d_k-q\le0$, $q+d_j\le2q$. If $q>\max d_k$ then $F_y<0$ and along the root $F=\pi$ the implicit derivative
$$
\frac{dG}{dd_j}=\frac{x_jF_y+v G_y}{A_jF_y}\le0
\tag{13}
$$
is strict provided some $d_k+m^2>0$ (which is the case here in large orders). A second sufficient condition making (12) strictly positive for every $y>0$, with no requirement on the sign of $F_y$, is $d_k>0$ and $3d_k-d_j+4m^2\ge0$ for all pairs.

For $m\ge16$ and offsets bounded by $-m^2\le d_j\le24m^2$, the largest positive phase-$\pi$ root is on the high-$y$ branch $y>5m$. Indeed, each factor at $5m$ has positive real part at most $49m^2$ and imaginary part $10m^2$. Thus
$$
F(5m,d)\ge m\arctan(10/49)>\pi,
$$
using $\arctan x\ge x-x^3/3$ and $\pi<22/7$, exactly as in [2]. For $y\ge5m$ the phase decreases strictly to zero by (11), so its root above $5m$ is smooth in such tuples and (13) applies along any continuous interpolation of them.

## 5. Bounded-angular comparison in large orders

Fix $m\ge16$, $0\le\ell\le4m$. The integer offset list $b_j(\ell)$ in (6) changes by deleting $\ell-m+2$ and adding $\ell+m+2$ when $\ell$ increases by two. The absolute value of the added term is strictly larger than that of the deleted one; all other terms remain unchanged. After sorting absolute values (allowing repetitions), there is therefore a coordinatewise weak increase and a strict increase in at least one coordinate. All sorted squared offsets $d_j$ lie in $[-m^2,24m^2]$, since $|b_j|\le5m$. Interpolate from the parity class's initial list to any later list of the same parity. The phase root remains above $5m$ by §4, and (13) gives strict decrease of its modulus whenever the list changes. In particular the even angular momenta are bounded by the radial channel, and odd momenta are bounded by the first angular channel. It suffices to compare $\ell=1$ with $\ell=0$.

For this first step use the continuous shift $l\in[0,1]$ in (6). Relative to the symmetric planar base list $b_j^*=2j-m-1$ from [3], this has $b_j(l)=b_j^*+s$ with $s=l+1\in[1,2]$. In particular $|b_j(l)|\le m+1\le17m/16$, hence $b_j^2\le(6/5)m^2$ (since $(17/16)^2<6/5$). On the largest phase-$\pi$ branch $q>25m^2$. At each point let
$$
\Lambda=\frac{vG_y}{-F_y}
=2q\frac{\sum_k(q+b_k^2+m^2)/A_k}{\sum_k(q-b_k^2+m^2)/A_k}.
$$
The denominators are positive, and the indicated ratio is at least one. It is at most
$(1+11/125)/(1-1/125)=136/124$, using $b_k^2\le(6/5)m^2\le6q/125$. Hence
$$
2q\le \Lambda<\tfrac94 q,\quad
\tfrac{24}{25}q\le x_j\le \tfrac{101}{100}q,\quad
b_j^2\le q/20,\quad v^2\le4q^2/25 .
\tag{14}
$$
The same last three bounds hold when any scalar $b$ varies in $[-m-1,m+1]$ with $x=q+b^2-m^2$, holding $q,v,\Lambda$ fixed at the given curve point.

Define the odd scalar function
$$
\varphi(b)=\frac{b(x-\Lambda)}{x^2+v^2},\qquad x=q+b^2-m^2.
$$
On $|b|\le m+1$ its derivative is strictly negative. The numerator over $(x^2+v^2)^2$ is
$$
(x-\Lambda)(x^2+v^2)+2b^2(-x^2+2\Lambda x+v^2).
\tag{15}
$$
Using (14), the first term is at most
$-\tfrac{99}{100}(\tfrac{24}{25})^2q^3<-\tfrac9{10}q^3$.
Dropping $-x^2$, the second term is no larger than
$$
\frac{q}{10}\left(2\cdot\frac94\cdot\frac{101}{100}q^2+\frac4{25}q^2\right)
<\tfrac12 q^3.
$$
The sum is strictly negative. The bounds are uniform along the first-step shift.

By (13), rewritten as $(x_j-\Lambda)/A_j$, the full derivative of the log modulus along this phase-level curve is
$$
\frac{d}{dl}G(y(l),d(l))=2\sum_j\varphi(b_j^*+s),\qquad s=l+1>0.
\tag{16}
$$
At each curve point $\varphi$ is the same odd decreasing function across all indices. Pair the symmetric base numbers $t,-t$. The shifted pair contributes
$\varphi(t+s)+\varphi(-t+s)<\varphi(t)+\varphi(-t)=0$,
since $s>0$; all relevant arguments stay in the proved interval. The optional base zero also contributes a strictly negative term. Thus (16) is strictly negative, and the first angular crossing is strictly below the radial one. The parity comparison and the largest-crossing criterion in §2 finish every $1\le\ell\le4m$ for $m\ge16$.

## 6. Entire unbounded angular tail

The tail comparison in [2,3] is applicable without change to (6); we give the precise conditions and its proof. For real $l\ge4m$, all $b_j>0$, $l-m\le b_j\le l+m$, $d_j>0$, and $d'_j(l)=2b_j>0$. Also
$$
b_j^2\le(l+m)^2\le3(l-m)^2+2m^2\le3b_k^2+2m^2.
$$
This is $3d_k-d_j+4m^2\ge0$, so the second sufficient condition of §4 holds and (12) is strictly positive for every $y>0$.

The phase strictly decreases in $l$ at fixed $y>0$, because $F_l=\sum d'_j F_{d_j}<0$, and tends to zero as $l\to\infty$. At $l=4m$ the phase tends to zero at both $y=0$ and infinity, since the offsets are positive. Write
$$
J=\{y>0:F(y,d(4m))\ge\pi\}.
$$
If $J$ is empty no positive crossing can occur anywhere in the angular tail, including at zero height where all factors are positive. Otherwise $J$ is compact, and each $y\in J$ gives a unique real $l(y)\ge4m$ with $F(y,d(l(y)))=\pi$. Along an interval component of $J$, the implicit derivative is
$$
\frac{d}{dy}G(y,d(l(y)))=\frac{G_yF_l-G_lF_y}{F_l}>0,\qquad
G_yF_l-G_lF_y=-\sum_j\frac{d'_j(vG_y+x_jF_y)}{A_j}<0 .
\tag{17}
$$
The strictly increasing property follows from (11)–(12) and $F_l<0$, without assuming a sign for $F_y$. At the right endpoint of each component (including an isolated point), continuity gives $F(y,d(4m))=\pi$, for otherwise the component would extend to the right. Thus $l(y)=4m$ there. The modulus at every point of the component is at most that at its right endpoint, itself at most the modulus at the largest point of $J$ because the fixed-$l=4m$ modulus increases with $y$. This also works for disconnected $J$. Positive crossings of higher odd-multiple phase at any $l$ are bounded by its largest phase-$\pi$ root, by §2.

Hence the largest positive crossing anywhere in $l\ge4m$ is at most that at $4m$, or none occurs if none occurs at $4m$. For $m\ge16$, §5 proves this boundary comparison strictly below radial. For all smaller orders the same tail proof reduces the remaining comparisons to $1\le\ell\le4m$.

## 7. Small-order exact finite certificate and global conclusion

For $1\le m\le15,\ 1\le\ell\le4m$, the exact polynomial certificate uses the method in [2,3] with the present angular offsets. Let $X=4y^2,\ D_j=(2\ell+4j-2m)^2-4m^2$. Then
$$
4^mP_\ell(\sqrt X/2)=\prod_j(X+D_j+4im\sqrt X)=R_{m,\ell}(X)+i\sqrt X I_{m,\ell}(X).
$$
The integer polynomials start from $R=1,I=0$ and update by
$$
R_{\rm new}=(X+D_j)R-4mXI,\qquad I_{\rm new}=4mR+(X+D_j)I.
$$
The squared modulus polynomial
$$
L_{m,\ell}(X)=\prod_j[(X+D_j)^2+16m^2X]
$$
is strictly increasing on $X\ge0$, because every factor is nonnegative and increasing there, positive for $X>0$, with derivative $2X+2D_j+16m^2>0$. Each positive-height crossing requires a positive root of $I$; a positive coupling at height zero requires $R(0)<0$.

For $m\ge2$ use a rational isolating lower endpoint of the largest positive radial root of $I_{m,0}$, whose phase is $\pi$ in §3. It gives a rational lower bound $L_*$ on the scaled squared radial threshold (the existence of a root at or above the endpoint is checked by exact Sturm counting). For $m=1$ use $L_*=L_{1,0}(0)=0$. For each of the remaining angular cases, if $R(0)<0$ check $L(0)<L_*$. Remove all factors $X$ from $I$ and count positive roots exactly. If any exist, check $L(0)<L_*$ and find an integer $U$ with $L(U)<L_*$ and no roots of the reduced imaginary polynomial in $[U,\infty)$, by doubling, binary search on integer arguments, and an exact Sturm count including $U$. Monotonicity then certifies the strict bound $L(X)<L_*$ at every possible positive-height crossing. For $m=1$ no positive roots and no negative product at zero occur in the finite checks; the zero lower bound correctly demands absence of positive crossings rather than a magnitude inequality.

The standalone certificate GesztesyHunzikerFourDimensionalAngularSturmCertificate-20270101.py implements these exact tests with integer/rational SymPy polynomials and Sturm root counts. The output counts of angular cases with at least one positive imaginary-polynomial root for $m=1,\ldots,15$ are
$$
0,\ 0,\ 2,\ 5,\ 8,\ 11,\ 15,\ 20,\ 25,\ 31,\ 38,\ 45,\ 52,\ 56,\ 60 .
$$
All 480 finite pairs pass all relevant strict tests. This certificate contains no floating-point root computation or tolerance, and does not infer any unbounded angular comparison from finite evidence: §6 supplies the entire tail.

For $m\ge2$, the strict angular crossing bound now holds for every $\ell\ge1$; for $m=1$ there are no positive crossings in any nonradial channel. For $m\ge2$ and $c\ge c_m^{(4)}>0$, every nonradial channel has no critical-line crossing on $[c_m^{(4)},\infty)$. Its indicial root count stays constant and equals $m$ by the source's eventual-positive-coupling root-count theorem (applied separately to each channel). For $m=1$, the same argument proves essential self-adjointness of every nonradial channel for $c>0$. At $c=0$ its two indicial roots are $\ell+3/2$ and $-\ell-1/2$, precisely one on or left of the critical line for every $\ell\ge0$; thus the zero endpoint is also admissible in every channel. The radial theorem in §3 covers both failure below threshold and success at it. The source's separation criterion for (1) completes Theorem 1.

## 8. Relative asymptotic and comparison of dimensions

The threshold in (3) is determined by the product of factors with offsets in the list
$$
a_1,\ldots,a_{2m}=0,\ 2,\ 2,\ 4,\ 4,\ldots,\ 2m-2,\ 2m-2,\ 2m .
$$
The phase is $\sum_j\arctan(a_j/y)=\pi$, and the log modulus is $2m\log y+\frac12\sum_j\log(1+a_j^2/y^2)$. Let $S_k=\sum_j a_j^k$. For this list
$$
S_1=2m^2,\quad S_2=\tfrac83m^3+\tfrac43m,\quad S_3=4m^4+4m^2,\quad
S_4=\tfrac{32}{5}m^5+O(m^3),\quad S_5=\tfrac{32}{3}m^6+O(m^4).
\tag{19}
$$
The first three follow from elementary integer power sums. The last two follow from trapezoidal quadrature with step two on $[0,2m]$: the list counts endpoint terms once and internal terms twice, exactly the weights for that quadrature, whose error is $O(m^{k-1})$ by summing the interval second-derivative bounds. Also $S_k=O(m^{k+1})$ for fixed $k$.

Put $Y=2m^2/\pi$ and $a=y/Y-1$. By the monotone phase and $\arctan x\le x$, $y\le Y$; the estimate $\arctan x\ge x-x^3/3$ at $Y/2$ gives phase at least $2\pi-O(m^{-2})>\pi$ for all large $m$, so $y>Y/2$. The phase expansion through degree five is uniform in $m$, since $a_j/y=O(1/m)$; its remainder is $O(S_7/y^7)=O(m^{-6})$. First it gives $a=O(m^{-2})$; then dividing by $S_1/Y=\pi$,
$$
1=(1+a)^{-1}-A(1+a)^{-3}+B(1+a)^{-5}+O(m^{-6}),
\quad
A=\frac{\pi^2}{6m^2}+\frac{\pi^2}{6m^4},
\quad B=\frac{\pi^4}{15m^4}+O(m^{-6}).
$$
Here $A=S_3/(3S_1Y^2)$, $B=S_5/(5S_1Y^4)$. Expanding with $a=O(m^{-2})$ gives $a=-A-2A^2+B+O(m^{-6})$, so
$$
\log(y/Y)=-A-\tfrac52A^2+B+O(m^{-6})
=-\frac{\pi^2}{6m^2}+
\left(-\frac{\pi^2}{6}-\frac{\pi^4}{360}\right)m^{-4}+O(m^{-6}).
\tag{20}
$$
For the logarithmic modulus correction, expand using $\sum_j a_j^6/y^6=O(m^{-5})$ and (19)–(20):
$$
\begin{aligned}
\tfrac12\sum_j\log(1+a_j^2/y^2)
&=\frac{S_2}{2y^2}-\frac{S_4}{4y^4}+O(m^{-5})\\
&=\frac{\pi^2}{3m}+\left(\frac{\pi^2}{6}+\frac{\pi^4}{90}\right)m^{-3}
+O(m^{-5}).
\end{aligned}
$$
In $2m\log(y/Y)+\tfrac12\sum_j\log(1+a_j^2/y^2)$, the terms of order $m^{-1}$ cancel, while the $m^{-3}$ terms combine to $-\pi^2/6+\pi^4/180$. This proves (4) with uniform remainder. As in [3,4], the expansion method is the growing-order version of the phase argument already used by He [5] for the three-dimensional radial case, adapted here to endpoint-weighted even factors.

For comparison, the first relative log correction across the three now classified small dimensions $n=2,3,4$ is
$$
\left(\pi^2\left(\frac1{12}-\frac{(n-2)^2}{16}\right)
+\frac{\pi^4}{180}\right)m^{-3}.
\tag{21}
$$
This compact expression merely lists the three established cases, from the planar companion [3], He's radial asymptotic [5] combined with [2], and (4) here. It is not asserted as an all-dimensional threshold or asymptotic.
 
## 9. Scope and provenance

The source [1] treats the lowest orders, poses the threshold and radial comparison questions in general, and gives a higher-dimensional nonmonotone example. This manuscript proves the exact threshold property in dimension four for all orders, including the special critical root at zero coupling and the associated strict angular comparison. The angular tail argument is inherited from [2,3] and not presented as an additional independent priority claim. The first-step angular displacement uses a strengthened uniform interval bound compared with the planar proof; the radial counting and even-factor phase structure are distinct. No conclusion ensues for dimensions $n\ge5$.

The primary source was directly read. Broad source/current searches located its lower-order threshold theorems and the radial antecedents, not a matching four-dimensional all-order threshold. The broad normalized own, raw registry and current-source checks found no matching all-order four-dimensional threshold. Independent cold mathematical reviews reconstructed the zero-coupling endpoint, radial crossing directions, continuous first angular step, finite certificate and relative asymptotic.

## References

[1] F. Gesztesy and M. Hunziker, Essential Self-Adjointness of Strongly Singular Homogeneous Polyharmonic Operators, Annales Henri Poincaré, published 17 April 2026, [DOI:10.1007/s00023-026-01691-2](https://link.springer.com/article/10.1007/s00023-026-01691-2), [arXiv:2403.07160v2](https://arxiv.org/abs/2403.07160v2). Proposition 4.1, Eqs. (4.5)–(4.12), questions (4.26)–(4.27), lower-order theorems.

[2] Companion, [The radial channel controls singular polyharmonic essential self-adjointness in three dimensions at every order](https://github.com/blakestone-x/math/blob/1183f1f7f2ddc9062ce2151719c7328e1d7876f2/Mathematical-Physics/GesztesyHunziker-PolyharmonicThreeDimensions-Conjecture4-5-ExactRadialAngularThreshold-AllOrders-20270101/paper.md) (2027).

[3] Companion, [Exact essential self-adjointness threshold and relative asymptotics for singular polyharmonic operators in two dimensions](https://github.com/blakestone-x/math/blob/1fa10b662231f124994c2df8c73b54587cba97a8/Mathematical-Physics/GesztesyHunziker-PlanarSingularPolyharmonicOperators-AllOrders-ExactRadialThreshold-RelativeAsymptotics-20270101/paper.md) (2027).

[4] F. Gesztesy, M. Hunziker and G. Teschl, Essential Self-Adjointness of Even-Order, Strongly Singular, Homogeneous Half-Line Differential Operators, Annales Henri Poincaré 26 (2025), [DOI:10.1007/s00023-024-01451-0](https://link.springer.com/article/10.1007/s00023-024-01451-0), [arXiv:2311.09771](https://arxiv.org/abs/2311.09771).

[5] Z. He, Relative asymptotics of singular half-line self-adjointness thresholds, December 2026, [actual manuscript WRS-P001001-v1](https://worldresearchstate.com/research/papers/WRS-P001001/v/1/paper.pdf), Theorem 1. Exact radial three-dimensional relative asymptotic antecedent with different correction coefficient.
