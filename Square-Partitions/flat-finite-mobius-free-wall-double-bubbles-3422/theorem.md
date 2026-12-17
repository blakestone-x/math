# A minimizing zigzag and the complete double-bubble profile of a flat Möbius strip with free boundary

## Result

Measure length so the single free boundary circle has length 1. Write
\[
  N_h=(\mathbb R_s\times[-h,h]_u)/\langle T\rangle,\qquad
       T(s,u)=(s+1/2,-u),\quad h>0,\quad A=2h .
\]
Thus the core has length \(1/2\), and the area is \(h\). Equivalently
use the radial picture \(s\bmod1,\ 0\le u\le h\), identifying
\(s\sim s+1/2\) at \(u=0\) only. The core is **not** a free wall.

Partition \(N_h\) measurably up to null sets into three prescribed
positive areas; write their doubles as
\[
                    0<\alpha\le\beta\le\gamma,\qquad
                    \alpha+\beta+\gamma=A .
\]
Let \(I_h\) be the minimum of half the sum of the three relative BV
perimeters. Each interior interface counts once, the wall not at all.
There is no connectivity constraint. Put
\[
 c=\sqrt{8\pi/3-2\sqrt3},\qquad
 \kappa=\pi/3,\quad \sigma=\sqrt3/2,\quad h_0=\kappa+\sigma .
\]
For \(0<a\le b\), use the planar standard double bubble \(F(a,b)\)
and symmetric chain \(C_H(a,b)\) of period \(H\) defined in §1.
Set
\[
\begin{aligned}
 \Phi(a,b)&=\min\{F(a,b), C_1(a,b), 2+\sqrt2\,c\sqrt a,4\},\\
 \Psi_H(a,b)&=\min\{F(a,b), C_H(a,b), 2H+c\sqrt a,3H\}.
\end{aligned}
\]

**Theorem.** The doubled minimum is
\[
 \boxed{\displaystyle 2I_h=J=\min\{\Phi(\alpha,\beta),\
             \Psi_{2A}(\alpha,\beta),\ Z\},\qquad Z=3A+\sigma .}     \tag{1}
\]
Every tying score gives the indicated minimizers. Include isometries
and permutations of equal areas. There are no further minimizers.

1. **Plane, \(F\).** Put the line of centers of the planar pair of
   areas \(\alpha,\beta\) on a lifted wall and project its inward half.
2. **Horizontal chain, \(C_1\).** The longitudinal axis of symmetry of
   a unit-period pair lies on the free wall in radial coordinates.
   Keep the inward half.
3. **Transverse chain, \(C_{2A}\).** Run the chain in the \(u\)
   direction. Cut at midpoints of its two successive axial intervals
   to obtain the two lifted walls \(u=\pm h\), and project this half.
4. **Horizontal lens, \(2+\sqrt2 c\sqrt\alpha\).** Insert a full
   lens of area \(\alpha/2\) at any point of the common circle of two
   radial bands. The widths before insertion are
   \((\beta+\alpha/2)/2,(\gamma+\alpha/2)/2\), in either order.
5. **Transverse lens, \(4A+c\sqrt\alpha\).** Use two full segments
   between lifted walls, at constant \(s\), with spacings
   \((\beta+\alpha/2)/(2A),(\gamma+\alpha/2)/(2A)\) modulo \(1/2\).
   Insert half a lens of full area \(\alpha\) on one segment, centered
   at either wall endpoint, and repeat by the glide.
6. **Radial bands, 4.** Three consecutive radial bands in any order.
7. **Transverse bands, \(6A\).** Three full segments at constant \(s\)
   with successive spacings \(\alpha/(2A),\beta/(2A),\gamma/(2A)\)
   in any cyclic order modulo \(1/2\).
8. **Zigzag, \(Z\).** A periodic straight row with three alternating
   spokes per glide, as constructed uniquely for assigned areas in §2.

Here a full lens of area \(v\) on a line of unit normal \(e\) is a
translate of \(r[B_1(e/2)\cap B_1(-e/2)]\) with \(r=2\sqrt v/c\).
It removes \(v/2\) from each neighbor, has axial span \(\sqrt3 r\),
extends \(r/2\) toward each neighbor, and costs \(c\sqrt v\) in excess
of the deleted straight segment.

For three **equal areas** the formula simplifies to
\[
           2I_h=\min\{6A,\ 3A+\sigma,\ h_0+4A/3,\ 4\}.             \tag{2}
\]
The phases are transverse bands, zigzag, horizontal chain and radial
bands in that order, with just the adjacent ties at
\[
                A=\sqrt3/6,\quad \pi/5,\quad 3(4-h_0)/4 .
\]
Thus unlike the closed Klein bottle [K] or the two-wall finite cylinder
[X], this free-wall quotient really needs a tiling phase. This is
not the complete noncompact Möbius surface of [M].

## 1. Comparison profiles

We recall the conventions of [X, §§1–3]. For \(0<x<1,\ 1/2\le y<1\)
put
\[
 z=1-y,\qquad \lambda=\pi/6,\qquad
 \delta=\arctan\frac{y-z}{\sqrt3+2yz/x},\qquad v_\pm=\lambda\pm\delta,
\]
\[
 j(v)=v/\sin v,\quad M(v)=\frac{v-\sin v\cos v}{2\sin^2v},
                  \qquad j(0)=1,\ M(0)=0 .
\]
The chain chart is
\[
 \begin{aligned}
 B&=xz+z^2 M(v_-)+x^2 M(\delta),\\
 D&=xy+y^2 M(v_+)-x^2 M(\delta),\\
 W&=xj(\delta)+yj(v_+)+zj(v_-),\\
 (a,b)&=H^2(B,D),\qquad C_H(a,b)=2HW .
 \end{aligned}                                                     \tag{3}
\]
Take \(+\infty\) when there is no inverse. Transverse separator chords
of length \(Hx\) bound successive axial intervals of lengths \(Hy,Hz\).
Each separator bows into the longer interval, with half-angle
\(\delta\). On both sides the exterior arcs over the intervals bow
outward with half-angles \(v_+,v_-\), respectively. The transverse
width is \(Hw\) with \(w=x+y\tan(v_+/2)\). See [M, §2] for the
construction and unique nonsingular inverse.

For a planar bubble use common chord \(d\), separator half-angle
\(0\le\theta<\kappa\), and exterior half-angles
\(U_\pm=2\kappa\pm\theta\). By [C, Proposition 7.1.1],
\[
  a=\tfrac12d^2[M(U_-)+M(\theta)],\quad
  b=\tfrac12d^2[M(U_+)-M(\theta)],\quad
  F=d[j(U_-)+j(U_+)+j(\theta)] .                                    \tag{4}
\]
In particular \(F(a,a)=k\sqrt a,\ k=4\sqrt{2\pi/3+\sqrt3/4}\).

The following facts and their endpoint conventions will be used:

* \(\Phi\) is twice the minimum on the free half-cylinder with
  unit wall and prescribed areas \(a/2,b/2\) [Y]. It satisfies
  \(\Phi(a,b)\le h_0+2(a+b)\) [Y, §1]. The profile \(\Psi_H\) is the
  ordinary infinite-cylinder minimum at areas \(a,b\), circumference
  \(H\) [C, Corollary 6.3; T; X, §1].
* Sort before evaluation. Both profiles are continuous and nondecreasing
  in the positive masses. A coordinatewise increase of the pair that
  changes at least one sorted mass is strict if the larger pair uses
  a planar or chain winner. Locally the profiles are minima of smooth
  scores, allowing sorting at ties; no potentially active chain
  escapes a missing endpoint at positive limiting masses [X, §1].
  The derivatives of every active score obey
  \[
                  0\le \partial_b\le\partial_a\le\sqrt{\pi/a}.       \tag{5}
  \]
  Indeed the ordering is the pressure ordering from (4), the chain
  identity \(\partial_a C_H-\partial_b C_H=2\sin\delta/(Hx)\), or
  immediate for lenses and bands. The bound is [X, (6)]. Each planar
  derivative in its own area \(v\) is strictly below \(\sqrt{\pi/v}\).
  In particular \(F\) at fixed sum is largest at equal areas.
* Extend \(\Phi\) symmetrically by
  \(\Phi(v,0)=\min(2,2\sqrt{\pi v})\). For nonnegative mass vectors
  \(v,w\) with both entries of \(v+w\) positive, [X, §3] gives
  \[
                       \Phi(v)+\Phi(w)\ge\Phi(v+w).                 \tag{6}
  \]
  Equality requires one zero vector, or distinct single-label
  supports with both costs 2, total cost 4 and both positive masses
  at least \(2/c^2>1/\pi\). A single-label half-cylinder attaining
  2 in this latter range is a wall band.

## 2. Constructing the zigzag

Let \(r_i>0\), indexed modulo 3, have sum \(1/2\). In the covering strip
put \(s_{i+1}=s_i+r_i\) for all integer indices, and
\[
 d_i=\frac{1/2-2r_{i+1}}{2\sqrt3},\qquad
 P_i=(s_i,(-1)^i d_i).
\]
Join \(P_i\) to \(P_{i+1}\), and add the vertical spoke from \(P_i\)
to \(u=(-1)^ih\). Since \(d_i+d_{i+1}=r_i/\sqrt3\), the row has
alternating slopes \(\mp1/\sqrt3\). The glide sends index \(i\) to
\(i+3\). When \(Z\le6A\) we have \(h\ge1/(4\sqrt3)\), so that all
\(|d_i|<h\); the graph and spokes are embedded. The row length per
glide is \(1/\sqrt3\) and the three spokes cost
\(3h-1/(4\sqrt3)\), giving doubled cost \(Z\).

Each chamber has one wall interval spanning two row gaps. Index it by
the omitted gap \(r_i\), so its other indices are \(j=i+1,k=i+2\).
Trapezoid areas give its original (not doubled) area as
\[
  g_i=h(1/2-r_i)+\frac{r_jr_k-r_i(1/2-r_i)/2}{\sqrt3},\qquad
                         \sum g_i=h .                             \tag{7}
\]
The three chambers on the quotient are distinct; on the orientation
cover a chamber and its glide mate are assigned the same label.

If \(Z=J\), necessarily \(\gamma<A/2\). Otherwise \(\alpha+\beta\le A/2\),
so (5) gives
\[
   J\le F\le k\sqrt A/2<2\sqrt{3\sigma}\sqrt A\le Z .
\]
Thus every desired original area \(a_i\) is less than \(h/2\).
On the closed gap simplex, \(g_i\ge h/2\) on \(r_i=0\).
Consequently \(r\mapsto r+\varepsilon(g(r)-a)\) maps this simplex
to itself for sufficiently small positive \(\varepsilon\): each
coordinate has a strictly positive increment near its zero face and
bounded increment elsewhere. Brouwer's theorem gives an interior
fixed point satisfying (7).

It is unique for those assigned areas. With \(s_2=\sum_{j<k} r_jr_k\),
\[
          g_i=h(1/2-r_i)+s_2/\sqrt3-(\sqrt3/2)r_i(1/2-r_i).
\]
For a nonzero tangent vector \(\sum b_i=0\), at interior \(r\)
\[
 b\cdot Dg\,b=\sum_i[-h-(\sqrt3/2)(1/2-2r_i)]b_i^2
    <(-h+\sqrt3/12)\sum b_i^2\le0 .
\]
Here \(\max b_i^2\le(2/3)\sum b_i^2\), and the squares cannot all
coincide. Integrating on a segment proves injectivity.

## 3. Fitting every other winning score

The two band constructions always fit. The horizontal lens has
\(\sqrt3 r<1\) and both radial gaps greater than \(r/2\), by its
comparisons with \(4,F\) as in [Y, §1]. For the transverse half
lens apply [X, §2, vertical lens] with period \(2A\): comparison
with \(6A,F\) gives \(\sqrt3 r<2A\) and both spacings greater than
\(r/2\). The retained half fits between the lifted walls without
meeting the other interface or its glide copies.

### 3.1. Chains

In fact, for either winning chain we have
\[
                             w<2D+B.                               \tag{8}
\]
In (3), [X, §2] proves this for \(y\ge3/4\) or \(x\ge1/4\):
using \(M(v)\ge(2/3)\tan(v/2)\) for \(0\le v\le\pi/3\),
\[
 2D+B-w\ge xy-x^2M(\delta)+(4y/3-1)y\tan(v_+/2)+z^2M(v_-).
\]
The first two terms are positive; for \(x\ge1/4\) they are at
least \(9/80\), while the next term is at least \(-1/(6\sqrt3)\).

It remains to treat \(x<1/4,\ y<3/4\), giving \(\delta\le4x/3\).
If \(x\le .04\), then \(M(v_+)<.21\), so
\[
 B+D\le .04+.21(5/8),\qquad
 F(B,D)\le2\sqrt{2\pi(B+D)}<2\pi/3\le2W .
\]
Indeed \(yj(v_+)+zj(v_-)\ge j(\lambda)\) by convexity and
monotonicity of \(j\) (or its logarithm, whose second derivative
is \(\csc^2v-1/v^2>0\)). This contradicts the planar comparison
after rescaling. Thus \(x>.04\). Now use
\[
 \tan(v_+/2)\le .268+2\delta/3,\qquad M(v_-)\ge(\lambda-\delta)/3,
 \qquad y(1-4y/3)\le1/6,\quad z^2\le1/4 .
\]
The quadratic \(\lambda(1-y)^2/3-.268y(1-4y/3)\) is greater than
\(-.005\). Since \(M(\delta)<1/5\),
\[
          2D+B-w>.45x-.005-(1/12+1/9)4x/3>0 .
\]
This proves (8). Thus the horizontal half chain has depth
\(w/2<(2\beta+\alpha)/2\le h\). For the transverse chain its
entire horizontal span satisfies
\(2Aw<(2\beta+\alpha)/(2A)\le1/2\), so no glide copy can meet it.

### 3.2. The planar pair and its glide copies

A plane winner need not be placed inside a radial chart. Take the
lifted wall \(u=h\). Write \(R\ge r>0\) for the exterior radii
of the planar bubble in (4), \(q=r/R\), and \(D_0\) for its center
distance. By the circle geometry
\[
                   D_0=R\sqrt{1-q+q^2}\le R .
\]
Both chambers lie in their respective exterior disks: on the smaller
side the extra separator segment has \(\theta<\pi-U_-\), and on
the larger side a segment is subtracted. By [Y, §1], a winner has
\(F<\pi\) and diameter below 1, since \(F\le4,2+\sqrt2 c\sqrt\alpha,
h_0+2(\alpha+\beta)\). By (4),
\(F>2\pi R\), since \(U_->\pi-U_+\) and \(j\) increases. Thus
\(R<1/2\) and, using \(F\le6A\), also \(R<3A/\pi<A\).
The inward half does not reach the opposite wall; copies based on
the same wall are separated by the diameter bound.

For copies based on opposite walls the vertical offset is \(A\),
and the horizontal offset for corresponding centers is at least
\(1/2\). To check the cross distances too we prove
\[
                 A^2+1/4> D_0+3qR^2,\qquad
                 A^2+1/4>4R^2 .                                  \tag{9}
\]
The first is equivalent to
\(A^2+(1/2-D_0)^2>(R+r)^2\). These are strict disk clearances.

Put \(\phi=\kappa-\theta\in(0,\kappa]\). Directly from (4),
\[
 \begin{aligned}
 q&=\sin\phi/\sin(\kappa+\phi),\\
 H_*:=\frac{2\beta+\alpha}{R^2}
  &=2\pi-2(\phi-\sin\phi\cos\phi)
     +2\sin^2\phi\,[M(\kappa+\phi)-M(\kappa-\phi)] .
 \end{aligned}
\]
Both increase in \(\phi\). For the second, \(M'\) is convex on
\([0,2\kappa]\): by the Euler sine product
\(1-v\cot v=2\sum_{n\ge1}v^2/(n^2\pi^2-v^2)\) on \(|v|<\pi\),
and \(M(v)=\tfrac12(1-v\cot v)'\) has nonnegative power-series
coefficients. Writing \(\Delta M=M(\kappa+\phi)-M(\kappa-\phi)\),
\[
 \begin{aligned}
 H_*'/(2\sin^2\phi)
   &=-2+2\cot\phi\,\Delta M+M'(\kappa+\phi)+M'(\kappa-\phi)\\
   &\ge -2+(4\phi\cot\phi+2)M'(\kappa)>0 ,
 \end{aligned}
\]
using \(\phi\cot\phi\ge\kappa/\sqrt3\) and
\(M'(\kappa)=(1-\kappa\cot\kappa)/\sin^2\kappa\).
So \(A\ge 2\beta+\alpha\ge2\pi R^2\), proving the second
inequality of (9) by \(A^2+1/4\ge A\).

At \(\phi=.8,.93\) respectively, \(q<.75,.88\) and
\(H_*>6.70,7.10\). Consequently in the ranges
\((0,.75],(.75,.88],(.88,1]\) for \(q\), take corresponding
upper bounds \(Q=.75,.88,1\) and lower bounds
\(H_*\ge H_1=6.28,6.70,7.10\). The first margin in (9) is at least
\[
 H_1^2 R^4+1/4-R-3QR^2
 \ \ge\ [2(.23)^2 H_1^2-3Q]R^2-R+[1/4-(.23)^4H_1^2]>0.
\]
The leading coefficients exceed 1 and the discriminants are less
than \(-.073,-.049,-.016\), respectively. This proves (9), and
§§2–3 prove \(2I_h\le J\) including every tying construction.

## 4. Regularity and the two possible cuts

BV compactness gives a minimizer and lower semicontinuity of the
minimum in the positive areas. Reflect across the single wall.
The double is the Klein bottle obtained by adjoining the translation
\(u\mapsto u+4h\) to the glide \(T\), with matching traces and
therefore doubled areas and doubled cost. No unrestricted minimality
on this Klein bottle is assumed.

The local argument of [X, §4; Y, §2] applies without an orientation
choice on the surface. In brief, two smooth interior fields correcting
independent areas can be supported away from any given point, since
otherwise a nontrivial linear combination of two label indicators is
distributionally constant on the connected punctured interior.
Their flows correct small area errors with cost at most a constant
times the errors. A local competitor in the double near the wall
can be compared separately in the two halves; a new jump on the
wall has nonnegative cost. This gives local perimeter almost-minimality.
By [CLM, Theorem 5.2] the double has a finite regular network with
only triple vertices, at \(120^\circ\) with distinct incident labels.
A triple vertex cannot be fixed by label-preserving wall reflection.
A regular edge there must cross orthogonally, since reflection cannot
swap its two labels. First variation with the same area corrections
gives pressures \(p_i\), modulo a common constant, with signed
curvature \(p_i-p_j\) on an edge having label \(i\) locally on the
left and \(j\) on the right. This law continues across the wall.
Use open chamber representatives, relatively open at the wall.

In either cut below, write \(D_*\) for the cutting label and
\(a\le b\) for the doubled areas of the other two labels. In
particular \(a\ge\alpha,\ b\ge\beta\).

### 4.1. A chamber carries an essential loop

Such an open chamber contains a simple essential loop in the
interior, by splitting a generic representative at self-intersections
and retaining nonzero winding. For a one-sided loop take the boundary
of a small tubular neighborhood instead; its winding is doubled.
The resulting two-sided essential simple loop cuts off a Möbius
side and a wall annulus. Indeed in the orientation cover, an annulus
of circumference 1, there are two disjoint simple essential lifts
interchanged by \(T\), each primitive and separating the walls
by the Jordan curve theorem. The region between them is invariant,
while the two outer annuli are interchanged.

Keep the middle region in the infinite Möbius surface of core length
\(1/2\), extending to the outside by \(D_*\). Keep the outer annulus
adjacent to \(u=h\) in a free half-cylinder, extending inward past its
cut by \(D_*\). These extensions cost nothing and the costs add,
because the cuts have collars of \(D_*\); there is no requirement
that they be straight. Let \(v,w\) denote the doubled area vectors
of the non-cut labels in the middle and outer pieces respectively,
so \(v+w=(a,b)\).

The outer doubled cost is at least \(\Phi(w)\). For the middle
piece, dilating by 2 identifies its doubled cost with an actual
cost on the infinite Möbius surface of core length 1, at areas
\(2v\). If both entries are positive, [M] gives
\[
 I_M(2v)=\min\{F(2v), C_1(2v),2+\sqrt2 c\sqrt{v_{\min}},4\}
                                                   \ge\Phi(v) .
\]
Indeed if the plane or chain wins, \(I_M(2v)=\Phi(2v)>\Phi(v)\)
by §1, as \(\Phi(2v)\) has the same plane and chain scores and a higher
lens score. Otherwise the displayed lens and band scores already bound
\(\Phi(v)\). For a single positive coordinate \(v_0\), the middle
cost after dilation is at least
\(\min(2,2\sqrt{2\pi v_0})\ge\Phi(v_0,0)\):
below 2 the finite set admits a section and [B, §§1–2, (2)] applies.
For \(v_0>1/\pi\), equality at 2 gives a central band by
[K, §4.2]. A zero vector costs zero.

Thus
\[
           2I_h\ge\Phi(v)+\Phi(w)\ge\Phi(a,b)
                       \ge\Phi(\alpha,\beta)\ge J .               \tag{10}
\]
If both vectors are nonempty at equality, (6) and the single-label
equalities give a central band and a wall band with \(D_*\) between.
Otherwise the nonempty side minimizes on its extension, by [M] or
[Y]. On the middle side only a lens or nested bands can give equality;
on the wall side every horizontal type or the plane is possible.
A plane or chain requires \(a=\alpha,b=\beta\) by strict increase;
a lens requires \(a=\alpha\) by its smaller-area dependence and
gives the two complementary radial widths of (1). In particular the
strict lens clearances in §3 apply even on the middle side. Radial
bands have precisely the orders listed. Returning each extended
piece to the strip changes no non-cut label: all additions were
\(D_*\). This also covers outer cuts not contained in a radial chart.

### 4.2. A lifted chamber crosses the strip

Suppose no chamber carries an essential loop. Every chamber component
therefore lifts injectively to the strip. If such a lift meets both
walls, take a proper simple arc in it joining them. Its glide
translates are disjoint, since the projection of the chosen lift
is injective and the chamber has trivial winding. The arc separates
the strip into left and right sides, and \(T\) preserves the ends;
hence these translates are successively ordered and tile by the
compact regions between neighbors. Keep one such fundamental region
and fill the rest by \(D_*\), with no added perimeter. Reflect across
the two lifted walls into an ordinary infinite cylinder of period
\(4h=2A\). Now
\[
                   2I_h\ge\Psi_{2A}(a,b)
                       \ge\Psi_{2A}(\alpha,\beta)\ge J .           \tag{11}
\]
At equality the doubled cluster is a cylinder minimizer with
label-preserving reflection. Exactly as in [X, §4.1], the plane
has its line of centers on a lifted wall, a chain is cut at the
midpoints of the axial intervals, and a lens is centered at a wall
endpoint of a full transverse interface. Indeed reflection preserves
both planar centers in a common lift, or preserves the two chain
intervals individually, or fixes the sole lens center, respectively.
A plane or chain uses \(a=\alpha,b=\beta\); a lens uses \(a=\alpha\)
and either choice of remaining exterior gives the two spacings in
(1). The double band yields three transverse bands. Restriction
to the strip and projection by \(T\) recover precisely these shapes.

## 5. A universal perimeter budget

Let \(P_0=\sqrt\pi(\sqrt\alpha+\sqrt\beta+\sqrt\gamma)\).
We prove
\[
                         J<P_0+.912\sqrt\alpha .                   \tag{12}
\]
The constants matter here; rational guards for the elementary
comparisons are given in §8.

Put \(t=\sqrt\alpha,\ x=\sqrt{\beta/\alpha},\
y=\sqrt{\gamma/\alpha},\ T_0=1+x^2,\ S=T_0+y^2\), so \(A=St^2\).
These are not chain parameters. By the individual planar derivative
bound of §1, \(F(1,x^2)-2\sqrt\pi x\) decreases strictly for \(x\ge1\).
Consequently
\[
 (J-P_0)/t\le F(1,x^2)-2\sqrt\pi x-\sqrt\pi(1+y-x).
\]
If \(y-x\ge .08\), the right side is at most
\(k-3.08\sqrt\pi<.901\). If \(x\ge1.46\), use the trial in (4)
given by \(d=1.2735,\ \theta=.239\). Its areas exceed \(1,1.46^2\)
and its cost is below \(7.858\). Hence by monotonicity of the
planar perimeter the bound is at most
\(7.858-3.92\sqrt\pi<.9101\).

It remains to consider \(1\le x\le1.46,\ y=x+\eta\) with
\(0\le\eta\le .08\). The two band costs, the zigzag score, and §1 give
\[
       J/t\le\min\{6St,\ 3St+\sigma/t,\ h_0/t+2T_0t,\ 4/t\}.
\]
Consecutive intersections occur, in increasing order, at
\[
   t_0^2=\sigma/(3S),\quad t_1^2=\kappa/(T_0+3y^2),\quad
   t_2^2=(4-h_0)/(2T_0);
\]
use \(\sigma<\kappa\) and \(T_0\le2y^2\). The first and last
functions are monotone, the two middle ones convex. On the four
successive intervals use the four bounds in order. Thus it suffices
to check the three intersection values
\[
 E_0=\sqrt{6\sqrt3 S},\quad
 E_1=\frac{\sigma}{\sqrt\kappa}\sqrt U+
        3\sqrt\kappa\frac{S}{\sqrt U},\quad
 E_2=4\sqrt{\frac{2T_0}{4-h_0}},\qquad U=T_0+3y^2
\]
after subtracting \(p=\sqrt\pi(1+x+y)\).

Each difference is separately convex in \(x,\eta\). For the only
nonobvious term \(S/\sqrt U\), its second derivative in \(y\)
with \(x\) fixed is \(T_0(15y^2-T_0)/U^{5/2}>0\).
With \(\eta\) fixed write it as
\[
              \tfrac12\sqrt U+
              \tfrac12(1-2\eta x-\eta^2)U^{-1/2}.
\]
The first term is convex as a norm of an affine function; in the
second both factors are positive, nonincreasing and convex, since
\(3(U')^2\ge2UU''\) in \(x\). The maxima thus reduce to the four
corners. There \(E_0-p<.48,\ E_1-p<.901,\ E_2-p<.222\),
proving (12).

## 6. A no-cut optimizer at maximal gap has equal pressures

If neither cut applies, each chamber component of the doubled Klein
bottle lifts to a bounded planar region. Indeed folding a loop in it
back to \(N_h\) preserves the horizontal displacement of its lift,
which must therefore vanish by §4.1. Any remaining nonzero deck
displacement is a multiple of \(4h\) vertically. Such a lifted path
crosses two consecutive wall lines \(u=(2n+1)h\); a subpath between
them folds to a wall-to-wall path in a lifted original chamber, which
is forbidden by §4.2. Components have compact embedded closures with
corners because each incident label has just one sector at a vertex.
Loops in a closure push to its interior, so its lift also exists and
is embedded, projecting to the original inclusion. Planar
isoperimetry on all component lifts yields \(2I_h\ge P_0\).

Hold \(h\) fixed. The gap \(J-2I_h\) is nonnegative by §§2–3 and
upper semicontinuous by §§1,4. If its supremum is positive,
a sequence approaching that supremum eventually has positive gap,
hence no cut by (10)–(11). Along it
\[
       J-2I_h\le2\sqrt\pi(\sqrt\alpha+\sqrt\beta)-P_0
                                     \le\sqrt{\pi\alpha},
\]
so the sequence stays away from degenerate triples and a positive
maximum is attained. If the supremum is zero every interior triple
is a maximizer. As in [K, §6], it is therefore enough to prove that
**any no-cut minimizer at a gap maximum** has cost \(Z\) in the double
and is the zigzag. This will both force the maximum gap to be zero
and classify any such tie.

Take that minimizer. A transfer of doubled area \(\varepsilon>0\)
from label \(i\) to label \(j\), made by interior flows as in §4,
gives
\[
        J'-J\le 2I_h'-2I_h\le(p_j-p_i)\varepsilon+o(\varepsilon).
\]
Every active score has its three mass slopes (including zero for
the omitted label) in decreasing order of slope for increasing
masses, lying in \([0,\sqrt{\pi/\alpha}]\) by (5). This includes
the constant \(Z\) at fixed \(h\). For the lower estimate on
\(J'-J\), take a sequence of new active scores. After extraction,
a fixed sorting and a single smooth score extending to an active one
at the original data suffice by §1. Thus the difference is at least
\(-\sqrt{\pi/\alpha}\varepsilon+o(\varepsilon)\) even at ties.
For a transfer from a strictly larger to a smaller mass it is
at least \(o(\varepsilon)\) by the ordering. Swapping the directions
when needed, we obtain
\[
    |p_i-p_j|\le\sqrt{\pi/\alpha},\qquad
    p_H=P\ge p_B=q\ge p_D=0,                                      \tag{13}
\]
where \(H,B,D\) label the areas \(\alpha,\beta,\gamma\), respectively,
ordering any area ties by pressure and subtracting the lowest pressure.
The symbols \(B,D\) here are labels, not the chart coordinates.

An inner boundary curve on any component lift has turning \(-2\pi\)
with that component on its left, including a positive turn of \(\pi/3\)
at each vertex. By (13) its length is at least \(2\sqrt{\pi\alpha}\).
The outer boundaries alone already pay \(P_0\) in half-perimeters,
contradicting (12) if there is a hole. Thus all components are disks.
A vertex-free interface circle would bound an entire disk on each
side, giving a sphere, impossible. For \(f\) disks in the doubled
Klein bottle, Euler and trivalence give \(2f\ge6\) junctions. Each
label has precisely \(2f\) corners across all its disks.

Assume \(P>0\). Each \(H\)-disk has an even number \(n\) of corners
because its two neighbors alternate, and
\[
               \int k_{\rm signed}=2\pi-n\pi/3>0 .
\]
Its arcs have nonnegative curvature, strictly positive against \(D\).
Thus \(n\le4\), its integrated curvature is at least \(2\pi/3\),
and its perimeter is at least \(2\sqrt{\pi\alpha}/3\) by (13).
There are at least two \(H\)-disks.

If there are at least three, group them into three nonempty groups
of areas \(a_i\) summing to \(\alpha\). Their half-perimeters
are at least \(\sqrt{\pi\alpha}\max(1/3,\sqrt{a_i/\alpha})\).
The sum of the three maxima is at least \((2+\sqrt7)/3\).
Indeed their squares are at least \(1/9\) and sum to at least 1;
reduce that sum to 1 and minimize the concave sum of square roots
at a vertex of the truncated simplex. Thus
\[
         2I_h-P_0\ge(\sqrt7-1)\sqrt{\pi\alpha}/3>.912\sqrt\alpha,
\]
contradicting (12).

There are exactly two \(H\)-disks. Since \(2f\le8\), necessarily
\(f=4\), the two high disks have four corners each, and \(B,D\) have
one eight-corner disk each. Let the involution of the double reflect
in the free wall. The latter two disks are invariant. An invariant
disk meets the wall in precisely one interval: it must meet it by
connectedness; it is the double of a connected half glued on a
positive number \(n_*\) of intervals, so
\(1=2\chi(\text{half})-n_*\le2-n_*\).
There are no junctions on the wall, and a full wall circle is
impossible in a planar lift since it is essential in the double.

If both \(H\)-disks were invariant too, there would be four successive
wall intervals in cyclic order \(H,B,H,D\), since adjacent intervals
have distinct labels. A half of an \(H\)-disk then has exactly two
interior junctions and three successive interfaces. Its first and
last neighbors are the same by alternation, contradicting the
two distinct neighbors on the wall. So the high disks are exchanged,
each of area \(\alpha/2\).

We need the extra cost of **both** extremal labels in this last
topology. Put
\[
       K_4=\sqrt{\pi+4(1/\sqrt3-\pi/6)},\qquad
       K_8=\sqrt{8(\sqrt2-1)} .
\]

* Each \(H\)-disk is convex by nonnegative turning, with four
  exterior turns \(\pi/3\). Its half-perimeter is at least
  \(K_4\sqrt{\alpha/2}\). Indeed take the convex body cut out by
  the supporting half-planes of the unit disk for all smooth
  outward normals of the chamber, including their limits. The four
  omitted normal intervals of length \(\pi/3\) replace four circular
  arcs by pairs of tangents. The body has area \(K_4^2\) and support
  function 1 on each used normal, so the Wulff inequality [W] gives
  the stated bound. Straight sides cause no problem; their normal
  remains in the support set.
* The \(D\)-disk has only nonpositive signed curvature along its
  smooth arcs. Its convex hull is generated by its eight vertices:
  a generic linear functional cannot have a maximum on the interior
  of a negatively curved edge, and on a straight edge an endpoint
  suffices. The hull perimeter is at most that of the disk, by
  convexification. Its area is at least \(\gamma\), so polygonal
  isoperimetry for at most eight vertices gives half-perimeter
  at least \(K_8\sqrt\gamma\).
* The perimeter of \(B\) is no smaller than that of \(D\). Indeed,
  with \(L_{ij}\) total common interface lengths, turning on those
  two eight-corner disks gives
  \[
    P L_{HD}+qL_{BD}=2\pi/3,\qquad
    (P-q)L_{HB}-qL_{BD}=2\pi/3 .
  \]
  Hence \(P(L_{HB}-L_{HD})=q(L_{HB}+2L_{BD})\ge0\).

Adding yields
\[
 \begin{aligned}
     2I_h&\ge\sqrt2\,K_4\sqrt\alpha+2K_8\sqrt\gamma,\\
     2I_h-P_0&\ge(\sqrt2 K_4+2K_8-3\sqrt\pi)\sqrt\alpha
                                        >.914\sqrt\alpha .
 \end{aligned}
\]
Here \(\beta\le\gamma\) and \(K_8>\sqrt\pi\). Again (12) is
violated. Thus all pressures agree.

## 7. Counting straight rows

The equal-pressure network is straight, and every doubled disk has
six corners by turning. Lift the original partition to its annular
orientation cover, \(s\bmod1,\ -h\le u\le h\), where the total
interior length is \(2I_h\). The faces here are disks: any face
touching a wall is half an invariant disk as in §6, hence a disk,
and the others already are disks. Passing to the orientation cover
preserves this. The graph with the two walls adjoined is connected
because attaching its disk faces along connected boundaries gives
the connected annulus. Thus each interior graph component reaches
a wall. Orthogonality and the triple angles propagate just three
unoriented directions: vertical and the two slopes
\(\pm1/\sqrt3\).

At any vertex the two oblique edges continue a path strictly
monotone in \(s\), one to the left and the other to the right.
They have no endpoints at the walls. Hence they form disjoint
simple essential rows each winding once in the annulus, by
primitivity, and each has length \(2/\sqrt3\). There is at least
one row since there are junctions. Write \(m\) for their number.
At peaks the vertical edge goes up, at valleys down. Vertical edges
join consecutive rows or a row and a wall: each row is a graph
over the whole circle. The number of peaks equals the number of
valleys on any one row. Matching the vertical endpoints through
the intervening strips shows these numbers have the same value
\(n\) on every row and that each wall has \(n\) endpoints.

On the top row the labels above successive intervals between peaks
form a three-cycle. To see it, the two upper labels at a peak are
distinct; the label immediately below the peak is the third one.
Across the intervening valley the label below changes, so consecutive
peaks have distinct third labels. Hence any three consecutive upper
labels are pairwise distinct, also when read cyclically. Thus
\(3\mid n\).

The vertical lengths sum to
\[
        2hn+\sum_{\rm rows}
                \big(\sum_{\rm valleys}u-\sum_{\rm peaks}u\big)
                          =An-\frac{m}{2\sqrt3} .
\]
Indeed the descending edges on each row have total horizontal
projection \(1/2\) by periodicity and equal absolute slopes.
Adding the oblique lengths,
\[
                       2I_h=An+m\sigma\ge3A+\sigma=Z .
\]
Since \(2I_h\le J\le Z\), equality is necessary, with exactly
one row and three peaks. Index the six alternating vertices in
increasing \(s\) starting with a peak. The glide shifts them by
three places and reverses height, so their three successive gaps
sum to \(1/2\) and repeat. Their signed heights \(d_i=(-1)^iu_i\)
satisfy \(d_i+d_{i+1}=r_i/\sqrt3\) and are 3-periodic, forcing
exactly the values of §2. The labels are fixed by the top three
intervals and the glide. This proves the required no-cut conclusion
at a gap maximum and hence (1) with all equality cases.

## 8. Equal areas and elementary numerical guards

For \(\alpha=\beta=\gamma=A/3\) the chart (3) gives
\(y=1/2,\ \delta=0,\ x=2A/(3H^2)-(\kappa-\sigma)/2\).
The two chain expressions, when available, are
\[
                 C_1=h_0+4A/3,\qquad C_{2A}=2Ah_0+2/3 .
\]
The four lines in (2) have successively decreasing slopes, with
successive intersections at \(A_0=\sqrt3/6,\ A_1=\pi/5,\
A_2=3(4-h_0)/4\) in increasing order. Throughout \([A_1,A_2]\)
the horizontal chain has \(0<x\le 2-\pi/3<1\).
At all three intersections the following four alternative scores
strictly exceed the lower envelope:
\[
           2Ah_0+2/3,\quad k\sqrt{A/3},\quad
             2+\sqrt2 c\sqrt{A/3},\quad 4A+c\sqrt{A/3}.
\]
For example the respective margins exceed
\[
 \begin{array}{c|rrrr}
 A_0&.039&.24&1.24&.11\\
 A_1&.31&.15&.68&.77\\
 A_2&2.65&.59&.26&3.86
 \end{array}
\]
Each difference is concave on the bounded intervals of the
envelope and nonnegative also at 0. Beyond \(A_2\) use monotonicity.
This proves (2) with exactly the stated ties.

For clarity, the following are reproducible rational bounds for
the small margins in the proof. All terminating decimals denote
exact rationals.

* In §3.2 the pairs \((q,H_*)\) at \(.8,.93\) lie in
  \((.745,.746)\times(6.77,6.78)\) and
  \((.872,.873)\times(7.11,7.12)\), respectively. The three
  quadratic discriminants there use only rational arithmetic.
* The §5 trial has masses in \((1.0003,1.0004)\) and
  \((2.1319,2.1320)\), perimeter in \((7.857,7.858)\). At the four
  corners, upper bounds on \(E_i-p\) are
  \[
   \begin{array}{cc|rrr}
        x&\eta&i=0&i=1&i=2\\
        1&0&.267&.694&.221\\
        1&.08&.278&.671&.079\\
        1.46&0&.448&.900&-.018\\
        1.46&.08&.473&.898&-.160
   \end{array}
  \]
* In §6, \(\sqrt2 K_4>2.59098,\ K_8>1.82035,\
  \sqrt\pi<1.77246\) by squaring. In particular the lower
  coefficient exceeds .91430, separated strictly from .912.

One recipe to confirm these comparisons and the other elementary
ones is interval substitution, taking
\(3.14159265358979<\pi<3.14159265358980\) (for example by
\(16\arctan(1/5)-4\arctan(1/239)\) with 12 alternating-series
terms and first-omitted error). Enclose each positive square root
of a rational endpoint by the adjacent multiples of \(10^{-12}\)
using integer squaring. For sine and cosine at the stated positive
arguments, all below \(2.4\), evaluate their Taylor polynomials at
zero through degree 24 by rational intervals and enlarge by
\(2.4^{25}/25!\) on each side. Division is only at separated
nonzero denominators in these tests. No search over shapes or
numerical identification of a minimizing root is used.

## References and scope

* [C] J. Corneli et al., [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262),
  especially [Corollary 6.5 and Remark 6.6](https://arxiv.org/pdf/math/0308262#page=38)
  and Remark 6.7, Propositions 5.1.1, 7.1.1.
* [F] J. Foisy et al., [The standard double soap bubble in R² uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf).
* [QM] M. Cicalese, G. P. Leonardi and F. Maggi,
  [Sharp stability inequalities for planar double bubbles](https://arxiv.org/pdf/1211.3698), §1.
* [CLM] M. Cicalese, G. P. Leonardi and F. Maggi,
  [Improved convergence theorems for bubble clusters. I. The planar case](https://arxiv.org/pdf/1409.6652),
  Definition 5.1 and Theorem 5.2.
* [T] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).
* [M] [The double-bubble problem on the infinite flat Möbius strip](https://github.com/blakestone-x/math/blob/2da281b572d1ff821f6cacc63ed1f1974ffeaf7b/Square-Partitions/flat-mobius-double-bubble-classification-3380/theorem.md), §§1–2.
* [K] [The double-bubble problem on every flat Klein bottle](https://github.com/blakestone-x/math/blob/8db01241b02540ecb101ed4e474271d47cb45830/Square-Partitions/flat-klein-bottle-all-double-bubbles-3390/theorem.md),
  in particular the gap method of §6.
* [Y] [Double bubbles on the flat half-cylinder with a free circular wall](https://github.com/blakestone-x/math/blob/a54340ad477f6be88eadbf0216057a974d14dedd/Square-Partitions/flat-half-cylinder-all-double-bubbles-3398/theorem.md).
* [B] [Double bubbles on the infinite flat Möbius strip: a sharp band threshold and the two outer regimes](https://github.com/blakestone-x/math/blob/5939a4f3303acb9f6304015e9968c2cbcd2015de/Square-Partitions/mobius-double-bubble-band-threshold-3376/theorem.md).
* [X] [Double bubbles on every finite flat cylinder with two free walls](https://github.com/blakestone-x/math/blob/dd5f44736e8613d7b1aedd5439044040fae27f57/Square-Partitions/flat-finite-cylinder-all-double-bubbles-3410/theorem.md).
* [W] A. Figalli, F. Maggi and A. Pratelli,
  [A mass transportation approach to quantitative isoperimetric inequalities](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf),
  §1.2, (1.4)–(1.6), and Appendix A.

The conclusion concerns the intrinsic flat compact Möbius strip with
one geodesic free wall and zero wall cost, not an embedded spanning
soap film in space. A literature screen on December 17, 2026 covered
Möbius and Klein-bottle double bubbles, free-wall strips and flat
quotients. [C, Remark 6.7] concerns the complete infinite Möbius
surface and closed Klein bottle, not this free-wall statement. No
priority, external peer review or formal verification is asserted.
