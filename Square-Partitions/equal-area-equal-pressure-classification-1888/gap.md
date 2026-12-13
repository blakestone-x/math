# A uniform area gap and the residual shape parameter

**Theorem.** In the same [finite free setting](theorem.md), keep the common pressure $p$ but allow arbitrary bounded-face areas. Define
$$
                W=p^2(\max_i A_i-\min_i A_i),\qquad
                c=\frac\pi6-\frac1{2\sqrt3}>0.2349 .
$$
If $W<c$, all connected components have one and the same type:
a disk, symmetric double, symmetric triple, or a regular six-petal flower with central offset $0<D<3$. In the last case different components need not have the same $D$, but each satisfies
$$
          |D^2-D_*^2|\le\frac{12}{7\sqrt3}W,\qquad
          D_*^2=\frac{2(3\sqrt3+2\pi)}{7\sqrt3}.
$$
The coefficient in this last estimate is exact for a single flower. In particular every connected topology outside the four listed types has $W\ge c$, **independently of size**. No optimality of the threshold $c$ is asserted.

## Proof

Use only the [local identities](local.md) and the geometric reconstructions of the four listed types in [the classification](theorem.md), not the irrationality argument. Normalize to $p=1$. In a component with junctions, read a cyclic word on the outer boundary, one bounded label per exterior arc. Each symbol belongs to one of the six types $(d,t)$ above. A label appears $t$ times. Two consecutive symbols are different faces sharing a straight edge with an exterior endpoint.

### The four exceptional types

From (7) in the local identities the fixed normalized areas are
$$
 \begin{array}{ll}
 B_{1,1}=2\pi/3+3/(4\sqrt3),&
 B_{2,1}=\pi/2+1/\sqrt3,\\
 B_{2,2}=\pi/3+6/(4\sqrt3),&
 B_{3,2}=\pi/6+7/(4\sqrt3).
 \end{array}
$$

A $(1,1)$ face has a seam with **both** endpoints exterior. Its neighbor must be another $(1,1)$, a $(2,2)$ or a $(3,2)$, since a run consisting of a single straight edge is required. The last two are smaller in area by at least $B_{1,1}-B_{2,2}=\pi/3-\sqrt3/4>c$. Two neighboring $(1,1)$ faces use every contact of each, so by connectivity this is precisely the double.

Suppose now there is a $(2,1)$ face. At either end of its run of two, the shared seam has one exterior endpoint, the other being a triangle with the **other bounded neighbor** of the $(2,1)$ face. This third label is exposed. A neighbor at the exterior junction cannot therefore be $(2,2)$, since both contacts of that type have two exterior endpoints. Apart from another $(2,1)$, the remaining possibilities are:
* $(3,1)$ with middle offset parameter $x=0$, whose area is $B_{3,1}(0)=\pi/3+5/(4\sqrt3)$;
* $(4,1)$ with one middle parameter zero, whose area by (8) is at most $\pi/6+7/(4\sqrt3)$ since $-y-y^2\le1/4$;
* $(3,2)$, of area $\pi/6+7/(4\sqrt3)$.

Each is smaller by at least $B_{2,1}-B_{3,1}(0)=\pi/6-1/(4\sqrt3)>c$. Thus the whole word consists of $(2,1)$ faces. Equation (2) gives three such faces, and all their contacts are with one another, leaving just the triple.

### The cyclic transition

The remaining types $(3,1),(4,1),(2,2),(3,2)$ contribute $1,0,0,-1$ respectively to (2), counted per **face**, not per letter. Thus a $(3,1)$ face exists. If the whole word does not have this type, some $(3,1)$ is next to a different type. A $(2,2)$ is impossible because the seam has just one exterior endpoint.

If the other face is $(3,2)$, the seam must belong to its run of two, so the opposite third label at the inner endpoint is exposed. Thus the $(3,1)$ parameter is $x=0$ and $B_{3,1}(0)-B_{3,2}=c$, excluded by $W<c$.

If it is $(4,1)$, use (8). For $0\le x<1$,
$$
 B_{3,1}(x)-B_{4,1}(x,y)
       = c+\frac{(y-x+1/2)^2+x(1-x)}{\sqrt3}\ge c .
$$
For $-1/2<x<0$, the common middle site has $D_a<1$. A site of minimal $D$ is therefore interior, so some face has area at most $\sqrt3/2$ by the minimum comparison. But $B_{3,1}(x)>B_{3,1}(0)>\sqrt3/2+c$. Once again the spread is too large.

Hence all exposed faces have type $(3,1)$. The turning count gives six, and their common middle neighbor forces the single flower by the contact argument in [§3](theorem.md#3-the-forced-flower), without assuming equal areas.

### Components and the remaining degree of freedom

The four possible component **means** are the four values in [the table](theorem.md), whether or not a flower has equal areas, by (6). Consecutive differences in descending order are
$$
           \pi/3-\sqrt3/4,\qquad
           \pi/6-1/(4\sqrt3),\qquad
           3\pi/14-2\sqrt3/21 .
$$
Each exceeds $c$. As the global spread bounds every difference of component means, only one type can occur. In a flower the central area is $\sqrt3 D^2/2$ and the six outer areas are identical. Its spread is exactly $7/6$ times the absolute difference of central and mean area. This gives $(7\sqrt3/12)|D^2-D_*^2|$, proving both the estimate and the assertion of sharpness for that estimate.
