# Independent audit of the boundary lower bound

**Internal analytic PASS, 13 December 2026.** Reviewed the lower-bound note (SHA-256 2928e31a268ad3e5280db47c22536d5eb60c8bf46719ba66de0333178ff3ad93) against the graph structure and unit-area perimeter bound in batch 1757 (theorem SHA-256 aa4408dbd83a410f7c6b109c9aa890496530bb37bdda56ccbbaadd8dd24f6ea4, §§1–2). This review concerns the lower bound only.

* For at least two labels, the connected embedded trivalent graph has one boundary walk of its unbounded face. No edge is a bridge and no face occupies two sectors at a vertex, so the walk is a simple Jordan curve. Its filled interior contains every prescribed chamber up to null sets. Bounded faces of exterior label zero can only increase that area, hence the filled area is at least $N$. Connected prescribed labels are unnecessary.
* With the filled interior on the left, the right-hand exterior sector at each vertex has angle $120^\circ$. Thus the interior angle is $240^\circ$ and the signed turn is $-\pi/3$. The signed integral over smooth pieces is $2\pi+k_\infty\pi/3$, not the expression with a minus sign.
* Each outer edge is incident to a prescribed label of area one, so its length is at most that label's entire perimeter, bounded by an absolute $C$. Hence $k_\infty\ge L_\infty/C$. Weighted Cauchy–Schwarz gives outer energy at least $(\pi/(3C))^2 L_\infty$, and isoperimetry gives $L_\infty\ge2\sqrt{\pi N}$. No individual curvature sign is needed.
* At $N=1$ the unit-area disk has radius $1/\sqrt\pi$, perimeter $2\sqrt\pi$ and squared curvature $\pi$, giving exactly $2\pi\sqrt\pi$.

The matching upper bound and its deficit comparison are separate inputs. The lower bound does not force interior energy of this order. This is not external peer review.
