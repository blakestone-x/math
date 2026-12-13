# No small bounded face at the improved scale

Use the [area repair lemma](repair.md) and the [main notation](theorem.md). Assume (R2), let $L=\log(e/s)$ and fix any constant $A>0$.

**Lemma.** If $s$ is sufficiently small in terms of $H,A$, every bounded face of the original minimizing graph has boundary length greater than $A\sqrt s$. This includes a bounded component of the exterior label if there is one.

## 1. The pressure floor on the boundary of a small face

Suppose $f$ is a bounded face of label $i$, area $a$ and perimeter $l\le A\sqrt s$. Then $a\le l^2/(4\pi)$. The face is a disk with $k$ edges meeting at interior angles $120^\circ$. Orient its boundary counterclockwise, with unit tangent $\tau$ and outward normal $n$. On an edge next to label $j$ put $\kappa=p_i-p_j$, so that $\tau'=-\kappa n$. Total turning gives
$$
\sum_{e\subset\partial f}\kappa_e l_e=(6-k)\pi/3. \tag{S1}
$$

Reassign the **whole face** to an adjacent label $j$. There is no new seam. By (R7), with $d_{ij}$ the total length it shares with $j$,
$$
\tfrac12 d_{ij}\le (p_i-p_j)a'+C_H (L/s)a^2,\qquad
 a/2\le a'\le2a. \tag{S2}
$$
Here $a'$ may depend on the chosen recipient. In particular **all** incident signed curvatures satisfy $\kappa_e\ge-C_H (L/s)a$. This uses the same repair irrespective of how short their shared seam is. The sum of the negative turns in absolute value is at most $C_H(L/s)a l=o(1)$ as $s\downarrow0$, uniformly over the assumed faces. This excludes $k\ge7$ by (S1). If $k=6$, a longest edge has length at least $l/6$. For the corresponding neighbor the error in (S2) is $o(l)$, so its signed curvature is at least $c l/a$. Its positive turn alone is at least $c l^2/a\ge c'>0$, contradicting (S1). It remains to exclude $k\le5$.

## 2. A second variation and an admissible test

For a continuous velocity $X$ on the graph that is smooth along each closed arc, write $X'$ for its arclength derivative. We will also use Lipschitz extensions to the plane. Velocities of the type used below do have such extensions: on each of finitely many regular embedded arcs they are Lipschitz; near a common endpoint distances on different arcs control the sum of distances to that endpoint by the distinct incident directions. Away from such neighborhoods use compactness. Extend each coordinate by the Lipschitz extension formula and multiply by a cutoff equal to one near the network if needed. No uniform bound on the extension's Lipschitz constant is needed.

For the linear deformation $\operatorname{id}+tX$ the second variation of perimeter minus the pressure-weighted areas is
$$
Q(X)=\int |X'-(X'\cdot\tau)\tau|^2 d\mu
      -2\int p\,\det DX. \tag{S3}
$$
This follows from the length formula on arcs and the area formula. If the first area derivatives vanish for all prescribed labels, then $Q(X)\ge0$. Indeed add $Y_z$ from (R3) to the deformation, solving for $z(t)$ by the implicit function theorem at $(t,z)=(0,0)$ with derivative matrix $B$ in the area variables. The area functions are polynomials by the Jacobian formula; for small parameters the maps are bi-Lipschitz, and the perimeter functions are twice differentiable by the arc formula. We have $z'(0)=0$, and the term involving $z''(0)$ in the constrained second derivative vanishes by (R1). Minimality gives the assertion. First area derivatives can be computed as boundary fluxes by the divergence theorem.

Choose a velocity $V$ whose normal component is one on each side of $f$ (outward) and zero on all other arcs. At a vertex on $f$ take the unique vector with dot product one against both incident outward normals. The normals have angle $60^\circ$; this vector has length $2/\sqrt3$ and is tangential to the third edge. Its tangential component is $1/\sqrt3$ on the incoming side of $f$, $-1/\sqrt3$ on the outgoing side. Give all other vertices velocity zero. On each arc linearly interpolate the endpoint **tangential components** in arclength, preserving the prescribed normal component in the moving frame. This remains valid if an extra edge joins two boundary vertices. The velocity is supported on at most $2k$ arcs of the graph, with
$$
\|V\|_{L^\infty(\partial E)}\le C,\quad
\int |V'|\,d\mu\le C k,\quad
\sum_{e\ {\rm supporting}\ V} |\kappa_e|l_e\le4\pi k .
\tag{S4}
$$
Here and below an edge off $f$ can be given either orientation and its corresponding signed curvature. The bounds follow from interpolation and the fact that each circular arc is embedded and has total absolute curvature at most $2\pi$.

To evaluate (S3), on one edge with oriented face to its left write $V=u n+w\tau$. The area term $2\int p\det DV$ is a sum over edges of $\kappa\int V\times V'$ by Green's formula on the faces, with $\times$ the oriented planar determinant. This identity also holds for the Lipschitz extension, for example by the signed boundary area formula for the deformed faces. Since $n'=\kappa\tau$, the integrand of $Q$ there is
$$
(u'-\kappa w)^2-\kappa\{u(w'+\kappa u)-w(u'-\kappa w)\}
 =(u')^2-\kappa^2u^2-\kappa(uw)'.
$$
The edges with $u=0$ make zero contribution. The boundary terms on each side of $f$ give $-2\kappa/\sqrt3$, including both endpoints. Consequently
$$
 Q(V)=-\sum_{e\subset\partial f}\kappa_e^2 l_e
                  -\tfrac2{\sqrt3}\sum_{e\subset\partial f}\kappa_e
 \le -\frac{\pi^2}{9l}+C_H(L/s)l^2 . \tag{S5}
$$
For this inequality use (S1), $k\le5$, Cauchy–Schwarz, and the individual lower bounds for $\kappa_e$ from (S2).

## 3. Correcting the velocity

The vector of first area derivatives of $V$ has $\ell^1$ norm at most $2l$, since only the sides of $f$ carry normal velocity. Add $Y=Y_z$ with $Bz$ equal to its negative, so $\|z\|_1\le4l$. We have $|Q(Y)|\le C_H(L/s)l^2$ by (R3). The mixed term in the length part of (S3) is bounded by $2\|DY\|_\infty\int|V'|d\mu\le C_H k L l$. For the mixed determinant term use
$$
\det(DV+DY)-\det DV-\det DY
=\operatorname{cof}(DY):DV ,
$$
with the cofactor matrix taken as the derivative of the determinant. Its rows are divergence free by equality of mixed derivatives of $Y$. Integration by parts on the original faces gives only boundary integrals, bounded after summation by
$$
 \sum_{e\ {\rm supporting}\ V}
 |\kappa_e|\int_e |V|\,|DY|\,ds\le C_H k L l
$$
by (S4) and (R3). In particular no sup estimate on $p$ or the extension of $DV$ is invoked. Combining these bounds yields
$$
0\le Q(V+Y)\le-\frac{\pi^2}{9l}+C_H((L/s)l^2+Ll).
$$
Multiplying by $l$, the positive terms tend uniformly to zero for $l\le A\sqrt s$. This contradiction proves the lemma.
