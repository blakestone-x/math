# Concentration from radial pairs and triples

Use $Y,B,\alpha,\zeta,\gamma,t$ from [the theorem](theorem.md). Write $Y_v(t)$ for the sites of $Y$ on positive-radius circles centered at $v$ containing more than $t$ sites of $Y$ each. We prove
$$
\sup_v |Y_v(t)|=o(n/L^2).
\tag{C1}
$$
The threshold $t=n^\gamma L^2$ and all occupancies here refer to $Y$, not to subsequently selected anchor sites.

## 1. A single shell range

Otherwise, for some fixed $c>0$ along a sequence there are centers $v$ with $|Y_v(t)|\ge cn/L^2$. At each such center group the occupied circles into ranges $(T,2T]$ with $T=2^j t$ for integers $j\ge0$; there are $O(L)$ nonempty ranges. Some range contributes a test set $P$ of $m$ sites satisfying **both**
$$
m\gg n/L^3,\qquad m\gg(n/L^2)(T/t)^{-1/6}.
\tag{C2}
$$
Indeed the sum over the nonempty ranges of the two right sides is $O(n/L^2)$ by the geometric series. Choose a range whose actual contribution is at least a sufficiently small constant times their sum. Thus $P$ lies on $k\le m/T$ positive-radius circles about $v$, each supporting at most $2T$ of its sites, and
$$
t\le T\le C'n^{3/4},\qquad
q=n/m\ll\min(L^3,L^2(T/t)^{1/6}),\qquad X=Bq^4 .
\tag{C3}
$$
The owner/test set does not change in counting $k$. Translate $v$ to the origin when using radial coordinates; no test or anchor then equals zero.

Build the [local parts](placements.md) on $P$ with $s=\lceil n^\zeta/L\rceil$. A part is radial if a line through $v$ contains at least half its sites. Either the radial or the remaining parts contain $\gg m$ sites. We will derive a contradiction in both cases.

## 2. Radial parts: lift the normalized circles to lines

If radial parts predominate, take all ordered triples in the chosen radial line within each such part. There are $M\asymp ms^2$ placements since each line contributes at least $s/2$ sites there. They are collinear, so use $C_*=O(B)$ by [placements §3](placements.md). Then
$$
Xs C_*/n\ll B^2 q^4 s/n
\ll n^{2\alpha+\zeta-1} L^{-12+12-1}=L^{-1}.
$$
Here (C2) is used only in the form $q\ll L^3$. Thus the extraction gives [placements (A4)](placements.md):
$$
\sum_i |D_i|\gg rm,\qquad
|\bigcup_iD_i|\le m\eta,\qquad
\eta\ll\min(Xr/(ns),\sqrt{Xs}).
\tag{C4}
$$

Every $w_i=h_i(v)$ lies on the horizontal axis, as $v$ is on the line of the triple. Each value of $w_i$ occurs at most $2T$ times. In fact the owner is on the original circle of radius $|w_i|$ about $v$, and at a fixed owner the image of $v$ fixes the direct frame since $v$ is not the owner. The frames are distinct.

The sets $D_i$ lie on circles about $w_i$ with radii from the same list of $k$ values. Under $(x,y)\mapsto(x,x^2+y^2)$, at most two points have one image. A circle with center $(w,0)$ and radius $\rho$ maps into the line with equation $Y=2wX+\rho^2-w^2$. Distinct center-radius pairs give distinct lines. Apply the weighted line estimate of [conics (Q1)](conics.md) to the image of the union, counting all $k$ lines of each frame. The weights sum to $rk\le n^2$ eventually since $r=O(ms)$ and $k\le m/t$. They are at most $2T$. The at-most-two preimages only cost a constant. Dividing by $rm$ gives
$$
1\ll\left(\frac{T\eta^2 k^2}{rm}\right)^{1/3}
+\frac{T\eta}{r}+\frac{k}{m}.
\tag{C5}
$$
The cube of the first term is bounded using **both** support estimates (C4) and $k\le m/T$:
$$
\frac{T\eta^2 k^2}{rm}
\ll\frac{X^{3/2}}{q\sqrt{s}\,T}
=\frac{B^{3/2}q^5}{\sqrt{s}\,T}
\ll n^{3\alpha/2-\zeta/2-\gamma}L^{-9+10+1/2-2}(T/t)^{-1/6}
\le L^{-1/2}.
$$
Here we used the second bound on $q$ in (C3). The second term of (C5) is $O(TX/(ns))$ with power $3/4+\alpha-1-\zeta<0$ before logarithms; the third is at most $1/T$. This is impossible.

## 3. Nonradial parts: weighted ellipses

In a nonradial part at least half its sites are off the line through any chosen site and $v$. If these parts predominate, take all ordered pairs $(i,u)$ in them with $i,u,v$ noncollinear. There are $M\asymp ms$ placements. Keep the usable narrow tests of [placements §1](placements.md), then keep one common weak order between $|i-v|$ and $|z-v|$ for the test $z$. The retained mass is $\gg Mm$. The point set of squared-distance pairs has size
$$
V\ll nq\sqrt{Bs}.
$$
This uses the one-partner ellipse observation of [1682](../rare-distance-cube-root-growth-1682/ellipses.md), now counting incidences rather than pairwise intersections.

Take $v=0$. At squared test radius $c>0$ the records lie on the ellipse
$$
(x,y)=(a+c,b+c)-2\sqrt c\,(i\cdot u_0,u\cdot u_0),
\quad |u_0|=1,\qquad a=|i|^2,\quad b=|u|^2 .
$$
The linear part is invertible. Each record has at most one test for this placement and radius. The center and squared first-coordinate half-width give $a+c$ and $4ac$, so the common weak order determines $a,c$ separately, ties included. The second center coordinate then gives $b$. The squared half-width of the projection $x+y$ is $4c|i+u|^2$, hence also determines $i\cdot u$. Thus a given ellipse occurs for at most $4T$ placement-radius choices: there are at most $2T$ possible owners on radius $\sqrt a$, at most two partners per owner by the fixed length and scalar product, and the test radius is fixed. Count only choices with the retained weak order.

These ellipses belong to the four-dimensional family proved below. Apply [conics (Q1)](conics.md) with $d=4$, point count at most $V$, weight bound $4T$ and total weight at most $Mk\le n^2$ eventually. As $k\le m/T$, we obtain
$$
1\ll\frac{1}{Mm}
\left[
V^{2/3}(Mk)^{2/3}T^{1/3}
+n^{2\varepsilon}V^{1/2}(Mk)^{7/8}T^{1/8}
+VT+Mk
\right].
\tag{C6}
$$
Write $T=n^\rho$ so that $\rho\ge\gamma$ and $T\ll n^{3/4}$. Ignoring bounded powers of $L$, the powers of $n$ on the right are bounded above respectively by
$$
\frac{\alpha-\gamma}{3},\qquad
\frac{2+2\alpha+\zeta-6\gamma}{8}+2\varepsilon,\qquad
\frac34-1+\frac{\alpha-\zeta}{2},\qquad -\gamma .
$$
Indeed $V$ costs $1+(\alpha+\zeta)/2$, $M$ costs $1+\zeta$ and $k$ costs $1-\rho$; use the same $\rho$ in $T$ and $k$ before taking an endpoint. The second exponent before $2\varepsilon$ is $-1/272$; $\varepsilon=1/5000$ suffices. All four are negative. This rules out the other case and proves (C1).

## 4. Why four parameters suffice as an algebraic family

Parameter counting alone is not used. Write the equation of a nondegenerate ellipse in projective coefficient space as
$$
x^T Q x+2b^T x+c_0=0
$$
for a symmetric positive definite $2\times2$ matrix $Q$ (choosing sign). Here $x,b$ are vectors, independent of the notation in §3. Put
$$
\Delta=\det Q,\quad H=-\operatorname{adj}(Q)b,\quad
P_0=b^T\operatorname{adj}(Q)b-c_0\Delta,\quad
U_j=P_0\operatorname{adj}(Q)_{jj}.
$$
Completing the square, the center coordinates are $h_j=H_j/\Delta$ and the squared coordinate half-widths are $N_j=U_j/\Delta^2$: the centered form is $x^T Q x=P_0/\Delta$. In §3, $h_1=a+c$, $h_2=b+c$ in the **scalar** notation there, and $N_1=4ac$, $N_2=4bc$. Thus
$$
c^2-h_j c+N_j/4=0\quad (j=1,2).
$$
Subtract and eliminate $c$ without dividing by $h_1-h_2$. With $D_N=N_1-N_2$ and $D_h=h_1-h_2$ this gives
$$
D_N^2-4h_1D_ND_h+4N_1 D_h^2=0.
$$
This holds also when $h_1=h_2$. After multiplying by $\Delta^4$ the relation is a homogeneous polynomial of degree eight:
$$
(U_1-U_2)^2-4H_1(U_1-U_2)(H_1-H_2)+4U_1(H_1-H_2)^2=0.
$$
It is not identically zero: a centered axis-parallel ellipse with unequal axes violates it. Its zero locus is therefore a projective hypersurface of bounded complexity in $\mathbb{RP}^5$. It has real dimension four as well: at $h=(3,4)$, $N=(8,12)$ the relation holds and its derivative in $N_2$ is $-4$. Indeed vary the second squared half-width in the axis-parallel ellipse with this center and these widths, where $\Delta\ne0$. This exhibits a smooth real point. Thus Definition 3.1 of the cited incidence theorem applies, including on special subfamilies of the hypersurface.
