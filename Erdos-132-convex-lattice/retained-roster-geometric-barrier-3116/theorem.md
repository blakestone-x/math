# A geometric barrier for selected diameter fans at the one-tenth threshold (3116)

Let a finite planar set have a diameter graph joining the pairs at greatest distance. Normalize the two greatest distinct distances to \(D_0>1\) and one. An isolate is a vertex with no diameter edge. A **selection** at \(U\) consists of four distinct sites \(U,L,R,Y\) with \(UL=UR=D_0,\ YL=YR=1\) and \(Y\) an isolate. Write \(q=UY\). Let \(h\) be the number of edge-bearing components of a diameter forest. Write \(r_i\ge2\) for the orders of the paths retained after dropping only leaf mates strictly intermediate between the extreme rays at a pivot. The examples below are paths already; no deletion of fan leaves is needed. Put \(s_i=r_i-2,\ J=h+\sum_i\lfloor s_i/3\rfloor\), and let \(F\) mean that some \(s_i\) is two modulo three.

**Theorem.** Assume some \(r_i\ge3\), so a selection is not precluded by degree alone. If neither \(J\ge4\) nor \(J=3\) with \(F\) holds, then for every \(n\ge 2\sum_i r_i-2h\) there is a planar set of \(n\) sites whose edge-bearing diameter components are paths of exactly these orders, with **every** interior path vertex selected and **every** selection satisfying \(q>1/10\). Consequently, no argument using only these retained orders and the existence of a selection can force a displacement at most one tenth on this side of the angular threshold. There is no requirement of an eleven-label gap condition, a prescribed minimum or prescribed intermediate fan leaves. These examples have two rare distances, so do not contradict any rare-distance result.

**Proof.** Sort the orders decreasingly. Subject to \(r_i\ge2\) and some \(r_i\ge3\), the permitted rosters form the coordinatewise downward closures, at each fixed \(h\), of
\[
             (9),\qquad (6,3),\quad(4,4),\qquad (3,3,3).
\]
Indeed \(h=1\) permits \(s_1\le7\); \(h=2\) permits two remainders without triples, or one triple with each remainder at most one; \(h=3\) permits no triples and each remainder at most one. No larger \(h\) is possible here.

It suffices to construct the four maximal rosters. Take a contiguous subpath of each required length, keeping only the selected isolates of its internal vertices. Deleting sites introduces no new pair. Each remaining path vertex still has a consecutive diameter neighbor since each subpath has at least two vertices. All kept isolates are still isolates and for each interior vertex the same two neighbors and its named isolate remain; at least one such triple and its isolate survive. Thus both top distances are unchanged. The templates below have no other unit pairs. In particular these are the entire lists of selected fans, since the two neighbors of a path vertex cannot share a second diameter mate in a forest. Each roster uses \(\sum_i r_i\) path vertices and \(\sum_i(r_i-2)\) named isolates. In each construction all sites are strictly within \(9/10\) of one center, so any additional distinct points in the open radius-\(1/20\) disk there, avoiding existing points, are isolates with no unit contact: their distances to existing sites are below \(19/20\) and their mutual distances below \(1/10\). This enlargement need not preserve the minimum, any multiplicity of a smaller length or the palette. The diameter and unit counts remain exactly \(\sum_i(r_i-1)\) and \(2\sum_i(r_i-2)\) respectively, both below \(n\).

Here are the original coordinates, using complex notation. Fix \(D_0=11/10\), \(A=D_0/2\), and define
\[
 Z(t)=\frac{1-t^2+2it}{1+t^2},\quad
 z=Z(2/13),\quad w=\overline z,\quad u=Z(1/100),\quad g=Z(29/50).
\]
All these directions have norm one.

* **Nine vertices.** Start at \(P_0=0,\ E_0=D_0\). For \(j=0,\ldots,7\), set \(P_{j+1}=P_j+(-1)^jE_j\); multiply \(E_j\) to get \(E_{j+1}\) by \(Z(3/20)\) if \(j\) is even and by \(Z(7/40)\) if \(j\) is odd.
* **Six and three.** Use the path
\[
 (-A+D_0(w-w^2),\, -A+D_0w,\, -A,\, A,\, A-D_0z,\, A+D_0(z^2-z)).
\]
With \(S=.51i,\ T=-.59i\), take the other path \((T,S,S+u(T-S))\).
* **Four and four.** Use \(P=(A-D_0w,A,-A,-A+D_0z)-.15i\), translating all four vertices, and the rotated path \(iP\).
* **Three, three and three.** For \(v=1,g,-\overline g\), take \(B=Av\) and the path \((-B,B,B-D_0uv)\).

Every consecutive pair is at distance \(D_0\). For each consecutive triple \(L,U,R\), put \(M=(L+R)/2,\ b=|L-R|^2\) and add
\[
            Y=M+(U-M)\sqrt{\frac{4-b}{4D_0^2-b}} .
\]
Since \(U-M\) is perpendicular to \(L-R\) and has squared length \(D_0^2-b/4\), this gives both named unit distances exactly. Also
\[
 UY=\frac{D_0^2-1}{\sqrt{D_0^2-b/4}+\sqrt{1-b/4}}>D_0-1=1/10
\]
as \(0<b<1\).

The [exact check](verify_sharpness.py) compares all unordered pairs in each template. Path coordinates are rational. For each nonnegative rational square-root argument \(c\), set \(k=10^8\), \(m=\lfloor\sqrt{\lfloor k^2c\rfloor}\rfloor\); the interval \([m/k,(m+1)/k]\) contains the square root by integer comparison. Use its affine image in each coordinate of \(Y\), reversing endpoints if necessary. Subtract the two coordinate intervals, square with lower endpoint zero on crossings of zero, and sum. All resulting squared distances have positive lower bounds. Path edges are exactly \(D_0^2\) in squared units, and the only remaining pairs not strictly below one are the exact unit contacts just proved. In the displayed template order the other squared distances are strictly below \(.980152,.996535,.996535,.932629\), respectively. The radius check uses the arithmetic mean of the original path vertices, excluding the added isolates. The finite comparisons therefore certify the exact constructions, not just approximations.

    set -o pipefail
    sha256sum -c 3116.sha256
    python3 -IB verify_sharpness.py | diff -u sharpness.txt -

This is a finite geometric construction with an exact arithmetic certificate. No novelty, formal verification, or external peer review is claimed.
