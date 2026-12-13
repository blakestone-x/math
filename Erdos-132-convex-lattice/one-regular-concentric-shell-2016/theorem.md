# A regular shell and arbitrary sites on a second concentric circle

**Theorem.** Let $A$ be the vertices of a regular $k$-gon on a circle of positive radius, allowing $k=2$ to mean two antipodes. Let $B$ be any $b$ distinct sites on a *different* positive-radius circle with the same center, with $1\le b\le k$. The center may also be included. For every resulting set of $n\ge5$ points there are two different positive distances each occurring on at most $n$ unordered pairs.

In particular this holds for any two complete concentric regular polygons, with arbitrary relative rotation and arbitrary ratio of unequal radii: choose the more numerous polygon for $A$. There is no restriction on which radius is larger. The theorem does not assert the result when the regular shell is the less numerous and the other shell is arbitrary.

**Context.** The [fixed-shell estimates and stability theorem](https://github.com/blakestone-x/math/blob/bd09f9893b810eb0fd9901b956a80cae78c63f6a/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/theorem.md) give a stronger count for sufficiently large sets on two concentric circles without regularity, and [its one-shell companion](https://github.com/blakestone-x/math/blob/bd09f9893b810eb0fd9901b956a80cae78c63f6a/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/one-shell.md) has exact one-circle formulas. Here the conclusion is the two rare lengths of [Erdős #132](https://www.erdosproblems.com/132) at **every** order in the stated family. The proof uses neither an asymptotic cutoff nor any classification of few-distance sets. No priority or external-verification claim is made.

## 1. Collapse to one offset

Scale the radius of $A$ to one, let $t>0$, $t\ne1$ be the radius of $B$, and let $\epsilon=0,1$ record the center. Work with **squared** distances. A value is rare if its multiplicity is at most $n=k+b+\epsilon$. The diameter is rare: as the oriented axis turns once, its unique maximizing and minimizing vertices each change at most $n$ times, ignoring their finitely many tie directions. Each ordered diameter pair uniquely maximizes and minimizes in its own axial direction (otherwise the diameter is exceeded), so there are at most $2n$ ordered diameter pairs. Equivalently this is the usual planar diameter bound.

Suppose every value except the largest is nonrare. The number $L$ of distinct positive values satisfies
$$
 (L-1)(n+1)+1\le\binom n2,\qquad L\le\lfloor n/2\rfloor\le k.
$$
On each individual shell a given positive value has degree at most two by circle intersection, so it contributes at most the population of that shell in unordered pairs.

Put the angles of $A$ at multiples of $2\pi/k$. Each point of $B$ has a unique angular offset $f\in[0,1/2]$ in units of that step, modulo integers and sign. Its squared distances to $A$ are the values
$$
  1+t^2-2t\cos\big(2\pi(j+f)/k\big),\quad 0\le j<k.
$$
Two different offsets have disjoint value sets since cosines agree precisely at angles equal up to sign. An ordinary offset $0<f<1/2$ gives $k$ distinct values. The offsets $0,1/2$ give respectively $\lfloor k/2\rfloor+1$ and $\lceil k/2\rceil$ distinct values: reduce the angle up to sign into $[0,\pi]$. Their sum is $k+1$. Thus even when $b=k$ there is exactly one occupied offset.

## 2. An ordinary offset cannot occur

Here $L=k$, and each of the $k$ values occurs on exactly $b$ mixed ($A$–$B$) pairs. Necessarily $n\ge2k$. If $n=2k$ the pair budget above is tight, so the largest value occurs just once. But $b\ge k-1\ge2$ in this case since $n\ge5$. Thus $n=2k+1$, $b=k$, and the center is present.

A value that is neither an $A$-chord nor a center distance has multiplicity at most $b+b\le n$, using the individual $B$ bound above. Consequently
$$
 k-1\le\lfloor k/2\rfloor+2.
$$
This gives $k\le6$, and $k=6$ drops out since the center distance $1$ is already an $A$-chord, leaving at most four eligible values instead of five.

The two center values $1,t^2$ must both occur in the mixed list. The corresponding cosines are $c=t/2$ and $c'=1/(2t)$, distinct and positive. If the two angles are separated by the minor angle $\Delta$, then
$$
  1=4cc'\le4\cos^2(\Delta/2).
$$
Equality would put the two angles symmetrically about zero, giving equal cosines. Thus $\Delta<2\pi/3$, forcing $k=4,5$ and $\Delta=2\pi/k$. The cosine subtraction identity gives
$$
 t^2+t^{-2}=4\sin^2\Delta+2\cos\Delta\ge4
$$
since $0\le\cos\Delta\le1/2$. If $t^2\le2-\sqrt3$, all mixed values are at most $(1+t)^2<3$, missing the largest $A$-chord. Otherwise $t\ge\sqrt{2+\sqrt3}=2\cos(\pi/12)$. The angle giving the mixed value $1$ is within $\pi/12$ of zero. Every other angle has minor distance at least $2\pi/5-\pi/12>\pi/4$ from zero, so its value exceeds
$$
 1+t^2-\sqrt2\,t\ge2.
$$
This misses the first squared $A$-chord, which lies in $(1,2]$. Both conclusions contradict $L=k$.

## 3. The special grids: a bounded shift

Now $f=0$ or $1/2$; the occupied $B$ angles form a subset of **one** shifted regular grid, as the negative offset is the same coset. Set $q=\lfloor k/2\rfloor$. Write the increasing lists
$$
  y_j=2-2\cos(2\pi j/k)\quad (1\le j\le q),\qquad
  x_m=1+t^2-2t\cos(2\pi(m+f)/k)
              \quad(0\le m\le\lfloor k/2-f\rfloor).
$$
These lists are actual $A$-chords and mixed values, respectively. Every $y_j$ with $j<q$ is below the diameter and must coincide with a mixed value unless it is a center value: without either, both shells together supply at most $k+b$ pairs. Skip these center exceptions if present, say $e\le2$ indices (zero when $\epsilon=0$).

The $q-1-e$ required matches $y_j=x_{m_j}$ have strictly increasing indices $m_j$. There are at least $j-1-e$ earlier matches and at least $q-1-j-e$ later ones, with $0\le m_j\le q$. Consequently
$$
                 -1-e\le m_j-j\le1+e .
$$
This includes the possible missing largest chord and either endpoint convention for the mixed list.

For a fixed integer shift $h=m_j-j$ the equality says that at $\alpha=2\pi j/k\in(0,\pi)$,
$$
    t^2-1+2\cos\alpha-2t\cos(\alpha+2\pi(h+f)/k)=0 .
$$
If $t<1$, the left side is positive at zero and negative at $\pi$ because the mixed range is contained in $[(1-t)^2,(1+t)^2]$. A constant plus a first harmonic with opposite endpoint signs has exactly one root in $(0,\pi)$: tangency cannot change sign and a crossing level has at most two simple roots per period. Hence $q-1-e\le3+2e$, or $q\le10$. If $t>1$, then $x_j=(1-t)^2+t(2-2\cos(2\pi(j+f)/k))>y_j$ for $j<q$. The shift must be negative; each such equation has at most two roots since its constant term is nonzero. Thus $q-1-e\le2(1+e)$, or $q\le9$. This leaves only $2\le k\le21$.

## 4. Exact finite certificate

The accompanying `verify.py` works over $K=\mathbb Q(\zeta_{2k})$ with the radius variable $T$. Put $C_j=\zeta_{2k}^j+\zeta_{2k}^{-j}$, so in the intended embedding $C_j=2\cos(\pi j/k)$. With $F=2f$, the polynomial labels are
$$
  A_j=2-C_{2j},\quad B_j=T^2 A_j,\quad
  X_m=1+T^2-T C_{2m+F},\quad 1,\ T^2.
$$
Pairwise differences are of degree at most two. Strip all factors $T,T-1,T+1$ from each nonzero difference and normalize to monic, since $t>0,\ t\ne1$. The verifier does not need floating-point tests, or even separations of real roots: it covers **every** allowed radius via a calculation valid over the algebraic closure of $K$, which includes all algebraic coincidences in the intended real embedding.

* **Orders $7$–$21$.** For each $j<q$ take the possible equality equations $A_j=X_m$, $A_j=1$, $A_j=T^2$, freely allowing both center labels even when the center is absent. A zero polynomial makes this row automatic. Intersect successive unions of root sets by taking every pairwise gcd with the current pool and discarding constants. All thirty resulting pools are empty. This excludes a necessary condition, not an enumeration of second-shell subsets.
* **Orders $2$–$6$.** Enumerate the possible equality partitions of the full label list, beginning with the generic partition (identical polynomials only). For each remaining nonconstant difference $p$, keep it if linear. If quadratic and a second difference has linear gcd with it, split $p$ into this linear factor and its monic quotient. Otherwise keep $p$ whole: at any of its roots each other difference vanishes if and only if it is zero or divisible by $p$, by the gcd test. This includes a double root with no additional linear gcd. Group the original labels by equal polynomial remainders modulo each retained factor. This covers every possible partition at a positive allowed radius, even if the radius is transcendental (then generic), and need not exclude some superfluous complex cases.
* At these small orders, for each nonempty subset of the shifted $k$-grid and each choice about the center, keep only $n\ge5$. Assign every unordered pair its polynomial label using minor angular steps; center labels have weights $k,b$ when present. Merge the counts within each candidate partition, check the pair total and count the classes with positive multiplicity at most $n$. Every test has at least two such classes. Absent labels never count as realized distances.

This exhausts the two special offsets and completes the proof. To reproduce with Python 3.10+ and SymPy 1.14.0, run `python3 -B verify.py` without disabling assertions and compare stdout with `replay.txt`. In each final row the four numbers after “small” are $k,F$, number of distinct tested partitions, and number of partition/subset/center tests with $n\ge5$.
