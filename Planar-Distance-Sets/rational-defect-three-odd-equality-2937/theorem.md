# The odd boundary at rational defect three: the regular 49-gon

Let $S=\{p_a:1\le a\le n\}$ be distinct sites in the Euclidean plane
realizing $d$ distinct positive distances. Write $\lambda$ for the row
of their **squares**, put $L=\operatorname{span}_{\mathbb Q}\{\lambda_j\}$
and $s=\dim_{\mathbb Q}L$. The defect $d-s$ counts independent
rational linear relations, without a coefficient-sum condition.

**2937. Theorem.** Suppose $d\ge9$ and $n\ge2d+1$. Then $d-s\le3$
if and only if $S$ is the vertex set of a regular $(2d+1)$-gon, up to
similarity, and $2d+1$ is a prime, $25$ or $49$. The defects are
respectively zero, two and three.

**Corollary.** For $d\ge9$, failure of the two-rare-distances assertion
in [Erdős–Pach #132][ep] requires $s\le d-4$. Indeed the diameter is
rare by [2488, §4][2488], so failure gives
$\binom n2\ge1+(d-1)(n+1)$, i.e. $n\ge2d$. Equality would force a
unique diameter, ruled out by [1930]. On the listed odd polygons
each length occurs exactly $n$ times on unordered pairs. This does
not resolve the problem at unrestricted defect.

**What needs proving.** [2691] gives the classification through defect
two; [2734] excludes $d=9,s=6$. [2697] gives $n\le2d+1$ at defect three
and $s\ge7$. Thus our task is the equality case
$$
      s\ge7,\qquad d=s+3,\qquad n=2s+7=2d+1.                         \tag{1}
$$
No multiplicity assumption will be used. In particular the odd-rank
rarity assertion of [2932] does not suffice for this classification.

The argument uses the geometric rank test of [2506], the embedding
and deletion methods of [2565], [2691], [2697], the independent-block
and triple arguments of [2734] and its [supplement][2734t], and the
affine and field lemmas of [2932]. We detail the transfers, including
the rank-eight nonfield alternative, four missing dimensions, and
the new three-class and seven-index boundaries. No priority claim
is made.

## 1. A rank test and its geometric consequence

Let $\mathcal H=\mathbf1^\perp$ in the rational space of site weights.
For a label row $f$, let $C(f)$ be the restriction to $\mathcal H$ in
both slots of the symmetric zero-diagonal matrix assigning $f_j$ to
each pair of label $j$. Extend scalars as needed; over $\mathbb C$
forms are bilinear, not Hermitian. Denote entrywise powers by
$f^{\circ l}$. We will force
$$
       \operatorname{rank}\big(C(\lambda^{\circ2})-c C(\lambda)\big)
                      \le4\quad\text{for some }c\in\mathbb C .        \tag{2}
$$
A site's evaluation vector modulo constants is a covector on
$\mathcal H$. The support of a form means its image in the covectors.

Write $\mathcal P_j$ for the space of polynomials of degree at most
$j$ evaluated on $S$, including constants. In physical orthonormal
coordinates $x,y$ put $\rho=x^2+y^2$ and
$$
  b=\dim\mathcal P_2-3,\qquad
  g=\dim(\mathcal P_2+\langle x\rho,y\rho\rangle)-\dim\mathcal P_2 .
$$
The sites cannot be covered by two lines. Otherwise a line would have
at least $d+1$ sites, hence exactly that many by counting from its
extreme site. Starting that line at zero, the positive coordinates
exhaust all lengths. Repeatedly subtracting the smallest shows that
these coordinates are consecutive multiples of it. An off-line site
has distances to adjacent positions differing by strictly less than
one step, so they must all be equal, impossible. In particular the
sites span the plane. One has $2\le b\le3$: interpolate on five sites
by products of lines if no three are collinear; otherwise use three
on a line and two off it, first interpolating on the line and then
adjusting by affine multiples of its equation.

Here are the geometric details from [2506, §5][2506]. On weights of
zero sum and zero first moment, the fourth-power form is
$$
       2(\operatorname{tr}M_w)^2+4\operatorname{tr}(M_w^2),\qquad
                    M_w=\sum_a w_a p_a p_a^{\mathsf T}.              \tag{3}
$$
It has rank $b$ and radical annihilating $\mathcal P_2$, by positivity
over the reals and then scalar extension. For such a radical weight
the output of the fourth-power matrix, modulo constants, is
$$
                  -4 p_a\cdot\sum_j w_j p_j|p_j|^2 .                \tag{4}
$$
The second-power matrix kills all zero-first-moment weights in
$\mathcal H$ modulo constants. Hence the rank on the left of (2)
is at least $b+2g$, even for complex $c$: eliminate the nonsingular
$b$-block and use the remaining zero block paired to a complement
with rank $g$. This also shows directly that the fourth-power form
has support among the linear, quadratic and two radial cubic
evaluations, modulo constants.

If $b+2g\le4$, at least $n-1$ sites are on a circle. Indeed for $b=2$
a nonzero real quadratic relation is irreducible over $\mathbb R$
by the two-line exclusion, and divides a cubic relation with leading
part $\rho$ times a nonzero linear form. Its own leading part must
then be proportional to $\rho$. For $b=3$, the two cubic relations
with leading parts $x\rho,y\rho$ have a common real factor; its
leading part is proportional to $\rho$ and the remaining line factors
meet in at most one point. These divisibility tests use the following
elementary intersection bound, also used later: coprime plane
polynomials of degrees $a,b'$ share at most $ab'$ distinct sites.
In sufficiently high total degree the sum of the spaces of multiples
has codimension $ab'$ by counting monomials and subtracting the
multiples of the product. The shared sites admit independent
interpolation by products of lines.

To conclude, use the angular argument of [2506, §6][2506] at the
present defect. On the circle take all $M\ge2d$ sites, with angles
$A$ in turns. Then $M\le k=|A-A|\le2d+1<3M/2$. For any difference
$z=a-b$ the translates $A-a,A-b$ in $A-A$ intersect in more than
$M/2$ elements. Thus over half the elements $x$ of $A$ have
$x-z\in A$; two differences have a common such $x$. Hence $A-A$
is a subgroup. All $\lfloor k/2\rfloor=d$ polygon chords occur,
exhausting the palette, and $s=\varphi(k)/2$. Indeed after radius
normalization the squares $2-\zeta^j-\zeta^{-j}$ for a primitive
$k$th root sum over $1\le j<k$ to $2k$, hence their rational span
contains $1$ and all traces $\zeta^j+\zeta^{-j}$ spanning the real
cyclotomic subfield.

Even $k=2d$ would give $s\le d/2<d-3$. For odd $k=2d+1$ we require
$\varphi(k)=k-7$. The least prime divisor $p$ of this composite $k$
satisfies $p\le k/p\le7$, counting its multiples. With $k\ge21$
the candidates are $21,25,35,49$, and only $49$ works. The center
would require a chord of a sixth of a turn, impossible. If one
vertex is missing, the single extra site sees all $d$ chords twice
by circle intersection. Reflection across its radial line preserves
the $2d$ vertices, hence the whole regular polygon and its missing
vertex. Set that vertex at $(1,0)$ and the extra site at $(t,0)$ on
the unit-radius scale. With $u_j=\cos(2\pi j/k)$, $1\le j\le d$,
the lists $1+t^2-2tu_j$ and $2-2u_j$ are equal as multisets.
Variance gives $t^2=1$, and their means give $t=1$ since
$\sum_j u_j=-1/2$. This is the missing vertex itself. The regular
$49$-gon conversely has $d=24,s=21$ by the same chord computation.

It now suffices to contradict the assumption
$$
                             b+2g\ge5 .                            \tag{5}
$$

## 2. Affine relations and moments

Let $V=\operatorname{span}_{\mathbb Q}(S-S)$, $v=\dim_{\mathbb Q}V$,
$W=\ker(w\mapsto\sum_a w_a p_a)$ on $\mathcal H$, $q=\dim W$ and
$e=2s-v$. Polarization gives $V\cdot V\subset L$, so $v\le2s$ by
pairing with a real basis. The affine lemma of [2932, §1][2932]
applies since (1) implies $n\ge21,\ n\ge s+14$. Thus
$$
                       q=6+e,\qquad 0\le e\le4 .                  \tag{6}
$$
Let $\mathcal F$ consist of the label rows obtained by applying
rational-linear functionals to $\lambda$. This space has dimension
$s$. Its forms kill $W$ against the whole of $\mathcal H$, by applying
the functional to the second-power identity on rational inputs.
The full actions $T(f)=C(f)|_{W\times\mathcal H}:W\to\mathcal H^*$
and compressions $R(f)=C(f)|_{W\times W}$ thus act through the
three-dimensional label quotient by $\mathcal F$. The label row
$-\mathbf1$ gives the dot product, identifying $W$ with $W^*$ and
giving the usual inclusion into $\mathcal H^*$. Put
$T^{[l]}=T(\lambda^{\circ l})$ and similarly $R^{[l]}$.
Positive powers span label rows by Vandermonde.

We use the following moment facts from [2496, §1][2496] and
[2932, §1][2932] on any real subspace $U$ of $W_{\mathbb R}$.
Write $U_l=U\cap\mathcal P_{l-1}^\perp$, so $U_2=U$.
A pivot is an index $j$ whose **full** power action on $U$ is
independent of its predecessors. The compression of power $l$
to $U_l$ has rank the jump $\dim U_l-\dim U_{l+1}$ and radical
$U_{l+1}$. A nonzero degree-$l$ moment on $U_l$ of bidegree
$(a,b')$ in $z=x+\mathrm i y,\bar z$ forces all pivots
$l/2<j\le l$ with $j\ge\max(a,b')$, by weighting one argument by
$\rho^{l-j}$ as in [2932, (2)][2932]. Consequently:

* At most two pivots give $\dim U\le7$. If equality holds and
  $T^{[2]}|_U=0$, the two jumps are two at degree three and five
  at degree four. Indeed the first pivot, of index at least three,
  allows only pure moments and at most two dimensions. The second
  has at most four except for a possible fifth at degree four.
  More explicitly, a degree $l\ge5$ moment with both exponents
  at least two forces $l-2,l-1,l$ all to be pivots. A degree-four
  moment of bidegree $(2,2)$ forces both three and four. At
  degrees two and three the total possible jumps are only three
  and four respectively, and a full set of four at degree three
  requires a pivot at degree two. The filtration terminates by
  polynomial interpolation.
* The first nonzero full action, at degree $l\ge3$, if nonzero
  also on compression, gives a jump of at most two, with all earlier
  moments and all mixed moments of degree $l$ vanishing on $U$.
  Use induction at lower degrees and the test at $l-1$.
  In particular scalar full actions on $U$ with $T^{[2]}|_U=0$
  give $\dim U\le2$.

Write $Y=\operatorname{ann}_{\mathcal H^*}W$ after extension to
$\mathbb C$. Any nonzero physical real projection of the sites
has rational affine dimension at least $v-s=s-e\ge3$: a kernel
line section of $V$ embeds into $L$ by pairing with a nonzero
member. Let $h$ be the dimension of the span of the conjugate
classes $[\lambda^{\circ2}]$ in the label quotient over $\mathbb C$.
Here take all automorphisms of $\mathbb C$ over $\mathbb Q$, as in
[2932, §1][2932]. Their invariant subspaces are rationally defined
by uniqueness of row-reduced bases and fixed field $\mathbb Q$.
Equivalently $h$ is the
rational rank of the quotient coordinates of this vector, by
[2932, §1][2932]. In particular, on rational input the centered
entries of $T^{[2]}$ have rational rank at most $h$.

Some consequences will also apply before assuming a field for $L$.
For $h=2$ let $N$ be the common compression kernel of these classes,
a rational space. Equation (4) applies on it, and the projection
bound makes $T^{[2]}$ zero there. Conjugating on a rational basis
gives zero for the other classes as well. Thus the full actions on
$N$ are scalar, and $\dim N\le2$. If $h=1$, the physical kernel
$U=\ker R^{[2]}$ itself is rational and $T^{[2]}$ similarly kills
$U$. Only two full-action directions remain on $U$, giving
$\dim U\le7$. In particular at $q=10$:
$$
       h=0\quad\text{or}\quad h=1,\
                        \operatorname{rank}R^{[2]}=3.              \tag{7}
$$
Indeed $h=2$ would give $\dim N\ge10-6>2$, and $h=3$ would span
identity by three forms of rank at most three.

Unless $(s,e)=(8,4)$, a similarity makes $L$ a number field:
for $s=7$ use $v\ge10$ and [2932, §2][2932]; in all other cases
$v>3s/2$ and [2496, §2][2496] applies. We address the remaining
possibility first.

## 3. Eight squared dimensions without a field

Suppose $(s,e)=(8,4)$, so $v=12$. As in [2932, §2][2932] take
perpendicular axes represented by nonzero members of $V$. Denote the
two projections by $X_1,X_2$, of rational dimensions $x_1\ge x_2$,
and the pure-axis sections by $X_1^0,X_2^0$. Here
$6\le x_1\le8$, $\dim X_i^0=12-x_{3-i}$ and $X_i^0X_i\subset L$.
Scale so $1\in X_1^0$. Among
$$
 0\ne A\subseteq X_1^0,\quad B\supseteq X_1,\quad AB\subset L,\quad
                  \dim A+\dim B=12+x_1-x_2
$$
maximize $k=\dim B$. The initial pair is $X_1^0,X_1$, and $k\le8$.
Replacing the pair by $(A\cap z^{-1}B,B+zA)$ for $z=b'/a$ with
$0\ne b'\in B$, $0\ne a\in A$, as in that lemma, shows that
$A/a\subset E=\{t:tB\subset B\}$. The stabilizer is a field;
its degree divides $k$ and is at least $12-k$.

If the degree equals $k$, then $B=E\subset L$. As in that same
proof, for nonzero $u,u'\in X_2$ choose $0\ne w\in X_2^0$ with
$wu,wu'\in E$, since $12-k>2(8-k)$. Thus $X_2\subset uE$ and
$u^2\in E$ (divide $wu$ by $w/u$). Both axes now contribute
squares in $E$, so $L=E$. The only alternative is
$$
    k=8,\qquad [E:\mathbb Q]=4,\qquad \dim A=4,\qquad L=aB .
$$
In particular $L$ and $B$ are both two-dimensional over $E$ and
contain $X_1$ of rational dimension at least six. Hence $L=B=E X_1$,
where $E X_1$ denotes the $E$-span. Each member of $X_1^0$ stabilizes
$L$ since its products with $X_1$ lie in $L$. Therefore $X_1^0=E$,
$x_2=x_1=8$ and $X_1=L$. For $0\ne u\in X_2^0$, we have $uX_2=L$
and $X_2^0/u\subset E$ by the same stabilizer, so $X_2^0=uE$.

Write $L=E+E\tau$, $X_2=uE+E\eta$. In the quotient by the pure
axes, $V$ is the graph $t\mapsto f(t)$ between the coefficients
of $\tau,\eta$, a rational-linear bijection $E\to E$. Dot products
give
$$
             tt'\tau^2+f(t)f(t')\eta^2\in L .
$$
Since $\tau^2\notin L$ (otherwise $\tau$ stabilizes $L$), also
$\eta^2\notin L$. Comparing $t'=1$ with $t$ times the case
$t=t'=1$ gives $f(t)=tf(1)$. Thus $V$ is an $E$-space of dimension
three.

In an $E$-basis the physical Gram matrix is $J_0+\tau J_1$, with
symmetric matrices over $E$, positive semidefinite of rank two at
the physical parameter. The polynomial $\det(J_0+tJ_1)$ is not
identically zero. Otherwise split off the positive two-block $P$
at $t=\tau$. At $t=\tau+z$ the scalar Schur complement must vanish
for small $z$:
$$
                zc-z^2 w^\top(P+zB')^{-1}w=0 .
$$
Hence $c=0$ and $w=0$ by positivity, giving a common kernel. A
nontrivial common kernel has a nonzero member over $E$, impossible
for a basis of $V$. The determinant is therefore an irreducible
cubic over $E$, since $\tau$ is a root and $1,\tau,\tau^2$ are
independent. Consequently every nonzero form in the complex pencil
has rank at least two: a rank drop to one would give a multiple
root, and the leading matrix is invertible. Moreover only multiples
of a singular member vanish on its kernel line, by simplicity of
the root (differentiate the determinant using its adjugate).

Put $Z=\mathcal H_{\mathbb C}/W_{\mathbb C}$. Under the four embeddings
of $E$ the space $Z$ splits as four independent three-dimensional
blocks, by extension of the rational weighted point sum onto $E^3$.
The forms $C(f)$ for $f\in\mathcal F_{\mathbb C}$ are exactly the
four independent Gram pencils, one per block. Indeed resolve the
squared labels into their two $E$-coefficients in $1,\tau$ and apply
the embeddings: the eight resulting rows span $\mathcal F_{\mathbb C}$
by the embedding matrix of a power basis and the rational span of the
labels. Polarization gives the corresponding forms, up to the common
factor $-2$. The conjugates of $\lambda$ give singular pencil members
in their individual blocks. A deletion at one embedding of $E(\tau)$
means restricting the corresponding block to this kernel line, leaving
the others free, and taking the preimage in $\mathcal H_{\mathbb C}$.
The fourth-power form at that embedding has rank at most three on
the deletion by (3) and conjugation. At the physical embedding the
kernel-line condition is precisely zero physical weighted sum, since
the Gram matrix has rank two.

By (7) there are only two cases.

* If $h=0$, the physical fourth-power form is itself a sum of pencil
  members. At most one nonphysical block contributes, by the bound
  three on the deletion. If it contributes rank three, the physical
  block vanishes on its kernel line for the **second** power, hence
  is proportional to that second power. If the outside rank is at
  most two, subtract a multiple of the physical second power to
  leave rank at most two on the physical block: in its projective
  pencil use a different singular direction, or cancel a proportional
  block. In either case (2) follows.
* If $h=1$, scale the conjugate fourth powers to a common quotient
  class, leaving the physical one unchanged. They have identical
  full action on $W$, killing its compression kernel, and common
  compression rank three. Subtract the same rank-three Schur term
  from all of them: take pairings with a complement of that kernel
  in $W$, times the inverse compression there, times the transpose.
  The residual forms descend to $Z$ and vanish on their respective
  deletions, since the rank-three pivot was inside every deletion.
  Their differences are sums of pencil members. Thus all mixed
  blocks coincide across the forms and are zero by choosing a
  deletion outside any prescribed two blocks. Each residual is
  supported on its own block and belongs there to its pencil, by
  comparison with a residual from a different block. The physical
  residual therefore vanishes on the physical kernel line and is a
  multiple of the physical second power. Restoring the Schur term
  gives (2).

This excludes the nonfield alternative under (5).

## 4. Field blocks, support counts and closed fourth powers

We now have $L=K$, a real number field of degree $s$ after scaling.
Translate a site to zero and take two independent differences as
a basis. Their Gram matrix is invertible over $K$, so solving for
coordinates places $V$ in $K^2$. Write $i=1,\ldots,s$ for the
embeddings into a normal closure, with $1$ physical. Put
$$
 f_i=\sigma_i(\lambda),\quad G_i=C(f_i),\quad H_i=C(f_i^{\circ2}),
 \quad B_i=[f_i^{\circ2}],\quad T_i=T(B_i),\quad R_i=R(B_i).
$$
Here $T_1=T^{[2]}$. The $f_i$ span $\mathcal F_{\mathbb C}$ by
the invertible embedding matrix on a power basis. As in [2697, §3][2697],
$Z=\mathcal H_{\mathbb C}/W_{\mathbb C}$ embeds as a codimension-$e$
space in the sum of $s$ coordinate planes, by extending the
rational map onto $V\subseteq K^2$. The two embedded site-coordinate
covectors at index $i$ span a plane $U_i\subset Y=Z^*$: the two
basis differences remain independent. Each $G_i$ is nonsingular
on these two variables and supported there, by polarization.
Galois acts transitively on indices, semilinearly on the spaces;
rank and support statements in algebraic bases transfer.

Write $\Delta_i=\operatorname{ann}_Z U_i$ and
$\widehat\Delta_i$ for its preimage in $\mathcal H_{\mathbb C}$;
two subscripts on $\Delta$ denote intersection. From (3) and (4),
$$
 R_i\text{ has rank }r\le3,\qquad
 \operatorname{rank}(H_i|_{\widehat\Delta_i})\le3,\qquad
                       T_i(\ker R_i)\subset U_i .                  \tag{8}
$$
Positivity enters only at the physical embedding. Let
$\mathcal D=\ker(\bigoplus_i U_i\to Y)$, using the **formal** direct
sum. Its dimension is $e$. Write $\delta(I)$ for the dimension
of its subspace supported on an index set $I$.

Here is a useful averaging rule. For any subspace $D$ of the formal
sum, choose $\dim D$ scalar coordinate functions giving an injection
on $D$. The dimension supported on $I$ is at most the number of
chosen coordinates there. Averaging over a family of sets $I$ of
size $l$ covering each index equally gives a mean at most
$l\dim D/s$. For $D=\mathcal D$ and a Galois orbit this proves
[2691, §2][2691], [2697, §4][2697]:
$$
                 \delta(I)\le\lfloor e |I|/s\rfloor .              \tag{9}
$$
In particular $k$ nonzero block coefficients on specified indices
retain rank at least $2k-2\delta(I)$ after deleting other indices
when $I$ includes both lists. Indeed the projection of $Z$ onto
$I$ has codimension $\delta(I)$, so setting the deleted coordinates
zero loses at most that many dimensions among the others. Restriction
to codimension $l$ loses at most $2l$ ranks. Equivalently, a rank-$a$
form with support $S_0$ has rank at least $a-2\dim(S_0\cap U_i)$ on
$\Delta_i$, by projecting both tensor factors modulo $U_i$.

**Small sets of dependent planes.** Pairs are independent by (9)
except possibly at $(s,e)=(7,4),(8,4)$. At $s=7$ the transitive
permutation group contains a seven-cycle by Cauchy's theorem.
One two-block relation would yield a translated cycle of them;
six forming a path are independent by peeling endpoints, impossible.

At $(8,4)$ call $I$ tight if $\delta(I)=|I|/2$. Intersections and
unions of tight sets are tight: add the relation spaces supported
on the two sets and apply (9) to their union and intersection.
A dependent pair is tight, and if one exists the translates give
a partition into four pairs since no singleton is tight. Their
four relation lines span $\mathcal D$. Each pair supplies a
three-space of covectors independent of the other pairs. In one
pair write $x$ for its shared line generator. It is nonisotropic
for the inverse metrics of both planes: at the physical plane this
line is real-defined by uniqueness and the metric is definite;
transfer by transitivity. Thus the forms of the pair can be written
$$
            a x^2+b' y^2,\qquad c x^2+d' z^2
$$
as symmetric tensors in independent covectors, all four coefficients
nonzero. In particular each remains nonzero after deleting its
partner, and any combination using both has rank at least two.

### The case $h=0$

Write $H_1$ as a sum of the $G_i$. If at most two coefficients
outside index 1 occur, (2) follows. Otherwise for their count $k\ge3$
the deletion bound reads
$$
                   2k-2\lfloor e(k+1)/s\rfloor\le3.
$$
With $s\ge7$ and $e\le4$ this forces $k=3,e=4,s=7$ or $8$, and
the four indices (including $1$) support two relations.

At $s=7$, all projections of $\mathcal D$ onto the individual
formal planes have the same rank. If two, the three projections
outside the four indices have the same two-dimensional kernel.
Equal-kernel classes have equal sizes dividing seven, so all kernels
would agree, impossible. If one, let $x_i$ generate the projected
line in plane $i$. The seven lines in $Y$ are distinct by pair
independence, span dimension $7-4=3$ and the specified four span
dimension two. This gives four collinear points in a transitive
seven-point set in a projective plane. One such line cannot be
unique by transitivity; two cover all seven and their intersection
is a distinguished point, since no third line can meet their union
in four points. Both are impossible.

At $s=8$ the four indices are tight. If tight pairs exist then this
four-set is a union of two pairs by tight intersections. The physical pair
contributes rank one on the deletion and the other pair at least
two. Thus the latter gives exactly two; subtract the physical
coefficient, leaving rank at most $2+2$, proving (2).

If no tight pair exists, the translates of the tight four-set are
two disjoint four-sets. For the one containing $1$ let $Y_0$ be
the sum of its four planes in $Y$, of dimension six. All four
fourth-power forms there are supported on $Y_0$ by equivariance.
Consequently all four planes' linear and quadratic evaluations
modulo constants lie in $Y_0$, as do the two physical radial cubics.
Indeed a real weight annihilating $Y_0$ has zero physical second
moments by (3) and kills the radial cubics by (4), since the full
physical form kills it. Here $Y_0$ is real-defined by uniqueness
of the four-set containing $1$. Transfer the quadratic inclusion
by the stabilizer of this set, transitive on its indices.

We now have $2+b+g\le6$, so (5) forces $b+g=4$. Thus $Y_0$ modulo
constants is exactly the physical linear, quadratic and radial cubic
evaluation space modulo constants. Also a nonzero polynomial $C$
of degree at most three vanishes on $S$ (a quadratic for $b=2$,
a cubic for $b=3$). Choose a basis of $Y_0$ from the four planes
including $x,y$ of the physical plane, and represent its elements
by polynomials $u_j$ of degree at most three. The square of each
is affine-linear in the list on the sites. These resulting relations
of degree at most six cannot share an irreducible factor over
$\mathbb C$: modulo such a factor all monomials in the $u_j$ reduce
to squarefree ones. Yet they generate the whole coordinate ring
since they include $x,y$, and a polynomial ring in two variables
modulo one nonconstant polynomial is infinite-dimensional (for
instance count its multiples). Hence a linear combination of the
relations avoids every factor of $C$, by avoiding finitely many
proper linear subspaces. The intersection bound gives $n\le18$,
a contradiction.

## 5. The projective directions

Assume $h>0$. The $B_i$ give a transitive set of $t$ projective
directions spanning vector dimension $h$, each appearing $m=s/t$
times. We handle $h=1$ in [Appendix A](one-direction.md); throughout
this section $h\ge2$. In that case $q\le9$ by (7), and all pairs
of planes are independent by (9). Thus if a direction repeats,
$T_i$ kills $\ker R_i$: compare (8) at two proportional indices.

### Pencils

For $h=2$ the supports of the compressions span dimension
$D=q-\dim N\ge q-2\ge4$ by §2. Thus $r\ge2$. Two independent
classes have independent compressions (their supports together
span dimension $D>3$). If $r=2$ then $q=6$, the two supports are
independent and $t=2$. If $r=3$ then $q\le8$. For a third direction
to occur we need $D=4$: a combination using both generators has
rank at least $6-2(6-D)$ by restriction from their formal direct sum.
Thus for $t\ge3$ we have $q=6$.

As in [2734, §3][2734], on $W/N$ in dimension four the pencil
determinant is not identically zero. In a real basis make the
physical positive semidefinite member $\operatorname{diag}(1,1,1,0)$.
A second real generator exists by invariance and its last column
$(u,c)$ is nonzero. On adding a small multiple of it the determinant
has linear coefficient $c$ or, if $c=0$, quadratic coefficient
$-u^{\mathsf T}u\ne0$. Thus $t\le4$.

For $t=4$, all four directions repeat and all four determinant roots
are simple. The four kernel lines on $W/N$ span: identify an
invertible pencil member with an isomorphism to the dual and take
an independent generator relative to it. These are eigenlines for
four distinct eigenvalues. There is a common lift
$\Lambda:(W/N)^*\to\mathcal H^*$ of the inclusion into $W^*$ with
$$
                             T_i=\Lambda R_i .
$$
Indeed choose a generator $v_j$ of each kernel line, lifting to $W$.
On this vector both actions vanish at the corresponding pencil
direction, by repetition and (8), and all kill $N$. At an invertible
member $R_*$ define $\Lambda$ on the basis $R_*v_j$ by the values
$T_*v_j$. Linearity in the two parameters gives the identity on all
four vectors for every pencil member. Subtract
$\Lambda R_i\Lambda^{\mathsf T}$ from $H_i$, viewing $R_i$ as a form
on $W/N$. The resulting form $M_i$ descends to $Z$. On
$\widehat\Delta_i$ the subtracted term is precisely the Schur
correction from the nonsingular rank-three part of $R_i$, since
its lift has the prescribed pairings with $W$. Thus
$M_i|_{\Delta_i}=0$. Relations among the $B_i$ give the same
relations among the $M_i$ modulo the span of the $G_j$.

### Nets

For $h=3$, the identity is in the span of the $R_i$, so $r\ge2$
and $q\le3r$. Consider $t\ge4$. A transitive spanning projective
configuration of this size contains a quadrangle (four points
with no three collinear), as in [2697, §5][2697]. Indeed given a
triangle, in the absence of a quadrangle all extra points are on
its sides, and all on the same side, since two extra points on
different sides and the two vertices other than the common vertex
give a quadrangle. A line carrying all but one point is impossible
by uniqueness and transitivity.

Take the relation $\sum_{i\in J}\alpha_i B_i=0$ of a quadrangle,
with all coefficients nonzero, and let $E_i$ be the support of $R_i$.
The map
$$
     \bigoplus_{i\in J} E_i\longrightarrow W^*,\qquad
                 (u_i)\longmapsto\sum_{i\in J}\alpha_i u_i
$$
has rank $q$, since those compressions span identity. Its kernel
contains the $q$-dimensional image of $w\mapsto(R_iw)_{i\in J}$.
Thus $2q\le4r$, forcing $q=6,r=3$ with equality throughout.
In particular $e=0$ and all coordinate blocks are independent.

We use the independent-block argument of [2734, §3][2734]. A
quadrangle can be chosen avoiding any one index. Indeed this is
automatic if directions repeat. Otherwise $t=s\ge7$ and a line
through $t-2$ or more points is impossible by uniqueness and
transitivity. After one deletion the same triangle argument works.
Identify $Z$ with the dot-product orthogonal complement to $W$
in $\mathcal H_{\mathbb C}$. For $z$ in a single coordinate block,
choose such an avoiding quadrangle. Its covectors
$u_i=H_i(\cdot,z)|_W$ annihilate $\ker R_i$ by (8), so they lie
in the corresponding $E_i$. They are in the displayed kernel by
the relation of the classes. Thus $u_i=R_iw$ for a common $w$,
and this equality extends to all classes by linearity. Taking the
dot product class gives $w=0$ since $z\perp W$. Varying the block,
all $H_i$ pair $W$ with $Z$ by zero. Hence $M_i=H_i|_Z$ vanishes
on $\Delta_i$ by rank saturation and again depends linearly on $B_i$
modulo the span of the block forms.

**Completion in both cases $t\ge4$.** We have $e=0$. Even after
omitting two indices the remaining classes span. For the pencil
there are four directions, each repeated. For the net with repeats
at most one direction could disappear, and a line cannot contain
all but one; without repeats use the $t-2$ observation. Each
off-diagonal block of $M_i$, and each diagonal block modulo the
line of its $G_j$, depends linearly on $B_i$. It vanishes away from
the one or two indices involved because $M_i|_{\Delta_i}=0$.
Hence it vanishes identically. Thus $M_i$ is a multiple of $G_i$
and restoring the rank-three term gives (2).

For a net with $t=3$ we may further assume $q\le7$. To see this,
suppose $q\ge8$, so $r=3$. All directions repeat. Choose three
representatives starting with the physical one. Their compression
supports are pairwise independent; otherwise by transitivity on
unordered pairs their total dimension would be at most $3+2+2=7$.
On $U=\ker R_1$ of dimension $q-3\ge5$ the other two compressions
therefore each retain rank three, and their supports together span
$U^*$ since identity is available. A combination using both has
rank at least four as in the pencil argument. But $T_1$ kills $U$
by repetition, and the two remaining compressions are independent.
Thus the first nonzero full power on $U$ has nonzero compression
of rank at least three, although its index is at least three.
This contradicts the moment test of §2, as in [2697, §5][2697].

## 6. Repeated directions and completion

The following normalization will also be used when $h=1$. Let
$I$ be the indices in the physical projective class. In all
remaining cases $T_1$ kills $\ker R_1$ by either §2 or repetition.
Scale the $H_i$, $i\in I$, by $\eta_i\ne0$ so that $\eta_iB_i=B_1$,
$\eta_1=1$. They have identical pairings with $W$. Subtract the
common rank-$r$ Schur correction $F$ as in §3, eliminating a
complement of $\ker R_1$ in $W$; take zero for rank zero. It has
support $T_1(W)$ and is independent of the complement since the
kernel pairs to zero against all of $\mathcal H_{\mathbb C}$. We get
forms on $Z$ satisfying
$$
       M_i=\eta_i H_i-F=M_1+\sum_j a_{ij}G_j,\qquad
        \operatorname{rank}(M_i|_{\Delta_i})\le p:=3-r.              \tag{10}
$$
Indeed the eliminated rank was inside every deletion. The coefficient
differences are uniquely determined by the label rows, since
$C$ is injective by testing differences of two site weights.
The class stabilizer acts transitively on $I$ and preserves column
equality patterns: the normalized forms transform up to a common
scalar by uniqueness, and the $G_j$ are permuted.

An outside disagreement for rows $i,k$ is a column $j\notin\{i,k\}$
with $a_{ij}\ne a_{kj}$. If there are $l$ such columns, restriction
to $\Delta_{ik}$ gives
$$
             2l-2\lfloor e(l+2)/s\rfloor\le2p .                     \tag{11}
$$
If every column is constant off its diagonal, absorb these constants
into a common $A$, giving $M_i=A+c_iG_i$.

First finish $h\ge2$. Here $t=2$ or $3$, $m=|I|\ge3$; for $t=2$
we have $m\ge4,e\le2$, and for $t=3$ we have $e\le1$. If $r=3$,
(11) forces no outside disagreement, since $s\ge8$ and
$2(l+2)<8l$ for $l\ge1$. The common $A$ vanishes on each
$\Delta_i$ in $I$. With $a=\operatorname{rank}A$, its support
meets each $U_i$ there in dimension at least $\lceil a/2\rceil$.
These dimensions sum to at most $a+\delta(I)$ by the formal-sum
map. For $t=3$ we have $\delta(I)=0$, and for $t=2$ at most one.
The inequalities $3\lceil a/2\rceil\le a$ or
$4\lceil a/2\rceil\le a+1$ respectively force $a=0$. This gives (2).

The remaining rank is $r=2$, so $e=0$ and (11) gives at most one
outside disagreement per pair. No column outside $I$ varies among
its rows. Otherwise its orbit under the class stabilizer has size
at least $m$: the stabilizer has index $t$, and the full orbit
has size $s$. Each such column contributes at least $m-1$
disagreements, exceeding $\binom m2$ in total. Within $I$, if
any column varies off the diagonal then all do by transitivity.
This would cost at least $m(m-2)>\binom m2$ for $m\ge4$.
So for $m\ge4$ there is a common $A$ and
$m\lceil(a-1)/2\rceil\le a$ by (10) and independence. Thus $a\le1$
and (2) follows. The sole remaining case $m=3$ has $s=9$ and
$h=t=3$, and is excluded in [Appendix B](three-planes.md).

For $h=1$, [Appendix A](one-direction.md) proves (2) using (10)
and the moment bound. This exhausts all cases and proves the
theorem. $\square$

## Reproduction

Both appendices are part of the proof. Run **python3 -IB verify.py**
with assertions enabled and compare with [replay.txt](replay.txt).
The only finite pattern enumeration needed is in Appendix A:
the 203 partitions of six offsets. The verifier also checks auxiliary
dimension inequalities and the angular candidate list. No numerical
approximation, private result or unbounded computational search is
a premise. See [antecedents.sha256](antecedents.sha256) for the
public inputs.

[ep]: https://www.erdosproblems.com/132
[1930]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md
[2488]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md
[2496]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2506]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/defect-two-regular-twenty-five-gon-classification-2506/theorem.md
[2565]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/nineteen-site-two-defective-dimensions-2565/theorem.md
[2691]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/rational-defect-two-2691/theorem.md
[2697]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/rational-defect-three-2697/theorem.md
[2734]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/nine-distances-rank-six-2734/theorem.md
[2932]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/defect-three-odd-rank-2932/theorem.md
[2734t]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/nine-distances-rank-six-2734/triple.md
