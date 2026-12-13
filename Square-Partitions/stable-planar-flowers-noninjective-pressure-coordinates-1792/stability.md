# The full constrained second variation

This proves part 2 of the [theorem](theorem.md). Fix $0<x<1$, $L=\sqrt3 x$, $D=\sqrt3(1-x)$, and $\ell=2\pi/3$. Write $J$ for counterclockwise rotation through $\pi/2$.

## 1. The quadratic form and the area map

Orient an edge, parametrized by arclength, with tangent $\tau$, right normal $n=-J\tau$ and curvature $\kappa$; thus $n'=\kappa\tau$, $\tau'=-\kappa n$. For a velocity $V=u n+w\tau$ let $u$ denote its scalar normal component. Compatibility means that the three endpoint normal components at a vertex are projections of a single vector there. This determines the vector uniquely, hence also all endpoint values of $w$. It places no condition on contact angles of varied clusters. We may take any smooth interpolation of the tangential component along each edge.

The stationary Lagrangian is perimeter minus the sum of pressure times area. The area derivative of a bounded face is the sum of $\int u$ on its boundary, oriented with the face on the left. This follows from signed area $\frac12\oint X\times dX$, where $v\times w=(Jv)\cdot w$. The length derivative on one edge is $\int\kappa u+[w]_0^{\rm end}$. The endpoint terms cancel by balance, so the Lagrangian has zero first variation for arbitrary velocities. Consequently acceleration does not affect its second variation, which agrees with the perimeter second variation along exactly area-preserving paths.

Using a linear displacement of the edges, length contributes $\int(u'-\kappa w)^2$ on each edge and the weighted area terms being subtracted contribute $\int\kappa(V\times V')$. Subtracting gives
$$
 Q=\sum_{\rm edges}\left\{\int (u'^2-\kappa^2u^2)\,ds-\kappa[uw]_0^{\rm end}\right\}. \tag{1}
$$
This computation first uses smooth velocities, and the expression and area map extend directly to compatible $H^1$ edge fields by continuity of traces. In particular the form depends only on normal fields. The only nonzero endpoint terms are on outer arcs.

Give the outer vertex $X_j$ velocity $A_j e_j+B_j Je_j$ and the inner vertex $Y_j$ velocity $a_j e_j+b_j Je_j$. All coefficients here are real before Fourier decomposition. Orient the outer arc and central side of index $j$ from index $j-1$ to $j$ and the spoke from $X_j$ to $Y_j$. Set $p=\sqrt3/2$, $q=1/2$. The normal endpoint values in this order are
$$
\begin{array}{c|cc}
 &\text{start}&\text{end}\\\hline
 \text{outer}&p A_{j-1}-q B_{j-1}&p A_j+q B_j\\
 \text{inner}&p a_{j-1}+q b_{j-1}&p a_j-q b_j\\
 \text{spoke}& B_j& b_j .
\end{array} \tag{2}
$$
For example the outer unit normals relative to the radial bases at the two ends have angles $-\pi/6,+\pi/6$ and the central normals have the opposite offsets. The outer tangential values are $q A_{j-1}+p B_{j-1}$ and $-q A_j+p B_j$, respectively. Thus summing the endpoint terms in (1) gives
$$
 p\sum_j(A_j^2-B_j^2). \tag{3}
$$

Let $m_{o,j},m_{i,j},m_{s,j}$ be the normal integrals on the three oriented edges. The seven constraints are exactly
$$
 \sum_j m_{i,j}=0,\qquad
 m_{o,j}-m_{i,j}+m_{s,j}-m_{s,j-1}=0\quad(0\le j<6). \tag{4}
$$
Indeed the spoke of index $j$ has normal $Je_j$ pointing from petal $j$ to petal $j+1$.

## 2. Scalar interval elimination

On one interval fix endpoint values $U,V$ and normal integral $m$. The minimum of $\int(u'^2-\kappa^2u^2)$ is
$$
 E_0+\frac{|m-P|^2}{C}.
$$
Here $E_0$ is the minimum with free integral, $P$ the integral of its minimizer. For a straight edge of length $l$ the values are
$$
 E_0=|U-V|^2/l,\qquad P=l(U+V)/2,\qquad C=l^3/12.
$$
For a unit-curvature outer arc of length $\ell$ they are
$$
 E_0=\frac{\cos\ell\,(|U|^2+|V|^2)-2\operatorname{Re}(U\overline V)}{\sin\ell},
 \quad P=\sqrt3\,(U+V),\quad C=2\sqrt3-\ell. \tag{5}
$$
The formulas allow complex coefficients by adding real and imaginary forms.

Indeed the free-integral minimizer solves $u''+\kappa^2u=0$, so it is linear or the sine interpolant
$(U\sin(\ell-s)+V\sin s)/\sin\ell$. Integration and the boundary term $[\overline{u}u']$ give the stated $P,E_0$. On the zero-endpoint subspace the quadratic form is positive definite by the interval Dirichlet inequality ($\ell<\pi$ for the arc). Its representative for integration, solving $-h''-\kappa^2 h=1$ with zero endpoints, is $s(l-s)/2$ on a line and $\cos(s-\ell/2)/\cos(\ell/2)-1$ on the arc. In either case $\int h=C$. Adding $(m-P)h/C$ therefore gives the unique constrained minimizer. The remainder with zero endpoints and zero integral is orthogonal in the edge form and is strictly positive unless zero.

## 3. Six cyclic modes

Use the unitary discrete Fourier transform with mode proportional to $e^{ikj\pi/3}$, $k=0,\ldots,5$. By Parseval, (1) and (4) split by mode. Real fields pair conjugate modes, so $k=0,1,2,3$ suffice. Use $A,B,a,b$ for the corresponding coefficients of the vertex velocities and
$$
 h=k\pi/6,\quad s=\sin h,\quad c=\cos h,\quad v=s^2,\quad
 B=iT,\qquad b=i t .
$$
The factors of $i$ are a unitary change of variables in each complexified mode. Even for modes 0 and 3 we can compute over $\mathbb C$ and then restrict to real velocities. Set $\gamma=2-2\pi/(3\sqrt3)$, so $0<\gamma<2$.

We multiply $Q$ by $\sqrt3$ throughout this calculation. The free-integral edge minima, including (3), give the base form
$$
 \binom{A}{T}^{\!*} H \binom{A}{T}
 +\frac{|\sqrt3\,s a-c t|^2}{x}+\frac{|T-t|^2}{1-x},
 \qquad
 H=\begin{pmatrix}6v-3&2\sqrt3 cs\\2\sqrt3 cs&-1-2v\end{pmatrix}. \tag{6}
$$
Indeed the outer endpoint sum and difference in (2), dropping the common phase $e^{-ih}$, are $\sqrt3 c A-sT$ and $-i(\sqrt3 s A+cT)$. Thus the outer part is
$$
 -\tfrac32|\sqrt3 c A-sT|^2+\tfrac12|\sqrt3 s A+cT|^2
 +\tfrac32(|A|^2-|T|^2).
$$
The inner sum and difference after the same phase removal are $\sqrt3 c a+s t$ and $-i(\sqrt3 s a-c t)$.

**Constant mode.** The two distinct requirements in (4) set $m_i=m_o=0$ with $m_s$ free. The unconstrained integrals of the inner and outer edges are $3xa/2$ and $3A$, respectively. Adding the penalties of §2 to (6) and completing the square gives
$$
 (9/\gamma-3)|A|^2+\frac9x|a|^2+
 \frac{|t-xT|^2}{x(1-x)}. \tag{7}
$$
Its only zero velocities have $A=a=0$ and $b=xB$, the rotation direction.

**Nonconstant modes.** There is one constraint
$m_o-m_i+(1-e^{-2ih})m_s=0$.
Its residual on the preferred integrals $P$ of §2 is $\sqrt3\,e^{-ih}R$, where
$$
 R=\sqrt3 c A-s(2-x)T-\tfrac{x}{2}\sqrt3 c a-s(1-x/2)t .
$$
Here the spoke integral is $iD(T+t)/2$ and $1-e^{-2ih}=2is e^{-ih}$. Minimizing the three penalties subject to the constraint adds exactly
$$
 \frac{3|R|^2}{C_*},\qquad C_*=\gamma+\frac{x^3}{4}+v(1-x)^3 \tag{8}
$$
to (6). To see this, the unscaled least penalty for a residual $r$ is $|r|^2/(C_o+C_i+4vC_s)$ by weighted Cauchy–Schwarz, with equality by a correction proportional to the weighted conjugate constraint coefficients. The denominator equals $\sqrt3 C_*$; we also scaled the form by $\sqrt3$.

Since $s>0$, for fixed $A,T$ we may replace $a,t$ by the independent variables
$$
 y=\sqrt3 s a-c t,\qquad z=T-t.
$$
Writing
$$
 f=\begin{pmatrix}\sqrt3 c\\ -3s-x(1-4v)/(2s)\end{pmatrix},
$$
the residual becomes
$$
 R=f^{\mathsf T}\binom{A}{T}
 -\frac{xc}{2s}\,y+
 \left(s+\frac{x(1-2v)}{2s}\right) z .
$$
Minimize $|y|^2/x+|z|^2/(1-x)+3|R|^2/C_*$ by the same weighted identity. The remaining matrix on $A,T$ is
$$
 M=H+\frac3K ff^{\mathsf T},\qquad
 K=C_*+\frac{3x^3 c^2}{4v}
 +3(1-x)\left(s+\frac{x(1-2v)}{2s}\right)^2>0. \tag{9}
$$
Each eliminated quadratic is strictly convex in the eliminated variables.

For $k=1$, $v=1/4$, $K=\gamma+1+3x^3/2$ and the matrix simplifies to
$$
 M=\frac{3(7-2\gamma-3x^3)}{4K}
 \begin{pmatrix}1&-1\\-1&1\end{pmatrix}. \tag{10}
$$
Its coefficient is strictly positive. For $k=2,3$, $v=3/4,1$, respectively, the upper-left entry is positive by (6) and (9). Using
$\det M=\det H+(3/K) f^{\mathsf T}\operatorname{adj}(H)f$
gives
$$
 \begin{array}{c|c}
 k&K\det M\\ \hline
 2&3(9-2\gamma+x^3-6x^2)\\
 3&\tfrac92(10-2\gamma+3x^3-9x^2).
 \end{array} \tag{11}
$$
The two cubics $x^3-6x^2$ and $3x^3-9x^2$ decrease to $-5,-6$ at $x=1$, respectively. Both determinants are positive since $\gamma<2$. Thus neither of these modes supplies any zero direction.

## 4. Strictness

We have proved nonnegativity and at most three real null dimensions: one real dimension at mode 0, one complex dimension for the conjugate pair 1 and 5. This count cannot miss zero-endpoint or zero-integral fields: the residual terms of §2 are strictly positive off zero and every minimization in §§2–3 was unique. Rigid rotations and the two translations are compatible, preserve each area and have zero second variation by invariance. Their normal fields are independent: a rigid velocity with zero normal fields vanishes at each vertex, hence identically. They therefore account for the whole kernel.

In fact for fixed $x$, (1) bounds the squared edgewise $H^1$ distance to that kernel times some positive constant. Indeed the interval remainders with zero endpoints are controlled in $H^1$ by their Dirichlet forms, and after removing these remainders one has a finite-dimensional nonnegative form with only the stated kernel. No estimate uniform as an edge tends to length zero is needed.
