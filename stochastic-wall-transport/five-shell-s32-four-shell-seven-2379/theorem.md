# A six-coordinate obstruction on shells 33, 441, 2466 and 2467

## 1. Results and scope

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ write $e_p(x)=\exp(i p\cdot x)$ and $S_t=\{p\in\mathbb Z^3:|p|^2=t\}$. A field on shell $t$ has Fourier support in $S_t$, equivalently $-\Delta F=tF$ componentwise. Rank means the real dimension of the span of the values of a real field, equivalently of the real and imaginary parts of its Fourier coefficients. A singleton is supported on one antipodal frequency pair.

**Six-space theorem.** Fix $p\in S_{32}$. There are no real fields $D,A,Q,B$ in $\mathbb R^6$, on shells $33,441,2466,2467$ respectively, each of rank at least three, satisfying
$$
 \begin{gathered}
 |B|=1,\qquad B\cdot D=B\cdot A=B\cdot Q=0,\\
 |D|^2=1-d^2,\qquad |A|^2=1-a^2,\qquad D\cdot A=-da ,
 \end{gathered}                                                \tag{1}
$$
where $d,a$ are real scalars supported respectively in $S_1\cap p^\perp,S_{409}\cap p^\perp$. These scalar supports may be empty. All field identities are pointwise. No norm condition on $Q$, or perpendicularity to $Q$ except for $B$, is required.

**Corollaries.**

1. A real pointwise orthonormal frame in eight coordinates on $32,33,441,2466,2467$ cannot have a singleton on 32.
2. Four real pointwise orthonormal fields on $33,441,2466,2467$ require at least seven coordinates, without any rank or support assumption.

Indeed a unit singleton on $32$ is a circular motion in a fixed real plane, with frequency $p$. Within its plane, any orthogonal column on shell $m$ equals a scalar times the singleton's quarter turn. Separating the two plane components of the Laplace equation shows the scalar has support on $S_{m-32}\cap p^\perp$. This is empty at $m=2467$, since there is no transverse shell-2435 mode at any signed permutation of $(0,4,4)$ (checked below). The projections to the complementary real six-space have ranks at least four by the [rank corollary of singleton lifting](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/application.md), which includes the at-most-one-singleton result. They satisfy (1), proving the first corollary. For the second, pad any putative frame in dimension at most six to six by zeros and append a circular motion at $(0,4,4)$ in two additional perpendicular coordinates. This violates the first corollary. $\square$

The second corollary does not establish sharpness at seven. There is no exclusion here of eight-coordinate five-shell frames with no singleton and no claim of a higher general dimension bound for five shells.

**Organization.** After a preliminary rank-three exclusion for $D,B$, the proof eliminates rank four for $B$ using the public shell-2467 support lemma. The unrestricted incidence calculation in §§3–4 gives one precise form for any interacting component. Then:

* [High rank for both fields](high-rank.md) rules out $\operatorname{rank}D,\operatorname{rank}B\ge5$ by a small signed-cube calculation and a transverse-circle argument.
* [Rank four for the low field](low-rank.md) forces $D$ to two antipodal pairs, after excluding a twisted alternative.
* [Two-pair projections](two-pair.md) treats $d\ne0$ and reduces $d=0$ to an explicit pair of complex amplitudes. [Completing the unit case](unit.md) rules out the latter by signed sums and moving coordinates.

The [checker](verify.py) and [expected output](replay.txt) support all finite tests. Run with Python 3.9+ and assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

All shells are enumerated by looping over a bounded first and second integer coordinate and testing the last square with integer square root, restoring both signs. The tests use full signed supports unless a symmetry reduction is explained. They are arithmetic supplements, not formal verification of the analytic proof. No external review or priority claim is implied.

## 2. Conventions and basic facts

Use the **bilinear** dot product in the complexification of a real coefficient space. Reality gives conjugate coefficients at opposite frequencies. At any doubled frequency, strict convexity of the sphere makes the doubled summand unique. Thus every coefficient of each of $D,A,B$ is isotropic (has bilinear square zero), because its norm identity has strictly smaller frequency radius on the right. The real and imaginary parts of a nonzero isotropic vector span a real plane. A totally isotropic space (all pairings zero) is contained in its perpendicular, so has dimension at most half the ambient complex dimension. It intersects its conjugate trivially by positivity of the Hermitian norm.

If $E$ is totally isotropic of dimension $r$, then $E\oplus\bar E$ is the complexification of a real $2r$-space. A Hermitian orthonormal basis of $E$ gives complex coordinates on this real space: $X\in\mathbb C^r$ represents $(Z+\bar Z)/\sqrt2$ where $Z$ is its lift into $E$. The real metric is $\Re(X^\dagger Y)$, the dagger denoting Hermitian transpose. In such coordinates the scalar functions are complex and need not have conjugate coefficients at opposite frequencies. A star means conjugation of values, reversing frequencies.

On a circle in a real plane centered at zero, a nonzero sum determines its two summands up to order: the perpendicular half-chord is fixed by the midpoint up to sign. Hence a real unit field on this circle has mutually perpendicular real coefficient planes for distinct antipodal pairs, by both signed sums. Its rank is twice the number of pairs. Also, a scalar Laurent product of two nonzero factors has in each direction the sum of their maximal heights and the sum of their minimal heights. Indeed their face polynomials multiply without vanishing. In particular $ZZ^*$ has maximal height equal to the width of the support of $Z$, a scalar of constant nonzero modulus is a monomial times a constant, and a product equal to a nonzero constant has only monomial factors. A real-valued monomial is constant.

**The ranks of $B,D$ are in fact at least four.** We give the short height argument, following the [height lemma in §1 of singleton lifting](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/theorem.md). For either field $Z$, choose an axis of positive support width such that all frequencies of $|Z|^2$ have height zero. For $B$ any axis of positive width works; for $D$ take an axis transverse to the single possible unit direction of $d$, possible since no point of $S_{33}$ is parallel to this direction. Suppose rank three. In its real three-space order the signed frequencies by decreasing height, breaking ties by a generic linear functional. Write $q$ for the first. At any subsequent $r$ strictly above the bottom height, $q+r$ has positive height. All other unordered decompositions use only earlier points than $r$ by translation invariance of this order. Inductively all earlier coefficients are proportional to $Z_q$ so the other products vanish, giving $Z_q\cdot Z_r=0$. The two are isotropic, hence proportional since in three dimensions a totally isotropic subspace has dimension at most one. No interior height can occur, since it would put a nonzero vector and its conjugate on that line. Thus only the top and bottom layers occur, on a line and its conjugate, giving real rank two. This contradiction proves the assertion.

## 3. Incidences on 2467

Join distinct points $q,r$ of $S_{2467}$ when $q-r\in S_{33}-S_{33}$. The component part of $B$ over any one component is separately perpendicular to $D$ as a complexified field, since two different high frequencies at the same mixed sum are adjacent. The following facts from the [common-carrier incidence calculation](https://github.com/blakestone-x/math/blob/c2ca1f8a79aa5574a5be4260d399a5f47955b217/stochastic-wall-transport/five-shell-common-carrier-2345/theorem.md) are also rechecked here.

* Components are all signed permutations of the following: 24 paths of four vertices in the indicated order, 24 edges and 24 isolates:
$$
 \begin{split}
 &(-9,19,45),\ (-1,21,45),\ (1,21,45),\ (9,19,45);\\
 &(3,33,37),\ (3,37,33);\\
 &(17,33,33).
 \end{split}
$$
* Within any component, sums of distinct vertices are unique up to order on the entire high sphere. Thus the high coefficient span on the component is totally isotropic.
* For any one $b\in S_{33}$, in a fixed component there is at most one ordered edge $(q,r)$ admitting $q-b=r-b'$ with $b'\in S_{33}$.
* Write an edge as $w\pm v$. Up to signs and permutations its half-difference $v$, the possible centers $k$ of matching low pairs, and the high centers $w$ are given by the following table. Write $M_m(v)=S_{m-|v|^2}\cap v^\perp$; the last two columns are $M_{33}(v)$ and $M_{2467}(v)$, with independent signs.

| $v$ | Low centers | High centers |
|---|---|---|
| $(1,0,0)$ | $(0,\pm4,\pm4)$ | $(0,\pm21,\pm45),(0,\pm45,\pm21)$ |
| $(0,2,-2)$ | $(\pm5,0,0)$ | $(\pm3,j,j)$, $j=\pm35$ |
| $(4,1,0)$ | $(0,0,\pm4)$ | $\pm(5,-20,0)+(0,0,\pm45)$ |

### Rank four for $B$ is impossible

Use the [support lemma, §§1–4, and isotropic cuts, §5.2](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md) within its four-dimensional real span. Such a $B$ uses two pairs or a rectangular box of eight signed points. For each of $D,A,Q$, its projection to this real span is nonzero by the rank bound. Consequently for each of their shells $m$ there is some difference between distinct occupied points of $B$ in $S_m-S_m$: otherwise every pairing with that field is zero coefficient by coefficient.

In the two-pair case choose representatives $w\pm v$ with nonnegative dot product, so $|w|^2\ge2467/2$. For shell 33 only $2v$ up to sign is possible among these differences, by length. Hence the table applies. At $|v|^2=1,17$ none of the signed differences is available on 441 (in particular both $M_{441}(v)$ are empty). At $|v|^2=8$ none is available on 2466: $M_{2466}(v)$ is empty and a half-difference $w$ would require a transverse integral center of squared length $2466-2459=7$, impossible modulo eight since the square residues are $0,1,4$. Full diameters are too long.

For a box, the checker enumerates the two different unordered pairs of the same nonzero sum forming one face and restores their negatives. It tests all differences against $S_{33}-S_{33}$. Whenever the induced graph has any edge it consists of the four parallel edges along one half-axis, say $v$. At least one of the two other axes gives a totally isotropic face: if the face normal to a chosen other axis is not totally isotropic, the argument of §5.2 at the support link, through its displayed diagonal-phase normal form, gives cuts for **both** transverse axes. Indeed that form has complex coordinates at fixed $+f$ and opposite $j$ signs in the two rows, so conjugating the second complex coordinate gives a cut along $j$ as well. The argument uses only the unit field on the box, not the additional field of that earlier four-space theorem. Equivalently one can take a long axis normal to the face: the table gives $|v|^2\le17$ so a longest axis is different from $v$.

Use the complex coordinates of that isotropic face, which spans an isotropic plane since it and its conjugate span four dimensions. There are two edges in it. Their two-vector polynomials, with centers removed, each have the form
$$
                        H_+e_v+H_-e_{-v}.
$$
Both are pointwise Hermitian-perpendicular to the same nonzero complex two-coordinate projection of $D$, by separate component orthogonality on the induced graph. They are therefore dependent over the fraction field of the Laurent ring. If one has dependent coefficient vectors, it lies in a constant line, so both lie in it, impossible for a spanning face. Otherwise the two polynomials are proportional by a **constant**: in the basis of the first polynomial's coefficients, comparing determinant powers $2v,-2v,0$ makes the second coefficient matrix scalar. Now the whole complex-coordinate field $B$ is a common two-vector polynomial times a scalar with two distinct frequencies, the two edge centers. Its norm cannot be constant by the width rule. This rules out rank four for $B$.

## 4. Every interacting component has one interacting edge

A vertex $q$ is **interacting** if $B_q\cdot D$ is not identically zero. At least one is interacting since the ranks sum to more than six. Each interacting vertex has an interacting neighbor by cancellation. The interacting coefficient vectors within one component are linearly independent: for each of them some low coefficient pairs nontrivially, and that low coefficient pairs with no other vertex of the same component by the ordered-edge test in §3. Thus there are at most three interacting vertices by total isotropy.

If there were three they would form a three-vertex subpath. Normalize it to the first three vertices of the displayed path. Its three coefficients span a maximal isotropic space with complex coordinates for the entire real six-space. Use $v=(-4,-1,0)$ and $u=(-1,0,0)$ as the successive half-differences. In these coordinates the component identity reads
$$
           \sum_{q,b} D_b^\dagger H_q e_{q-b}=0,
$$
where $H_q$ are the three high vectors in the chosen basis (common normalization suppressed) and $D_b$ denotes a complex-coordinate coefficient. Other noninteracting terms are zero in this identity. In the basis dual to the three $H_q$ under the Hermitian product, the cancellation at each successive edge gives
$$
 D=L(C_1e_v+C_2e_{-v})+M(C_2e_u+C_3e_{-u}),
$$
with independent constant vectors $C_i$, where $L$ is supported on $(0,0,\pm4)$ and $M$ on $(0,\pm4,\pm4)$; both are nonzero. Indeed each contributing pair has low points $l\pm v$ or $l\pm u$ with opposite scalar products at the two ends; one can negate alternate dual basis vectors and absorb an overall sign into each scalar. The ordered-edge test excludes any other coordinate. The shared middle direction is essential here.

In $|D|^2$ the only possible terms at second-coordinate height eight come from the $M$ block. Its squared vector multiplier has strictly positive constant coefficient in the first coordinate, and $M$ is independent of that coordinate. As the right side of (1) has no such height, $M$ must have a single second-coordinate height, either $4$ or $-4$. Now consider first-coordinate power $-5$. The product between $C_2e_{-v}L$ and $C_2 e_u M$, conjugating the first factor, contributes the nonzero term
$$
                  |C_2|^2 e_{v+u} L^* M.
$$
The only possible partner is the product between $C_1e_v L$ and $C_3e_{-u}M$, conjugating the second. Its second-coordinate height is $-1$ minus that of $M$, whereas the displayed term has height $-1$ plus that of $M$. These are different. This contradicts (1), since $d^2$ has no first-coordinate power $-5$.

Thus in any interacting component exactly two vertices interact. Their coefficients span a totally isotropic plane $E$. Use its associated real four-space coordinates as the first two complex coordinates, and one further complex coordinate for the remaining real plane. The same two-end calculation gives
$$
       D=(L F,z),\qquad F=C_+e_v+C_-e_{-v},\qquad
              \operatorname{supp}L\subset M_{33}(v),            \tag{2}
$$
where $L\ne0$ and $C_+,C_-$ are independent. In detail, for the edge $w\pm v$ the projection coefficients at $l\pm v$ pair with the respective $H_\pm$ only, with paired scalar products negatives of one another. Thus they are the same scalar times the two columns of the inverse Hermitian transpose of $(H_+,H_-)$ with the second column negated. All other projection coefficients vanish. This also shows that the linear map
$$
             T_D: Z\longmapsto Z\cdot D
$$
on the complexified real six-space sends $E$ onto $\operatorname{span}_{\mathbb C}\{L^*e_v,L^*e_{-v}\}$, and sends $\bar E$ onto the conjugate space. It has total rank $\operatorname{rank}D$. In particular a pair of opposite edges is counted just once when considering the image of $E+\bar E$.

Proceed to [high rank](high-rank.md) or [rank four](low-rank.md) according to the rank of $D$.
