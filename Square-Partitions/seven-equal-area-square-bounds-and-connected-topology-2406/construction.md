# Two exact seven-way competitors in the square

Work in the square $(-1/2,1/2)^2$ and count interior interface length once. [Cox and Flikkema (2010), Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) give the numerical seven-region candidate with a central hexagonal chamber. Their rounded 19.263 uses unit area **per cell** and includes the exterior perimeter once; in the present normalization this is approximately $19.263/\sqrt7-4$. See also [Cox's candidate table, p. 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). We credit that geometry. The displayed numerical table is not an input to either verification below.

**Proposition (construction, not optimality).** There is a straight-edge partition of the square into seven cells of area $1/7$ each with interior length below $3.293$. There is also an embedded pressure-balanced circular-arc partition with these exact areas and length $L_{\rm circ}$ satisfying
$$
 3.280726464272935999978909
 < L_{\rm circ} <
 3.280726464272935999978910.
$$
This enclosure is for one construction. It does not enclose the unknown minimum from below.

## 1. Geometry and straight competitor

Let $A=(a,0)$, $B=(b,c)$ and $T=(p,1/2)$, with $0<b<a<1/2$, $0<c<1/2$, $b<p<1/2$. Put $B'=(-b,c)$. Use the central cycle obtained from $AB$ and $BB'$ by reflection in the two coordinate axes. The arms are the copies of $BT$ and the horizontal segment from $A$ to $(1/2,0)$. There are six cycle edges and six arms in all, not counting duplicates under the reflections. The exterior faces consist of two caps and four corners.

For straight edges take
$$
 b=173/1000,\quad c=159/1000,\quad
 a=1/(14c)-b,\qquad p=1/(7(1/2-c))-b.
$$
The inequalities above give an embedding by coordinate monotonicity. The central area $2c(a+b)$ and top cap area $(b+p)(1/2-c)$ both equal $1/7$. Top-bottom and left-right reflection make the other cap and all four corners have the same required areas by subtraction. The length
$$
 4\sqrt{(a-b)^2+c^2}+4b+4\sqrt{(p-b)^2+(1/2-c)^2}+1-2a
$$
is strictly between $3.292$ and $3.293$ by the rational square-root bounds in [upper.py](upper.py).

## 2. A four-variable circular construction

For a positively oriented counterclockwise turn use positive curvature. Write
$$
 S(t)=\sin t/t,\quad C(t)=(1-\cos t)/t,\quad
 B_0(t)=(t-\sin t)/(2t^2)
$$
with continuous values at zero. A constant-speed circular arc of length $l$, initial angle $\alpha$ and turn $t$ has displacement $l\,R_\alpha(S(t),C(t))$, with $R_\alpha$ rotation by $\alpha$. The signed area it adds to the straight chord in a positively oriented face boundary is $l^2 B_0(t)$: this is the signed circular sector minus its triangle.

Let the unknowns be $(\delta,l,r,h)$ and put $g=\pi/6-\delta$. In the same layout use the following oriented arcs:

| arc | length | initial angle | signed turn |
|:--|--:|--:|--:|
| $A\to B$ | $l$ | $2\pi/3$ | $\delta$ |
| $B\to B'$ | $r$ | $\pi+\delta$ | $-2\delta$ |
| $B\to T$ | $h$ | $\pi/3+\delta$ | $g$ |

Reflect the indicated arcs and retain the two straight horizontal arms. The displacements give
$$
 b=\tfrac r2 S(\delta),\quad
 a=b+\tfrac l2(S(\delta)+\sqrt3 C(\delta)),\quad
 c=\tfrac l2(\sqrt3 S(\delta)-C(\delta)),\quad
 p=b+h C(g).
$$
Impose the four equations
$$
 \begin{aligned}
 c+h S(g)-1/2&=0,\\
 2c(a+b)+4l^2 B_0(\delta)-2r^2 B_0(2\delta)-1/7&=0,\\
 (b+p)(1/2-c)+2h^2 B_0(g)+r^2 B_0(2\delta)-1/7&=0,\\
 glr-\delta h(r+2l)&=0 .
 \end{aligned} \tag{1}
$$
The first places the tip on the top wall. The next two prescribe the central and top cap areas: the central face traverses the top arc from right to left, whereas the top cap uses the reverse direction. Both cap arms add the same signed area. The last equation expresses $g/h=\delta/l+2\delta/r$; this is the pressure balance and is not used to round or repair an area.

## 3. Certified existence and verification of the embedding

Let $\mathcal R$ be the residual vector in (1). In [upper.py](upper.py), $z_0$ is the four-entry rational list `center`, $P$ is the displayed integer matrix `pre` divided by $10^6$, and $R=10^{-30}$. The rational interval calculation gives
$$
 \|P\mathcal R(z_0)\|_\infty<10^{-35},\qquad
 \sup_{\|z-z_0\|_\infty\le R}
 \|I-PD\mathcal R(z)\|_\infty<10^{-4}.
$$
The matrix norm is maximum absolute row sum. In particular $P$ is nonsingular since $PD\mathcal R(z_0)$ is invertible. The map $z\mapsto z-P\mathcal R(z)$ is a contraction of the closed cube into itself. There is exactly one zero of (1) **in that cube**.

The same calculation verifies the following strict intervals throughout the cube:
$$
 \begin{array}{c|cccc}
 &a&b&c&p\\\hline
 {\rm lower}&.272&.164&.166&.234\\
 {\rm upper}&.273&.165&.167&.235
 \end{array}
 \qquad
 \begin{array}{c|ccccc}
 &\delta&l&r&h&g\\\hline
 {\rm lower}&.108&.198&.328&.343&.414\\
 {\rm upper}&.109&.199&.329&.344&.416
 \end{array}
$$
All lengths are positive and $c-r\delta>.12$. Thus $AB$ is strictly leftward and upward, with $x\ge b$, $0\le y\le c$. The top arc is strictly leftward, stays in $-b\le x\le b$, and its heights are between $c-r\delta$ and $c$ because it first descends then ascends and its vertical speed in arc length has magnitude at most $\delta$. This arc is its own reflection across the vertical axis as an unoriented set, by its endpoint and tangent data. The arm $BT$ increases in height and moves strictly to the right until the vertical tangent at its tip; it stays in $b\le x\le p$, $c\le y\le1/2$. Together with the horizontal arms these coordinate separations and their reflections show that all arcs meet only at their designated endpoints. Every tip is on its prescribed open side, and the interiors are in the open square. There are the seven indicated faces.

At $A$ the outward tangent directions are $0,2\pi/3,4\pi/3$. At $B$ they are $\pi/3+\delta,\pi+\delta,5\pi/3+\delta$. Thus all junctions have $120^\circ$ sectors, and each wall tip is orthogonal. Taking central pressure zero, corner pressures $-\delta/l$ and cap pressures $2\delta/r$ realizes the signed curvatures as the pressure on the left minus the pressure on the right of each oriented edge. This uses the final equation of (1); the horizontal arms separate corners of the same pressure. Reflections preserve these assertions with the corresponding orientation changes.

We can now use the actual face areas from (1): the center has area $1/7$ and both caps have area $1/7$. By symmetry each corner has area $(1-3/7)/4=1/7$. The total length is $4l+2r+4h+1-2a$, and the interval evaluation encloses it as claimed.

## 4. Arithmetic and replay

The checker uses rational intervals for the values and all four first derivatives by the product rule. It encloses $\pi$ using Machin's identity $\pi=16\arctan(1/5)-4\arctan(1/239)$ and alternating series, and $\sqrt3$ by integer square root at scale $10^{50}$. For $S,C,B_0$ it sums terms $k=0,\ldots,17$ of
$$
 (-1)^k\frac{t^{2k}}{(2k+1)!},\qquad
 (-1)^k\frac{t^{2k+1}}{(2k+2)!},\qquad
 (-1)^k\frac{t^{2k+1}}{2(2k+3)!},
$$
respectively. All arguments have absolute value at most one, and all argument derivatives at most two in absolute value. For both the series and their differentiated tails the magnitudes from the first omitted term decrease. In particular $3/36!$ bounds every tail in value and every composed first derivative. These intervals are added **before** any later product or cancellation. The checker needs neither a nonlinear solver nor a floating-point library.

```bash
set -e -o pipefail
python3 -B upper.py | diff -u upper.txt -
```

