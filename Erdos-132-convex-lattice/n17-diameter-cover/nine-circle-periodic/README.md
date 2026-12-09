# Nine cocircular points: the three-triangle and two-pentagon cases

**Proposition.** Let B be nine points on a circle, let A be their normalized angles in \(\mathbb R/\mathbb Z\), and suppose the nine points lie in a planar set determining at most eight distinct distances. If the stabilizer H of \(A-A\) has order three or five, then the center is the only possible point off the original circle. In particular neither case occurs in a seventeen-point Erdős–Pach #132 counterexample.

The last implication uses the previous ten-cocircular exclusion, so eight additional points for a seventeen-point counterexample would all be off the original circle. The present proposition is a one-point exclusion and does not use that earlier result. The [previously proved regular-polygon case](../nine-circle-regular/README.md) excludes a single stabilizer coset. Consequently the only surviving Kneser case for nine points on a circle in a putative counterexample is the aperiodic case.

## 1. Why these are the last nontrivial stabilizers to check

Normalize the radius to one. Angle differences representing a nonzero chord come in sign pairs, with a singleton allowed for the antipodal difference. Thus \(|A-A|\le17\). The stabilizer is finite, and if \(h=|H|\) and \(\ell=|A+H|/h\), [Kneser's addition theorem](https://arxiv.org/abs/1303.3539) gives \((2\ell-1)h\le17\) and \(\ell h\ge9\). Therefore the possibilities are \((1,9),(3,3),(5,2)\), and \((h,1)\) for \(9\le h\le17\). The last class is the regular-polygon case. Here we treat the middle two.

## 2. Three full equilateral triangles

Suppose \(h=3,\ell=3\). The points fill three cosets of the order-three group. In the quotient circle, the three occupied points have a difference set of size at most five, since \(A-A\) is the union of their difference cosets. The three unordered pairs cannot have three distinct nonzero angle-difference classes up to sign: at most one of these could be the order-two singleton and the other two would contribute two residues each, giving at least six residues with zero. Hence two of the three unoriented differences agree. By relabeling the three points this puts them in arithmetic progression (two distinct edges share a vertex; orient them into and out of that vertex).

After rotation and choice of the sign of the progression, the nine actual angles in radians are
\[
      r\theta+j\gamma,\qquad r\in\{-1,0,1\},\quad j=0,1,2,\quad \gamma=2\pi/3,\quad 0<\theta<\gamma/2=\pi/3.
\]
The strict upper endpoint follows because the two outside cosets would otherwise coincide. The phases \(\theta=\gamma/4,\gamma/3,\gamma/5,2\gamma/5\) are also excluded: their quotient difference sets \(\{0,\pm\theta,\pm2\theta\}\), with repetitions removed, are respectively full subgroups of orders \(4,3,5,5\). The actual stabilizer then has order larger than three.

The angle difference set at every remaining phase consists of the five distinct cosets represented by \(0,\pm\theta,\pm2\theta\) modulo \(\gamma\). It contains no antipodal difference, since that would require \(\theta=\gamma/2\) or \(2\theta=\gamma/2\). Therefore its fourteen nonzero differences form seven sign pairs and the anchors realize seven old chord lengths. In particular only one new distance can occur.

Any noncentral off-circle P lies on the perpendicular bisector of a pair of B: nine incidences use at most eight distances. Every such axis is a rotation through an integer multiple of \(\gamma\) of one of the lines at angle \(a\theta/2\) for \(a=0,1,2\), possibly after reflection in angle zero. Indeed the axis index comes from the sum of the two triangle indices and the sum of the two vertex indices, and rotation adds 2 modulo 3 to the latter sum on an unoriented line.

On the representative axis \(a\theta/2\), the relative triangle offsets are \((r-a/2)\theta\). Two unit-circle vertices have the same projection precisely when their relative angles are equal up to sign modulo \(2\pi\). Two triangles have the same projection list if their offsets are negatives modulo \(\gamma\); a triangle has a repeated projection within itself exactly when twice its offset is zero modulo \(\gamma\). For different triangles, equality of positive-sign offsets would require \(\theta\) or \(2\theta\) to be zero modulo \(\gamma\), and equality of opposite-sign offsets comes from \((r+s-a)\theta\equiv0\pmod\gamma\). Outside the excluded phases it occurs only for \(r+s=a\). Within a triangle the possible coefficient has absolute value at most four, so the excluded phases similarly rule out every nonzero coefficient. Consequently the three axis types give exactly 5, 6, and 8 distinct projection levels: two levels on an own-axis triangle, three on any other triangle, and full coincidence of the mirrored pair wherever it exists. For a nonzero signed radius \(t\), these are also the numbers of distinct distance levels from P to B. At least \(4,5,7\) levels, respectively, must be old.

Use \(e=\exp(2\pi i/3)\), \(Y=\exp(i\theta/2)\), and denote traces by
\[
       C_{j,b}=e^jY^b+e^{-j}Y^{-b}.
\]
The projection levels are the distinct values \(C_{j,2r-a}\); the seven old squared lengths are \(2-C_{1,0}\), \(2-C_{j,2}\), and \(2-C_{j,4}\) for \(j=0,1,2\) in the last two lists.

## 3. Two pentagons with one hole

Suppose \(h=5,\ell=2\). The two occupied cosets have five and four points. Complete them to two full regular pentagons. After rotation and reflection their angles are \(j\gamma\) and \(\theta+j\gamma\), with \(\gamma=2\pi/5\), \(0<\theta<\gamma/2=\pi/5\). The upper endpoint would put \(A-A\) in a full group of order ten (all within- and between-coset differences already occur), inconsistent with the stabilizer being order five. All seven chord lengths of the two pentagons occur already among the nine actual points: the full pentagon gives the two intra-pentagon lengths, and one point of the other coset sees all five mixed values. They are distinct since the three difference cosets \(H,H+\theta,H-\theta\) are distinct in angle units, and none contains the antipodal difference.

Any noncentral P is again on a perpendicular bisector of two anchors. As lines, these are of two types in the full two-pentagon configuration: an axis of a single pentagon or an axis between pentagons. Rotation by a fifth-turn and reflection in a between-axis reduce to the representatives of angles 0 and \(\theta/2\), respectively. This symmetry need not fix the missing vertex: the argument uses a necessary constraint that is independent of which vertex is missing. The full between-axis projection list has five levels, each doubled; all five remain after the hole, and at least four are old. The full own-axis list has eight levels: three from the own pentagon and five further distinct levels from the other. Removing one vertex loses at most one level. At least six levels of the full list must therefore be old.

Using \(e=\exp(2\pi i/5)\), \(Y=\exp(i\theta/2)\) and the same definition of \(C_{j,b}\), the between-axis list is \(C_{j,1}\) for \(0\le j\le4\); the own-axis list is \(C_{j,0}\) for \(j=0,1,2\) and \(C_{j,2}\) for \(0\le j\le4\). The old squared lengths are \(2-C_{1,0},2-C_{2,0}\), and \(2-C_{j,2}\) for \(0\le j\le4\).

## 4. Exact Laurent consistency checks

For a nonzero signed radius t, the squared distance at a projection s is \(1+t^2-ts\). Take any of the indicated minimum-size subsets of old projection levels, and inject them into the list of seven old values. The assigned values are distinct because t is nonzero and the selected projections are distinct. Two assignments \(s_i\mapsto u,s_j\mapsto v\) give
\[
       \alpha=v-u,\qquad \beta=s_i-s_j,\qquad t=\alpha/\beta.
\]
The real geometry guarantees \(\beta\ne0\) for the admissible phases. At the first and all remaining assigned projections \(s_k\mapsto w\) other than the second, the following Laurent polynomial must vanish:
\[
       E_{k,w}=\beta^2(1-w)+\alpha^2-\alpha\beta s_k .
\]
The second equality then follows by subtraction. Every displayed projection or squared length is first multiplied by \(Y^4\) for triangles or \(Y^2\) for pentagons, so multiplication by \(Y^{12}\) or \(Y^6\) clears all Laurent denominators in E. Powers of Y that subsequently divide a constraint may be stripped since \(Y\ne0\).

Take the polynomial gcd of the assignment conditions, over the exact field \(\mathbb Q(e)\) (the power basis for the third or fifth cyclotomic polynomial, integer coefficients with fraction-free operations). A constant gcd is impossible. For the triangle case strip every common factor of \(Y^d-1\) with \(1\le d\le12\), since \(0<\arg Y<\pi/6\), and also those with \(d=18,24,30\). These last three powers can vanish in the open arc only at the previously excluded phases: respectively \(\theta=\gamma/3,\gamma/4\), and \(\gamma/5\) or \(2\gamma/5\). For the pentagon case remove factors of \(Y^d-1\) with \(1\le d\le20\), which cannot vanish for \(0<\arg Y<\pi/10\). These removals are exact and allowed for all field conjugates; no approximate root classification is used.

For each remaining gcd, the check requires that it divide the cleared \(\alpha^2-\beta^2\), or that the latter polynomial be identically zero. This forces \(t=\pm1\), a point on the original circle. An identically zero gcd would not be silently accepted as an off-circle exclusion: such a row would have to pass the identically-zero test for the cleared \(\alpha^2-\beta^2\) itself. No such generic row occurred in these checks.

| Configuration and representative axis | Assignments | Constant gcd | Removed by forbidden-phase tests | Forces \(t^2=1\) | Unresolved |
|---|---:|---:|---:|---:|---:|
| Triangles, \(a=0\), 4 of 5 old | 4,200 | 1,770 | 2,429 | 1 | 0 |
| Triangles, \(a=1\), 5 of 6 old | 15,120 | 9,072 | 6,048 | 0 | 0 |
| Triangles, \(a=2\), 7 of 8 old | 40,320 | 18,810 | 21,509 | 1 | 0 |
| Pentagons, between, 4 of 5 old | 4,200 | 2,724 | 1,456 | 20 | 0 |
| Pentagons, own, 6 of 8 old | 141,120 | 132,384 | 8,729 | 7 | 0 |

The totals are the product of choosing the indicated projection subset and injecting it into seven distinct old values. Constant-gcd branches are credited with all remaining injective completions; this pruning cannot omit a genuine phase. No external computation, numerical geometry, or modular residue inference is needed.

## Replay and scope

Run erdos132-n17-nine-cocircular-triangle-cosets.js and erdos132-n17-nine-cocircular-pentagon-cosets.js with Node.js 16 or later. Both are package-free and reproduce the companion replay text. The only surviving Kneser branch for nine cocircular points in a 17-point counterexample is now the one with trivial stabilizer, \(|A-A|=17\). This does not decide that branch.
