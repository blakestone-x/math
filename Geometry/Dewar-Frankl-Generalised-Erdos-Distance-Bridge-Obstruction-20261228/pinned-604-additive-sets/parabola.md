# Rational translates of a square and a common constraint on parabolic matches

**28 December 2026 · Exploratory proof candidate for independent review**

[Plane guide](README.md) · [Translated squares](translated-squares.md) · [Shift heights](shift-heights.md) · [Checks](check_parabola.py) · [Output](parabola-results.txt)

## 1. Proposed extension

Let $0<\epsilon,\delta<1$ be fixed, $[M]=\{0,\ldots,M-1\}$ and $m\le M^{2-\epsilon}$. After a common similarity, suppose
$$
 P\subset\bigcup_{i=1}^m(a_i+[M]^2),\qquad
 a_i\in\mathbb Q(i),\qquad |P|=n\ge\max(2,\delta mM^2).
$$
There is no height bound. Write $D_x(P)$ for the number of positive distances from $x$ into $P$. Subject to [Translated squares](translated-squares.md) (TS), [Shift heights](shift-heights.md) (SH) and their dependencies, we propose
$$
                  \sum_{x\in P} D_x(P)\gg_{\epsilon,\delta}
                           n^2/\sqrt{\log(2n)}.                            \tag{1}
$$

TS §7 gives this range for shifts of polynomial height. To handle large heights we need an improvement on the $O_\sigma(M^{1+\sigma})$ exceptional matches **per pair of pieces** in TS §3. We exploit rationality twice. At affine rank three a large rational parameter forces a polynomial identity. At rank two a parabola can contribute many matches, but after choosing an orientation all first targets from a given piece satisfy one rational square test, independent of the second piece. This allows us to count the exceptional first targets across all the parabolas at once.

## 2. A deletion lemma at one pin

Use the Gaussian height of TS §2. Write *small* for height at most $M^{O(1)}$ with absolute exponents independent of a large threshold $B$, also for lists of boundedly many rational entries. The arguments use fixed-size rational operations and minors of bounded order. A rational root of a nonzero polynomial of bounded degree with small coefficients is small, by clearing denominators and the rational root theorem. We take $B$ larger than the finitely many exponents required below, allowing for restoring a grid offset. Work at sufficiently large $M$.

Assign each site to one piece. At a fixed rational pin $p$ take any collection of positive arms with displacement height above $M^B$. A match is two distinct targets at equal distance from the pin. For any fixed $\sigma>0$ we can delete
$$
               O_\sigma(m^2 M^\sigma + m M^{1+\sigma})                    \tag{2}
$$
arms so that all remaining matches for each ordered pair of pieces lie on at most two orthogonal maps of small rational height sending one displacement to the other. A match need only lose one of its two arms. The bounds also apply if the displacement threshold is increased.

To prove this, fix the two pieces, possibly equal. Put $a=a_i-p,\ a'=a_j-p$. The matches give integral pairs $v,w\in[M]^2$ with
$$
             |a+v|^2=|a'+w|^2 .                                           \tag{3}
$$
Their affine span is taken in the four variables $(v,w)$ and has a small base point and directions by taking differences.

### Ranks four and three

The equations
$$
  2a\cdot v-2a'\cdot w+c=|w|^2-|v|^2,\qquad c=|a|^2-|a'|^2
$$
are linear in five unknowns before imposing the condition on $c$. Affine rank four gives a small unique solution by minors, impossible. At rank three the linear system has a one-parameter solution
$$
        (a,a',c)=(a_0,a'_0,c_0)+t(A,A',C)
$$
with small data and $t$ rational. The equation for $c$ must be identically true as a polynomial in $t$, or all displacements would be small. Thus $|A|=|A'|>0$, since the direction cannot have just its last entry nonzero. For every match, (3) now holds identically in $t$. In particular
$$
           |a_0+v|=|a'_0+w|,\qquad A\cdot(a_0+v)=A'\cdot(a'_0+w).
$$
Hence one of the two orthogonal maps sending $A$ to $A'$ sends $a_0+v$ to $a'_0+w$, and therefore sends the true displacements to one another. Both maps are small and rational, using the bases $A,iA$ and $A',iA'$.

### Lines and planes

At most two solutions cost at most two deletions. A line with at least three solutions satisfies (3) identically. Its nonzero direction $(d,d')$ has $|d|=|d'|$, and comparing linear terms gives one of the two maps sending $d$ to $d'$ that works on the whole line. The direction can be taken small and rational by subtracting two solutions. This settles affine rank at most one.

On a plane with three affinely independent solutions, restrict (3) to the plane. The quadratic part is the restriction of
$$
                       Q(v,w)=|v|^2-|w|^2
$$
to the direction space. If this vanishes identically, the equation holds on the whole plane by the three solutions. Projection of the direction space to the first block is injective by $Q=0$, so the plane gives the graph of an affine map between displacements. The quadratic and linear terms of squared norm preservation make it a linear isometry, small and rational from the direction space.

If the quadratic part has rank two, choose as plane coordinates two original entries giving an invertible projection. A nonsingular projective conic then costs $O_\sigma(M^\sigma)$ matches by [Shift incidences §2](shift-incidences.md), including its uniformity in coefficient heights. A singular conic lies on at most two lines over the complex numbers. Discard components with fewer than three solutions at bounded cost and apply the line argument to the others.

## 3. The rank-one quadratic part

Suppose the quadratic part on the plane has rank one. Choose a nonzero vector $(d,d')$ in its radical, with small rational entries by linear algebra on the direction space. Then $|d|=|d'|>0$. Use the two orthogonal bases $d,id$ and $d',id'$ for the displacements. Write their coordinates as $(X,Y)$ and $(X',Y')$. Both bases have the same scale. The radical direction is $(1,0,1,0)$ and by orthogonality the other direction can be taken as
$$
             (0,e_1,0,e_2),\qquad e_1^2\ne e_2^2.
$$
The entries are small rationals. Orient the piece pair, reversing if needed, so that $e_2\ne0$. Use the **same choice** for the reverse collection of matches. For a single piece take the full set of ordered matches, which is already invariant under swapping the two blocks. We shall discard the first targets in this orientation when necessary.

At each match the two numbers
$$
                       X'-X,\qquad e_1Y-e_2Y'
$$
are small rationals. Indeed, based at this match, the plane equation in direction parameters $s,t$ is
$$
     2(X-X')s+2(e_1Y-e_2Y')t+(e_1^2-e_2^2)t^2=0 .
$$
Two other matches independent from the base point have small $s,t$, found from the differences of grid indices. They determine the two linear coefficients by a nonsingular system.

Write $h=X'-X$, constant on the plane. If $h=0$ then $Y'=\pm Y$ at every match, giving two fixed isometries. Otherwise put
$$
              \theta=e_1/e_2,\qquad b=Y'-\theta Y .
$$
Here $b=-(e_1Y-e_2Y')/e_2$ is small **at each match**. It can vary from one match to the next. The slope in this definition comes from the linear coefficient of the restricted equation. It need not be the slope relating the two vertical coordinates along the plane.

At this match (3) says
$$
   X=A Y^2+B_1Y+C,\qquad
   A=\frac{1-\theta^2}{2h},\quad B_1=-\frac{\theta b}{h},\quad
   C=-\frac{b^2+h^2}{2h}.                                                   \tag{4}
$$
All three coefficients are small rational numbers, with $A\ne0$. Write $(L,T)$ for the coordinates of the fixed offset $a$ in the first basis, and $(v_1,v_2)$ for those of the integer vector $v$. It follows that
$$
   L=A T^2+F T+G,\qquad F=2A v_2+B_1,\qquad
       G=A v_2^2+B_1v_2+C-v_1.                                             \tag{5}
$$
In particular $T$ cannot have small height at any of the bounds needed in what follows, since (5) would then make $a$ and the first displacement small.

### Comparing different planes

Keep the pin and the **first** piece fixed and consider all matches in (4) over all choices of second piece. If this collection is nonempty, fix one of its first bases. Every other such basis has parallel first direction. Indeed a change between two of the bases sends
$$
           (L,T)\longmapsto(\alpha L+\beta T,-\beta L+\alpha T)
$$
for small rationals $\alpha,\beta$. Inserting (5) into the other equation of the form (5) gives a polynomial in $T$ whose fourth-degree coefficient, up to sign, is $A_{\rm other}\beta^2 A^2$. If $\beta\ne0$, this forces $T$ small, impossible.

Rescale both bases for each plane by the same small nonzero rational factor so that all first bases now coincide. Equations (4)–(5) apply in these coordinates by the same argument. The coefficients $A,F,G$ in (5) must be common to the entire collection, by subtracting any two equations and again using rationality and the height of $T$.

### A single rational square test

With these common constants set
$$
                    x=v_1+G-F^2/(4A),\qquad y=v_2-F/(2A).
$$
Equations (4)–(5) give
$$
                   x=C-Ay^2,\qquad \theta b=(1-\theta^2)y .
$$
Using $h=(1-\theta^2)/(2A)$ now yields
$$
              \theta^4-(1+4Ax)\theta^2-4A^2 y^2=0 .
$$
For $\theta=0$ the second relation gives $y=0$ directly. Thus every such first target satisfies
$$
             (1+4Ax)^2+16 A^2 y^2\text{ is a rational square}.               \tag{6}
$$

In the original integer coordinates $v=(r,s)$ the expression in (6) is
$$
                        c_*((r-r_0)^2+(s-s_0)^2)
$$
for small rational $c_*>0,r_0,s_0$, since the change of basis is a similarity. Choose a common positive integer $D\le M^{O(1)}$ clearing the coefficients of this polynomial. Where (6) holds, $D$ times the rational square root is an integer, since its square is integral. For fixed $r\ne r_0$ this gives a binary conic in $s$ and the new integer variable, with nonzero right side, nondegenerate quadratic part and polynomially bounded coefficients and variables. The divisor argument of Shift incidences §2 gives $O_\sigma(M^\sigma)$ solutions. Explicitly one can multiply by a further common square to clear the shift of $s$, obtaining a difference of squares with an integral coefficient on the second square. Use integer factorization for a square coefficient and the quadratic ideal and unit bound there otherwise. The possible slice $r=r_0$ costs $O(M)$.

Consequently all oriented first targets from this piece in (4) cost just $O_\sigma(M^{1+\sigma})$ deletions together. Reversing a match for the choice $e_2\ne0$ required no second deletion. The reverse comparison is destroyed by the same missing arm. Remaining maps for a reversed ordered pair are obtained by inversion. Together with §2 this proves (2).

For example take offsets $(L,T),(L+1,0)$ with $2L+1=T^2$ and $T$ a large rational. The solutions with $v=(s,0),w=(s,t)$ and $2s=-t^2$ give a parabola after allowing centered integer boxes. This illustrates the issue with applying the nonsingular binary quadratic-part bound to all planes. Translations of the index boxes can be absorbed into the offsets.

## 4. Incorporating the height reduction

We explain the use of the previous candidates since their original ranges for $m$ differ. Assume failure of (1) along a sequence, so the pin sum is subquadratic. Work with assigned sites throughout. Take
$$
                       Z=M^{2-\epsilon/2}.
$$
For any threshold at least $M^B$, apply (2) to the arms above threshold. For each of the remaining maps discard the matches of denominator $q>Z$. As in TS §3, for a fixed pin and two target pieces they cost $O(1+M^2/Z)$ inputs per map. Indeed the first grid indices lie in one coset of a Gaussian ideal of norm $q$, possibly conjugated, and have mutual spacing at least $\sqrt q$. One may delete the first arms of these matches.

Group the survivors at each pin and length by determinant sign from a reference target as in TS §3. Ratios of two surviving maps in a part are direct rotations of denominator at most $Z^2$. A given pin and ordered pair of pieces admit at most one such rotation in these comparisons. Subtracting two distinct rotation relations solves for the first offset with small height, by the calculation in TS §3. Take $B$ also above this fixed bound. Thus we may again delete first arms when the direct denominator exceeds $Z$, at cost $O(1+M^2/Z)$ per ordered piece pair. Including (2), the deletion cost per pin is
$$
     O_\sigma\big(m M^{1+\sigma}+m^2(M^\sigma+1+M^2/Z)\big)
                      =O_{\epsilon,\delta}(nM^{-\epsilon/2})               \tag{7}
$$
for $\sigma=\epsilon/2$.

This gives the individual height conclusion required by TS §2 even in the present range. Here are the parameters for using SH §§3–5. If a fixed fraction $\eta>0$ of all ordered arms have height above
$$
                         M^{C_\eta \log^2(2M)},                             \tag{8}
$$
apply (7) to that symmetric family, deleting reverse arms too. At least $\eta n^2/2$ remain at large $M$. There are at most twice the pin sum in groups, and within each group the multipliers have height $M^{O(1)}$ independent of $C_\eta$. These are the inputs of SH §3. Its graph deletions and generation from a largest remaining piece use only the surviving density, the group count and $m$ pieces. In particular the initial expressed set has size at least a fixed multiple of $n/m$, and $O_\eta(\log(2m))$ rounds and variables suffice.

Use SH §4 with $K=\mathbb Q(i)$ and height parameter $H=M^{O(1)}$ sufficiently large for all these multiplier and step bounds, including $H\ge2m^2 M^2/n$. The determinant bound there on a constant displacement in the quotient is $n^2 H^{O_\eta(\log^2(2m))}$, smaller than (8) for sufficiently large $C_\eta$. Thus retained lines meet each piece at most once. The line count of SH §5 applies since $m\le\sqrt n$ at large $M$ by $m\le M^{2-\epsilon}$ and the density. It gives a quadratic lower bound on the pin sum, a contradiction. In this invocation of SH it is (7) that supplies the initial matching and deletion step. No use of its original bound $m\le n^{1/3-\epsilon'}$ is required.

Take $\eta=1/4$. By averaging, one pin sees at least $3n/4$ sites satisfying the complementary height bound, including itself. Translate it to zero and keep whole pieces containing these sites. Adding or subtracting grid offsets of size $O(M)$ gives
$$
                             \log(2h(a_i))\ll (\log M)^3
$$
on these pieces. Trim pieces of low assigned density as in TS §2, retaining a fixed fraction of all sites. All shifts remain rational.

## 5. Changes to the sieve and grouping

Apply TS §§2–7 on this retained set. Repeat the high displacement reduction with threshold $M^B$ using (7). This costs a negligible amount of the reserve in TS §4, since its factors $\eta^2\Omega$ there are bounded below by an inverse power of $\log M$ by the exceptional-scale estimate. Use the same symbol law with multiplicities, the same test primes through $Z$, and $X=M^\kappa$ in place of $M^\theta$ in TS, with sufficiently small fixed $\kappa>0$. The low-arm part of TS §5, including the cutoff (5) there, uses only polynomial heights on those displacements. The cost per pin from deleting low comparisons of denominator exceeding $Z$ is
$$
                      m^2 M^{o(1)}(1+M^2/Z)
                                 \ll_\delta n M^{-\epsilon/2+o(1)} .
$$

The additional issue with high arms in this range is to bound the number of positive allocations for $X<p\le Z$ in TS §5. The initial deletion of opposite signs at $p>X$ works unchanged. For an integral side of a displacement at a split prime $p$, order at least $j$ is an affine condition on the free integer difference modulo the Gaussian ideal $(\pi^j)$ for one of the primes of norm $p$. Indeed the chosen projection $\mathbb Z[i]\to\mathbb Z/p^j$ is onto with that kernel. The fixed offset on this side supplies the required residue.

* For $j=1$ split each input square into classes modulo $(\pi)$. A fraction $1/p$ of the class pairs meet the condition. For each such pair the remaining input regions lie in translated boxes of side comparable to $M/\sqrt p\ge M^{\epsilon/4}$ in the free Gaussian coordinates. Multiplication by $\pi$ is invertible at all free test primes through $X$. Apply the same upper sieve as in TS §7 on those boxes, with $\kappa$ sufficiently small for these smaller sides. This gives relative cost $O(1/p)$ per pair of pieces, since the $p^2$ possible class pairs have box bound proportional to $M^4/p^2$ each before the sieve factor. The other weights and constants depend only on the original labels. Sum over this interval and both sides, using $\sum_{X<p\le Z} 1/p=O_\kappa(1)$, and use Markov as in TS §5.
* For $j=2$ one coset of $(\pi^2)$ has spacing $p$, giving $O(1+M^2/p^2)$ choices of second free vector for a fixed first one. Drop all free tests in this bound. The relative cost summed over the interval is $O((1/X+Z/M^2)/\Omega)=o(1)$.

These estimates give the bounded number of groups required in TS §5 while allowing the larger $Z$. For the comparison integral use the Gaussian lifts of TS §7 at every denominator $q\le Z$, also in the high groups. The enclosing boxes have side comparable to $M/\sqrt q\ge M^{\epsilon/4}$. The bounds from TS §6 on first powers, repeated labels and the symmetric integral only use the order implications and the input law, which are unchanged. Thus the remainder of TS and [All powers](../pin-couplings/all-powers.md) would yield (1).

## 6. Scope and checks

A variant of (1) allows both shift coordinates in a fixed real field containing no element of degree two, three or four over $\mathbb Q$. For example one may use the rational function field generated by a finite tuple of algebraically independent reals. To see this, assign infinite height outside $\mathbb Q(i)$ as in SH. In the initial use of the deletion lemma, take pins with coordinates in the same real field. The parameter at rank three and the coordinate $T$ in §3 lie in the field. Whenever they solve one of the nonzero polynomials used there, of degree at most four over $\mathbb Q$, they are rational and hence small. The plane conic with rank-two quadratic part has rational coefficients after parametrization, since its quadratic part is rational and three affinely independent solutions determine all lower terms. The rest of the deletion argument still gives small rational maps. The quotient in SH accepts arbitrary actual seed positions. Thus §4 again yields a translated subfamily of rational shifts carrying a fixed fraction of the sites, to which §5 applies.

For unrestricted real shifts already at rank three an irrational parameter could satisfy a nonzero quadratic equation with small integer coefficients. The [companion argument](real-shifts.md) treats the remaining real shifts by separating fields determined by the squared lengths. The unrestricted planar problem remains open.

Run [the exact diagnostic](check_parabola.py) and compare with [the saved output](parabola-results.txt). It exercises the affine ranks, both orientations, recovery of the linear coefficients at a match, the common rational square condition, and the Gaussian congruence counts. The examples only test parts of the argument. They do not certify the deletion lemma, height reduction or upstream estimates.
