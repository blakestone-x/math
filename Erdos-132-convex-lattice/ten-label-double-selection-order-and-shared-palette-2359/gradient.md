# Strict order signs for a twice-selected jump

Take the notation of the [local theorem](theorem.md). This
certificate is independent of the extension and population
computations. The signs hold on the stated continuous domain
before imposing any finite palette.

Define on $[0,1]^3$, in variables $x,y,z$,
$$
\begin{gathered}
 i=(x-zy)/2,\qquad j=(y-zx)/2,\qquad
 g=\sqrt{1-i^2},\quad k=\sqrt{1-j^2},\quad f=\sqrt{1-x^2/4},\\
 r=(x/2+i)/(f+g),\qquad M=M(x,y,z)=\tfrac12\sqrt{1+r^2},\\
 H=H(x,y,z)=
 \sqrt{(j-z^2yM^2/2)^2+(k-z(f+xr/2)/2)^2}.
\end{gathered}
$$
At positive side lengths $x,y$, the formulas for $X,F$ give
$QX=zyM$, $FX=yH$. Reflection and exchange denote by
$\widetilde M=M(y,x,z)$ and $\widetilde H=H(y,x,z)$ the
corresponding functions for $BY=zx\widetilde M$ and
$PY=x\widetilde H$.

**Sign lemma.** For $0<x,y\le1,\ 0<z<1$ the following hold:
$$
 \begin{array}{ll}
  QX<FX,\quad BY<PY, &\text{without ordering the sides},\\
  BY<QX,\quad PY<FX, &\text{if }x<y .
 \end{array}
$$
In the first line there is equality at $z=1$, and in the
second there is equality at $x=y$. We do not require all
four values to be distinct.

The [interval derivative certificate](gradient.cpp) proves
$$
 \partial_z(H-zM)<0
$$
on the entire closed cube, and
$$
 \partial_y(yM-x\widetilde M)>0,\qquad
 \partial_y(yH-x\widetilde H)>0
$$
on the part $y\ge x$. In the latter derivatives $x,z$ are
held fixed, so the tilded functions are differentiated in
their first argument. At $z=1$ we have $g=k$ and
$B,P,F,Q$ form the symmetric trapezoid from the local theorem,
with swapped $D,1$ distances to $B,P$; hence $QX=FX$.
Equivalently this follows directly from the coordinate
identities at $z=1$; the identity extends by continuity to
the endpoints. Integrate the first inequality from $z$ to
one and use symmetry for $BY,PY$. Both expressions in the
second display vanish at $y=x$, so integration from $x$
to $y$ and multiplication by $z>0$ for the $M$ expression
give the second line. The first inequality does **not**
use a derivative in $y$ in the half-domain where $y<x$.

For reproducibility the verifier uses closed dyadic boxes and
pairs of intervals for function and derivative. Products,
quotients and positive square roots use respectively
$(ab)'=a'b+ab'$, $(a/b)'=(a'-(a/b)b')/b$ and
$(\sqrt a)'=a'/(2\sqrt a)$. Only the selected variable
is seeded with derivative one. The inner square roots are
positive since $|i|,|j|\le1/2$; the $H$ radicand must have
strictly positive lower bound or the test defers. All
denominators are checked positive. The first derivative
sign is required on every box; the other two are skipped
only on boxes wholly in $y<x$. A sign is accepted only by
a strict bound, including on boxes that meet $y=x$ or $z=1$.
Bisect all three variables if unresolved, allowing depth
nine and counting all unresolved terminal boxes as open.
The fixed-point conventions are detailed in the main proof.
[Output](gradient.txt): 120 terminal boxes, zero open.