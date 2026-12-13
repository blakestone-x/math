# Nonauthor internal audit: minimum tests in supported layers, 2106

**Verdict: PASS** on theorem.md SHA-256
b4051747df2d223f3c4e17ca2765e029e90af0d5787a115c880f4989798055a1.
I reviewed the extension and both resulting theorems, not as an
independent referee of the antecedent 2095. The arguments needed
for the layer estimates are in the present proof.

* A common inactive unit witness for siblings lies on the
  same-side bisector since the opposite height sum is greater
  than $\sqrt3>D$. The same-side gap increases with the
  sibling separation and is at most $w_*$ for separation
  at most one. The upper bounds follow independently from
  $w_*<\sqrt{21}/4-\sqrt3/2<.28$ and the rationalized formula.
* For active sites without a common mate, Ptolemy works even
  without first choosing a particular orientation of the two
  diameters. If the chosen mates are themselves at distance
  $D$, the two axial projection bounds give separation
  $D-1/D=p/D>w_*$. For the path through a common mate the
  absence of a diameter triangle and four-cycle are precisely
  the forest inputs: both short sides and the other diagonal
  are at most one. The disjoint extreme edges cross, so the two
  short-side angles have the stipulated signs. The product
  identity and the decreasing function in §1 give strict
  $PT>w_*$. No assertion is made for close sibling leaves
  in this argument. The cosine test is valid at $\rho=w_*$
  because $w_*<\sqrt p$ and $D>1$ make the half-angle bound
  strictly stronger than $\sqrt3/2$.
* For three minimum neighbors at directions $0,\beta,\theta$
  the extreme deviations between the two stated angle intervals
  are $\pi/2-\beta/2$ and $\pi/2-(\theta-\beta)/2$.
  Both are at most $\pi/3$; the middle neighbor's opposite
  support ray lies in its closed nearest-direction cell even
  when there is a tie. The second radius in the cosine rule is
  at least $r-\rho>0$. Every inactive site lies within one of
  **every** site, so the proof admits a unit partner outside
  the active set. A member of $I$ is within $d$ of every
  site, also when its chosen $d$ partner is in $I$.
  At $D<1.084$, $w_*<.102<d/5$ under the stated lower
  bound on $d$. Thus $1+.8^2+.8>2$ is sufficient.
* For four distinct components the induced pairwise crossing
  order ensures each $1$-to-$3$ cross-pair misses one of
  diameters 2 and 4. If unit, the diagonal sum would exceed
  $D+1$ while each diagonal joins different components and
  has length at most one. Thus all four cross lengths are at
  most $d$, as required for the second Ptolemy argument.
  The direction-sum bound uses different components as well,
  so both scale estimates are automatic there. A path with
  two sibling leaves has precisely three vertices.
* In the arbitrary-graph case the strict guards
  $\rho<1-d$ and $\rho<D-1$ independently remove the two
  interlayer edge types. The layer test with $r=D$ bounds
  $e_A$ even with no forest assumption. On noncollinear $I$
  the straight minimum edges form a plane graph. Each of the
  $i-i_0$ supported sites is strictly exposed by its partner's
  enclosing $d$-disk, irrespective of which layer that
  partner belongs to. Augmentation to a triangulation gives
  at most $3i-3-(i-i_0)$ edges, including when there are
  additional boundary sites. The guard
  $e_A+i+i_0\le a+3$ pays exactly the resulting excess.
  The small or collinear alternative needs only $e_A\le a$.

This verifies sufficient tests, not universal minimum rarity
or a general result for all forests. It is an internal analytic
review, not external peer review or formal certification.
