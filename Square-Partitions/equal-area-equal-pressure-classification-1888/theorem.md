# When can every planar bubble have the same area and pressure?

**Theorem (finite free clusters).** In the plane take a nonempty compact finite network of positive-length segments and circular arcs meeting at trivalent $120^\circ$ junctions. There are no intersections or extra contacts. Isolated circles are allowed. Each face is a connected component of the complement; the two faces at an edge must differ. Use unit tension, unbounded pressure zero and the equilibrium law: directed curvature equals left pressure minus right pressure. Suppose every bounded face has the **same pressure** $p$ and **same area** $A>0$.

Then $p>0$. Up to rigid motion and relabelling, a connected network is exactly one of the following, scaled by $1/p$ from the unit-pressure shape:

| Bounded faces | Shape | $p^2 A$ |
| ---: | :--- | :--- |
| 1 | Disk | $\pi$ |
| 2 | Symmetric double bubble | $2\pi/3+\sqrt3/4$ |
| 3 | Symmetric triple bubble | $\pi/2+1/\sqrt3$ |
| 7 | One regular central hexagon and six congruent petals | $(3\sqrt3+2\pi)/7$ |

All four exist. Without connectedness the entire list consists of finitely many copies of **one row**, with the same scale, placed with disjoint filled clusters. No component is nested.

No single-contact, simplicity-of-dual, stability or minimization hypothesis is imposed. The theorem is for **individual bounded faces**, not for sums of areas of disconnected pieces carrying a common label. An empty chamber of zero pressure inside the cluster would violate the hypothesis on all bounded faces. There are no walls, prescribed container, identifications or periodic boundary conditions. In particular the infinite regular honeycomb is not a counterexample.

A [separate quantitative result](gap.md) gives a size-independent area-spread obstruction when exact area equality is relaxed. The proof below does not use that extension.

## 1. The exposed faces

We use the [local calculation](local.md), proved directly for arbitrary areas at common pressure. Work in one component and normalize $p=1$ by dilating all lengths by $p$; write $B_i=p^2 A_i$ for normalized area. The disk has already been handled there. In a component with $n\ge2$ bounded faces and $m$ exterior arcs, the mean normalized area is
$$
            \bar B=\frac{\sqrt3}2(1-1/n)+\frac{\pi}n(1+m/6).       \tag{1}
$$
For a face touching the exterior, let $d$ count its straight sides against bounded neighbors and $t$ its exterior arcs. There are just six possibilities. Four of them,
$$
                (d,t)=(1,1),(2,1),(2,2),(3,2),
$$
have all bounded neighbors exposed, so their exact area is
$$
               B_i=\frac{(6-d-t)\pi}6+\frac{d+2t}{4\sqrt3}.       \tag{2}
$$
Comparing the non-$\pi$ parts of (1) and (2) under area equality gives
$$
                          d+2t=6(1-1/n).
$$
Indeed $\pi/\sqrt3$ is irrational, as recalled at the end. Thus **repeated exterior contacts are impossible**. A $(1,1)$ face forces $n=2$, and a $(2,1)$ face forces $n=3$.

For two faces there is a single straight interface of length $\sqrt3$ with an exterior junction at either end, and opposite unit arcs of turn $4\pi/3$. For three faces, no face can be interior since such a face needs six different bounded neighbors. The three faces all have type $(2,1)$, with pairwise contacts and a single common triple junction. Indeed there are four junctions by Euler, of which three are exterior. The straight sides from the inner junction have length $2/\sqrt3$, separated by $120^\circ$, and the opposite unit semicircles uniquely complete the cluster. Conversely these constructions are embedded: the double consists of two opposite circular segments, and in the triple each outward semicircle lies in its own $120^\circ$ sector. In the latter, taking a sector bisector as the positive horizontal axis, the arc has $x=1/\sqrt3+\sqrt{1-y^2}$ for $-1\le y\le1$, hence $|y|\le\sqrt3 x$ with equality only at the intended endpoints. Formula (2) gives the stated areas.

## 2. The obstruction at a change of degree

Let $n\ge4$. Each exposed face has $t=1$ and $d=3$ or $4$. Exactly six have $d=3$ by
$$
                         \sum_{\rm exposed}(6-d-2t)=6 .
$$
If any degree-four face occurs, some degree-three and degree-four faces are consecutive at an exterior junction. The [two-face calculation and diagram](local.md#3-the-neighboring-three-and-four-calculation) give parameters $-1/2<x<1$ and $y$, with
$$
 \begin{aligned}
 \sqrt3 B_3&=\sqrt3\pi/3+5/4-x-x^2,\\
 \sqrt3 B_4&=\sqrt3\pi/6+3/2-x-y-(x-y)^2 .
 \end{aligned}
$$
Here $x=(D_a-1)/2$ is the offset of their common third neighbor. Every interior offset $D$ is greater than one: otherwise an interior face of smallest offset has area at most $\sqrt3/2$ by the support comparison in the local calculation, contradicting (1). The exposed offsets are one, so $x\ge0$. Subtracting,
$$
 \sqrt3(B_3-B_4)=\frac{\sqrt3\pi}6-\frac14+
                  (y-x+1/2)^2-(x-1/2)^2
            \ \ge\ \frac{\sqrt3\pi}6-\frac12>0 .
$$
This contradicts equality. Hence all six exposed faces have degree three and there are no other exposed faces.

## 3. The forced flower

In cyclic order each exposed face has a run of three bounded contacts. The first and last are with its preceding and following exposed neighbors. At their shared exterior junction two successive faces have a straight seam; at its other end the third label is the middle contact of **both** runs. Thus the six middle contacts are with the very same label $a$. It cannot itself be on the cycle, since no face is its own neighbor. Its six sides are accounted for, as are all sides of the six exposed faces. The bounded adjacency graph is connected, so $n=7$.

Place the center site of $a$ at zero. Its six outward normals are the six vectors $z_k=(\cos(k\pi/3),\sin(k\pi/3))$ after rotation. The neighboring sites are therefore $z_k$. Writing $D=D_a$, the central side supports have distance $D/2$ from zero, and the junctions on the seam between petals $k,k+1$ are
$$
                     \frac D3(z_k+z_{k+1}),\qquad z_k+z_{k+1}.
$$
Positive central sides and positive radial seams say exactly $0<D<3$. Conversely these data give an embedded equilibrium throughout this interval. The central polygon is a regular hexagon of circumradius $D/\sqrt3$. Its vertices continue along their own radii to length $\sqrt3$. The outer arc of petal $k$ is the portion of the unit circle centered at $z_k$ described in polar coordinates by $r=2\cos\theta$ for angles $|\theta|\le\pi/6$ measured from $z_k$. Thus each arc stays in its sector at radius at least $\sqrt3$; the six arcs have disjoint interiors, and the prescribed $120^\circ$ angles follow from the radii and the hexagon.

The area of the central face is $\sqrt3 D^2/2$. By symmetry all six petal areas agree. Their common value equals the central area if and only if the latter equals (1) for $n=7$, $m=6$, i.e.
$$
 D=D_*=\sqrt{\frac{2(3\sqrt3+2\pi)}{7\sqrt3}}\ \in(1,3).
$$
This proves existence and uniqueness for the last row. The four normalized values in the table strictly decrease, for instance using $3<\pi<22/7$ and $5/3<\sqrt3<7/4$. Distinct rows therefore cannot occur together when all pressures and all areas agree. The non-nesting proof in [the local calculation](local.md) and the free placement of separate filled components finish the classification.

**Arithmetic detail.** If $\pi^2=a/b$ for positive integers $a,b$, take $f(z)=b^k z^k(\pi-z)^k/k!$. Its even derivatives at zero are integers: terms contributing have even powers of $\pi$, cleared by $b^k$, and the nonzero derivative orders are at least $k$. The same holds at $\pi$ by symmetry. Put $F=f-f''+f^{(4)}-\cdots$ through the last even derivative. Then $F+F''=f$ and $\int_0^\pi f(z)\sin z\,dz=F(0)+F(\pi)$ is a positive integer, yet is at most $2(b\pi^2/4)^k/k!\to0$. This standard integral argument proves the irrationality used in §1.

[Local calculation](local.md) · [Area-spread theorem](gap.md) · [Context, scope and exact diagnostics](sources.md)
