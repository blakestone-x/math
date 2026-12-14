# A square-root rational-defect criterion for planar distance sets

Let $P$ consist of $n$ distinct points in the Euclidean plane, with
$d$ distinct positive distances. Denote their **squares** by the
label row $\lambda=(\lambda_j)_{j=1}^d$. Write
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_j\},\qquad
 s=\dim_{\mathbb Q}L,\qquad r=d-s .
$$
Thus $r$ counts rational linear relations among the squared distances
with no coefficient-sum condition. Let $R_k$ be the vertices of a
regular $k$-gon and $o$ its center.

**2947. Theorem.** Assume
$$
        n\ge10,\qquad n\ge2d,\qquad
        n>\max\{4r^2-2r+8,\ 18r+4\}.                               \tag{1}
$$
Then, up to similarity, $P$ is one of the following, with $p$
an odd prime:

| Configuration | Defect |
|---|---:|
| $R_p$, or $R_p$ with one vertex removed | $0$ |
| $R_p\cup\{o\}$ | $1$ |
| $R_{p^2}$, or $R_{p^2}$ with one vertex removed | $(p-1)/2$ |

Conversely these families have $d=\lfloor n/2\rfloor$ and the
indicated defects at $n\ge10$. The third inequality in (1) is a
sufficient condition for the classification, not an asserted optimum.
In all the listed configurations **every** distance is rare: it occurs
on at most $n$ unordered pairs.

In particular for $n\ge59$ the simpler condition
$$
                         r\le\frac{\sqrt{n+1}-1}{2}                 \tag{2}
$$
suffices when $n\ge2d$. For $r\le3$ this follows directly from
$n\ge59$; for $r\ge4$ use $n\ge4r(r+1)$. For prime squares with one
vertex removed, (2) is equality. Thus extending a prime-only
classification to this scale would miss an infinite family.

**Consequences for [Erdős–Pach #132][ep].** Any failure at $n\ge59$
requires $r>(\sqrt{n+1}-1)/2$. Indeed the diameter is rare, by
[2488, §4][2488], so failure forces $\binom n2\ge1+(d-1)(n+1)$,
i.e. $n\ge2d$. More strongly, for $n\ge59$ failure requires
$n\le\max(4r^2-2r+8,18r+4)$. This is not an unrestricted solution.

**Background.** The moment and field lemmas of [2496, §§1–2][2496]
are used below. Its classification in part 3 is asymptotic for
$r\le n^{19/224-\epsilon}$. The same layer argument with
[2732, Theorem B][2732] already reaches $r\le c n^{1/8}$ for an
implicit sufficiently small $c>0$: [2496] gives a convex layer
of size at least $(n-2r^2-4)/(r+1)$, enough for the $C_0d^{7/8}$
threshold, and two occupied radii would give more than $n/2$
distances for large $n$. The one-circle completion there then applies.
The present proof instead uses sparsity of fourth-power decompositions,
not the convex inverse theorem, and gives finite bounds. Compare
[2506][2506], [2691][2691], [2697][2697] for fixed-defect arguments,
the [three-index analysis of 2734][2734t] for interpolation, and
[2932][2932] for the rational compression kernel method.
For distinct arithmetic hypotheses see Nozaki on
[distance ratios](https://arxiv.org/abs/0912.2387) and
[labels modulo a prime ideal](https://arxiv.org/abs/2203.04492).
No such hypothesis or prior algebraicity is assumed. Literature
check: December 14, 2026. No priority claim.

## 1. Dimensions and conjugate planes

Use the rational vector spaces
$$
 V=\operatorname{span}_{\mathbb Q}(P-P),\quad
 \mathcal H=\mathbf1^\perp\subset\mathbb Q^n,\quad
 W=\{w\in\mathcal H:\ \sum_a w_a p_a=0\},
 \quad v=\dim V,\quad q=\dim W=n-1-v .
$$
Polarization gives $V\cdot V\subset L$; pairing with a real basis
gives $v\le2s$. The moment lemma [2496, part 1][2496] gives
$q\le r(r+1)+1$, even $q=0$ at $r=0$. In particular
$$
  v\ge n-r(r+1)-2>3r^2-3r+6,\qquad
  e:=2s-v\ge0,\qquad s>2e .                                        \tag{3}
$$
Indeed $2e\le4s-2n+2r(r+1)+4$; use $3s\le3n/2-3r$ and (1).
We also have $s\ge v/2>2r$.

The sites cannot lie on a union of two lines. In fact $M\ge2$ sites
on one line have rational affine dimension at most $d-M+2$.
Translate the leftmost to zero. Their $M-1$ positive coordinates
are distances. Subtracting the smallest of those coordinates from
any larger one gives either a smaller coordinate or one of at most
$d-M+1$ additional lengths. Induction proves the bound. It also
holds for $M=1$. Partitioning a two-line set into its two parts
would now give $v\le2d-n+5\le5$, including the one vector joining
the parts. A single line is impossible since $d<n-1$.

As $v>3s/2$, after a similarity we have $L=K$ a real number field
of degree $s$ by [2496, §2][2496]. Translate one site to zero.
In a basis of two independent site differences, the physical metric
is a positive definite binary quadratic form over $K$. The site
coordinates lie in $K^2$ by solving with the Gram matrix of this
basis. We do **not** require every embedding to be real.

Extend scalars as needed. The bilinear forms used over $\mathbb C$
are symmetric, not Hermitian. For a label row $f$, let $C(f)$ be
the restriction in both slots to $\mathcal H$ of the symmetric
zero-diagonal matrix with entry $f_j$ on a pair of label $j$.
Write $\mathcal F$ for the rational space of label rows obtained
by applying a rational-linear functional to $\lambda$. It has
dimension $s$. If $f\in\mathcal F$, then $C(f)$ kills $W$:
for rational $w\in W$ and $u\in\mathcal H$ apply the functional to
$$
              -2\Big(\sum_a w_a p_a\Big)\cdot
                  \Big(\sum_b u_b p_b\Big)=0 .
$$
Thus the action $T(f)=C(f)|_{W\times\mathcal H}$ and compression
$R(f)=C(f)|_{W\times W}$ are defined on the label quotient
$\mathcal B=\mathbb Q^d/\mathcal F$ of dimension $r$. The row
$-\mathbf1$ supplies the dot product for both actions, i.e. the
inclusion $W\to\mathcal H^*$ and its restriction to $W$.

Use the $s$ embeddings of $K$ in a normal closure, indexed by
$i=1,\ldots,s$, with $1$ physical. Set
$$
 f_i=\sigma_i(\lambda),\quad G_i=C(f_i),\quad H_i=C(f_i^{\circ2}),
 \quad B_i=[f_i^{\circ2}]\in\mathcal B_{\mathbb C},\quad
 h=\dim\langle B_1,\ldots,B_s\rangle\le r ,                         \tag{4}
$$
where powers are entrywise. The rows $f_i$ form a basis of
$\mathcal F_{\mathbb C}$, by the embedding matrix of a power
basis of $K$. All Galois statements can be made over algebraic
numbers before extension to $\mathbb C$; in particular we transfer
ranks, not positivity.

Identify site evaluations modulo constants with $\mathcal H^*$.
The **support** of a form is its image in the covectors.
Let $Y=\operatorname{ann} W\subset\mathcal H_{\mathbb C}^*$.
The two centered coordinate evaluations at embedding $i$ span
a plane $U_i\subset Y$. Each $G_i$ is a nonsingular form in those
two covectors, by polarization. We use the formal sum map
$$
       \Pi:\bigoplus_{i=1}^s U_i\longrightarrow Y,\qquad
                        (u_i)\longmapsto\sum_i u_i .
$$
This map is onto: resolve the two $K$-coordinate lists in a rational
basis of $K$ and then apply the invertible embedding matrix. The
rational coordinate lists cut out $W$ on $\mathcal H$, as required.
The kernel has dimension $e$. Write $\Delta_i=\operatorname{ann}U_i$
in $\mathcal H_{\mathbb C}$, called deletion of block $i$.

**Averaging rule.** For a subspace $F$ of the formal sum let
$\delta_F(I)$ denote the dimension supported on an index set $I$,
i.e. the dimension of $F$ intersected with that partial sum.
For sets $I$ of size $l$ covering each index with the same multiplicity,
the average of $\delta_F(I)$ is at most $l\dim F/s$. Choose $\dim F$
scalar coordinate projections giving an injection on $F$, and count
the chosen coordinates in each $I$. In particular this gives a
pointwise bound on any Galois orbit of sets if $F$ is invariant.
Applying it to $\ker\Pi$ shows any two planes are independent by (3).

## 2. Fourth powers and the strengthened dimension budget

Let $\mathcal P_j$ be the space of polynomial evaluations on the
physical sites of degree at most $j$, including constants.
In physical orthonormal coordinates $x,y$ put $\rho=x^2+y^2$,
$$
 b=\dim\mathcal P_2-3,\qquad
 g=\dim(\mathcal P_2+\langle x\rho,y\rho\rangle)-\dim\mathcal P_2 .
$$
We have $2\le b\le3$: interpolate on five sites by products of
lines if no three sites are collinear; otherwise take three sites
on a line and two off it, interpolating first on the line and
then adjusting by its equation times affine functions.

For each $i$ let $V_i$ be the space of linear, quadratic and two
radial cubic evaluations modulo constants in those coordinates
under embedding $i$. To define the radial cubics over $K$ use
each of the two linear coordinates times their metric norm form.
This gives the same space physically as using $x\rho,y\rho$ and
is unaffected by translating the origin. We have
$$
  U_i\subset V_i,\quad \dim V_i=2+b+g\le7,\quad
  \operatorname{supp} H_i\subset V_i,\quad
  \operatorname{rank}(H_i|_{\Delta_i})=b\le3 .                     \tag{5}
$$
Here are the details as in [2506, §5][2506]. Expand the fourth
power of distance physically. On a weight $w$ of zero sum and
zero first moment the quadratic form is
$$
       2(\operatorname{tr} M_w)^2+4\operatorname{tr}(M_w^2),
           \qquad M_w=\sum_a w_a p_a p_a^{\mathsf T} .
$$
This has rank $b$, by positivity over the reals, with radical
annihilating $\mathcal P_2$. On that radical the full output
modulo constants is
$$
                   -4 p_a\cdot\sum_t w_t p_t |p_t|^2 .              \tag{6}
$$
The expansion gives the support containment in (5) and we transfer
by conjugation. Moreover for all complex scalars $c$,
$$
              \operatorname{rank}(H_1-cG_1)\ge b+2g .              \tag{7}
$$
Indeed $G_1$ kills the deletion, so eliminate the nonsingular
$b$-block of $H_1$ there; (6) gives a zero block paired with
rank $g$ to the complementary variables, costing $2g$ further ranks.

We show that the full budget for the forthcoming sparsity argument is
$$
             s>2(e+6h-D)\ \ge\ 2(e+3h),
 \qquad D=\dim\sum_i\operatorname{supp} R(B_i).                       \tag{8}
$$
The supports here lie in $W^*$. We have $D\le3h$ by (5),
since $W\subset\Delta_i$ and it suffices to sum over a basis
among the $B_i$. The common kernel $N$ of those compressions
has dimension $q-D$ and is rationally defined by Galois invariance.

In fact every $T(B_i)$ kills $N$. For rational $w\in N$, (6) applies
since on $W$ the physical fourth-power form is positive semidefinite
with radical annihilating $\mathcal P_2$. The centered entries of
$T(B_1)w$ have rational rank at most $h$: their conjugates span
at most $h$ dimensions by (4). For a vector over a number field
the rank of its entries equals the dimension of the span of its
conjugates by the embedding matrix. But any nonzero real linear
projection of the sites has rational affine dimension at least
$v-s=s-e>r\ge h$. Indeed the kernel line section in $V$ embeds
into $L$ by pairing with any nonzero member of that section;
centering does not change the span of entries versus their
differences. Thus (6) is zero. Conjugate on a rational basis of $N$.

There are at most $t=r-h$ independent full power actions on $N$.
Consequently
$$
                    q-D\le t(t+1)+1 ,
             \quad\text{and } q-D=0 \text{ if }t=0.                \tag{9}
$$
We recall why the proof of [2496, §1][2496] applies to this
subspace. Use its real part and filter by annihilating polynomial
evaluations below degree $l$. A pivot is an index $j$ whose full
action of the entrywise $j$th power of $\lambda$ on $N$ is
independent of the preceding ones. For a filtered weight $w$ at
degree $l$, a nonzero moment $\sum w_a z_a^u\bar z_a^{l-u}$ in
$z=x+\mathrm i y$ forces every pivot $l/2<j\le l$ with
$j\ge\max(u,l-u)$. Indeed pair the full action against the weight
$w_a|z_a|^{2(l-j)}$, of zero sum. All earlier powers give zero,
and the $j$th pairing up to sign is a sum of squared absolute
moments with positive binomial coefficients for all the allowed
exponents, by [2496, (3)][2496]. Thus jumps occur only at pivots.
At the $k$th pivot the jump is at most $2k$ if $l<2k$ by counting
monomials. If $l>2k$, a moment with both exponents at least $k$
would force all $k+1$ pivots $l-k,\ldots,l$, so again at most
$2k$ dimensions remain. A bonus of one at $l=2k$ requires the
middle moment, forcing the first $k$ pivots to be $k+1,\ldots,2k$;
it occurs at most once. Interpolation terminates the filtration,
proving (9).

To see (8), use $e-D=2s-n+1+q-D$ and $s\le n/2-r$. If $h<r$,
$$
 s-2(e+6h-D)\ \ge\
                 n/2+3r-4-12h-2(r-h)(r-h+1).
$$
It suffices that $n>24h+4(r-h)(r-h+1)+8-6r$; the right side is
convex in $h$ and on $0\le h\le r-1$ its endpoint values are
$4r^2-2r+8$ and $18r-8$. For $h=r$ the exact zero in (9)
instead gives $s-2(e+6h-D)\ge n/2-9r-2$. Both are positive by (1).

## 3. Sparse column correction

Let $\mathcal C=\operatorname{span}\{B_i\}$. Choose $h$ of the $B_i$
as a basis, and choose a linear lift $L_0:\mathcal C\to\mathbb C^d$
taking those basis elements to the corresponding $f_i^{\circ2}$.
Then
$$
                f_i^{\circ2}=L_0(B_i)+\sum_j a_{ij} f_j.            \tag{10}
$$
We prove there is a **canonical** linear lift $L_*$ for which
every column of residual coefficients has at most two nonzero
entries outside its diagonal. In this step the initial choice
of basis is arbitrary.

Take $S$ to be the sum of the spaces $V_i$ at those basis
indices. It contains the supports of all the forms $C(L_0(B_i))$
and has dimension at most $7h$. Its projection to $W^*$ contains
the supports of all the compressions $R(B_i)$, so
$$
            F=\Pi^{-1}(S\cap Y),\qquad
            \dim F\le e+7h-D .
$$
Write $d_F(I)=\delta_F(I)$ for its supported dimension. This is
supermodular: the supported spaces for two sets sum into that for
their union and intersect in that for their intersection.

Choose a set $J$ maximizing $d_F(J)-|J|$. This maximum is at least
$h$ because $F$ contains both coordinates of every basis block.
We will remove the **entire** blocks in $J$, not just one pivot
coordinate from each. On the remaining indices define
$$
          d_0(K)=d_F(K\cup J)-d_F(J) \le |K| .
$$
This is increasing in the weak sense, supermodular and zero at the
empty set. It is precisely the dimension of relations among the
block variables of $K$ after quotienting covectors by $S$ and by
all the planes in $J$. Indeed a relation on $K$ can be corrected
on $J$ to lie in $F$, uniquely modulo the relations supported on $J$.

There is a subset $B$ of the remaining indices with
$$
      d_0(K)\le |K\cap B|\quad\text{for all }K,\qquad
                       |B|=d_0(J^c).
$$
Start with all remaining indices and minimize $B$ under the
inequalities. Every index of $B$ lies in a tight set, or its
removal would preserve all inequalities by integrality.
Unions of tight sets are tight by supermodularity. A tight set
containing $B$ gives $|B|\le d_0(J^c)$, and the reverse inequality
is required. In particular
$$
                  |J|+|B|\le e+6h-D<s/2.                          \tag{11}
$$

For each row $i$ in (10) put
$I_i=\{j\notin J\cup\{i\}:a_{ij}\ne0\}$. Restrict the form identity to the
annihilator of $S$, all $U_j$ for $j\in J$, and $U_i$. The rank of
$H_i$ there is at most three by (5). On the other side only the
blocks indexed by $I_i$ remain. Their formal sum has rank $2|I_i|$,
and the total loss on restriction is at most twice
$$
                  d_0\big(I_i\cup(\{i\}\setminus J)\big).
$$
Indeed the kernel on formal covectors from $I_i$ is generated by
relations allowing also the variables of $i$ to be set to zero,
hence has dimension at most this number. In general projecting the
variables of a nonsingular form through a map of kernel dimension
$z$ loses at most $2z$ ranks, by projecting its two tensor factors.

It follows, using integrality, that
$$
              |I_i\setminus B|\le1+\mathbf1_{\{i\in B\}} .
$$
Outside $J\cup B$ there are more than $s/2$ columns and fewer than
$3s/2$ nonzero off-diagonal entries in total. One such column
therefore has at most two.

Equivalently for that column $j$ there is a linear functional on
$\mathcal C$ matching $a_{ij}$ except possibly on the diagonal
and at two further rows. (With the current lift, take zero.)
This property does not depend on the lift, as changing it adds
a linear functional in each column. By transitivity it holds for
every column. Such a functional is **unique**: a nonzero functional
is nonzero on at least $s/h$ indices when $h>0$, by averaging over
translates of a basis among the $B_i$. Each translate must contain
at least one nonzero value, and each index occurs equally often.
By (8), $s/h>6$, whereas two candidates differ on at most five rows.
At $h=0$ uniqueness is automatic.

Add these column functionals times their $f_j$ to $L_0$, obtaining
$L_*$. By uniqueness the lift is Galois equivariant: its conjugates
have the same property. All the constructions can be made over the
normal closure, since the linear matching systems there have a
unique solution in their allowed class. The residual exception
pattern is therefore transitive, with the same count $u\le2$ per
row and per column off the diagonal. Put $A_i=C(L_*(B_i))$, so
$$
 H_i=A_i+c_iG_i+\sum_{j\in E_i}d_{ij}G_j,\qquad
       |E_i|=u,\quad i\notin E_i,\quad d_{ij}\ne0 .                 \tag{12}
$$
The forms $A_i$ have common rank $a$ and the sum of their supports
has dimension at most $ah$, by using a basis of $\mathcal C$.

## 4. The only possible large residual is a partition into triples

We aim to show $b+2g\le4$. Suppose instead
$$
                                b+2g\ge5 .                         \tag{13}
$$
Then $a+2u\ge5$ by (7) and (12). Let $S_*=\sum_i\operatorname{supp} A_i$,
$F_*=\Pi^{-1}(S_*\cap Y)$, and $T_i=\{i\}\cup E_i$.
The notation $T_i$ here is for index sets, not an action on weights.
We have $\dim F_*\le e+ah$. Project the variables supporting $A_i$
and the extra blocks in (12) modulo $U_i$. On these formal variables
the kernel has dimension at most $\delta_{F_*}(T_i)$: a vector in
the extra blocks must combine with a covector in $\operatorname{supp}
A_i$ to land in $U_i$, giving a vector supported on $T_i$ mapping
into $S_*\cap Y$. This is an injection since the covector is
determined by those formal entries. Hence
$$
     a+2u-2\delta_{F_*}(T_i)\le
                    \operatorname{rank}(H_i|_{\Delta_i})\le3 .
$$
The averaging rule gives
$$
                     s(a+2u-3)\le2(1+u)(e+ah).                     \tag{14}
$$
At $u=0,a\ge5$ or $u=1,a\ge3$, (14) contradicts $s>2(e+3h)$,
already at the smallest $a$ and then by the slopes. At $u=2$,
$a\ge2$, use $(a+1)(e+3h)\ge3(e+ah)$ to get the same contradiction.

Thus $u=2,a=1$, so $h\ge1$, $n\ge23$, and $s>6h$. Now
$$
                      \dim F_*\le e+h<s/2 .
$$
As $F_*$ is invariant, by averaging there is no relation in $F_*$
supported on just one or two blocks. Each triple $T_i$ supports
a nonzero relation in $F_*$ by the deletion bound above, and every
such relation uses all three blocks.

We prove that the triples are disjoint or identical. The list
$(T_i)$ is transitive and each index lies in three triples counted
with multiplicity. All distinct triples have the same multiplicity,
so it is three or one. In the first case the desired partition holds.
Otherwise we have a simple three-regular triple system.

In a connected component with $M$ vertices there are then $M$
triples. Start with one and add triples meeting the preceding union
and containing a new vertex until the component is covered.
The chosen relations are independent by their new blocks.
At least $(M-1)/2$ have been chosen. Only for odd $M$ with
equality could this be fewer than $M/2$. In that case each triple
after the first added two new vertices. Any $k\ge2$ of the chosen
triples have at least $k+2$ vertices that occur just once among
them: there are at most $k-1$ repeat incidences beyond the first
ones, hence at most $2(k-1)$ incidences at multiply used vertices.
A linear combination using all $k$ cannot be supported on a triple.
So a relation from any additional triple is independent of the chosen
ones, and such a triple exists. Thus each component contributes at
least $M/2$ dimensions on disjoint supports. This contradicts
$\dim F_*<s/2$ and proves the partition assertion.

## 5. Why a triple cannot occur

Let the physical triple be $\{1,j,k\}$. By (7), (12) and (13)
the form $H_1-c_1G_1$ has rank exactly five. Its five formal
variables, the support line of $A_1$ and the two planes $U_j,U_k$,
are therefore independent and span its support. Furthermore
$b+2g=5$ with $2\le b\le3$, so $b=3,g=1$.
By (5) this gives $U_j+U_k\subset V_1$, and more generally
$$
                    U_1+U_j+U_k\subset V_i
                           \quad(i=1,j,k).                          \tag{15}
$$
Indeed (12) at every index of this triple has both other indices
as exceptions and the same rank conclusion follows by conjugation.

For any centered coordinate basis $X,Y'$ of $U_j$ there are at least two independent
binary quadratic combinations of $X,Y'$ represented by physical
polynomials of degree at most three on the sites. To see this,
the three homogeneous quadratics span, modulo $U_j$ and constants,
the support of $H_j|_{\Delta_j}$ by expansion and rank $b=3$.
By (12) this support is contained in the image of
$\operatorname{supp} A_j+U_1+U_k$ modulo $U_j$. By (15), at most
the one dimension from $A_j$ can lie outside $V_1$. Killing this
possible obstruction proves the assertion.

Since $g=1$, there is a real cubic $C$ vanishing on the sites in
physical orthonormal coordinates, with leading form $L_1\rho$ for
a nonzero real homogeneous linear form $L_1$. Choose a real linear
form $L_2$ independent of $L_1$. Every member of $V_1$ has a
polynomial representative of degree at most three, whose degree-three
part is a multiple of $L_2\rho$, by subtracting multiples of $C$.
Throughout we use the elementary fact that coprime plane polynomials
of degrees $a',b'$ have at most $a'b'$ distinct common sites:
in sufficiently high total degree the sum of the spaces of
multiples has codimension $a'b'$ by counting monomials and
subtracting the multiples of their product. Distinct finite sites
admit independent interpolation in sufficiently high degree by
products of lines.

### Irreducible cubic

Suppose $C$ is irreducible over $\mathbb C$. Every polynomial of
degree at most six vanishing on the sites is divisible by $C$,
since $n>18$. Neither nonzero coordinate nor any nonzero linear
combination of the coordinates from $U_j$ can have an affine
representative, by independence of $U_1,U_j$.

If a cubic representative with nonzero cubic part occurs in $U_j$,
choose such an $X$ and eliminate the cubic part from $Y'$. Then
$Y'$ has degree two. Any binary quadratic in $X,Y'$ with nonzero
$X^2$ coefficient has leading form proportional to $(L_2\rho)^2$,
not divisible by $L_1\rho$. Thus the two independent combinations
representable in degree at most three must span $XY',(Y')^2$.
But the leading form of $(Y')^2$ cannot be divisible by $L_1\rho$
either: that product has three distinct complex linear factors,
which cannot all divide a nonzero quadratic.

Otherwise $X,Y'$ have independent quadratic leading parts $X_2,Y_2$.
For each of the three projective roots of $L_1\rho$ the pair
$(X_2,Y_2)$ must annihilate both independent binary quadratics
above, by comparing degree-four parts. Two distinct nonzero
projective pairs would impose two independent conditions on
binary quadratics. Hence all these pairs lie in a common line
through zero, allowing also the zero pair. Some nonzero linear
combination of $X_2,Y_2$ therefore vanishes at all three projective
roots, impossible.

### Reducible cubic

A real cubic reducible over $\mathbb C$ has a real line factor.
Its leading direction is $L_1$, and the other factor has leading
part proportional to $\rho$. At most $d+1$ sites lie on the line
by counting from its extreme site. Thus at least $n-d-1\ge10$
sites lie on a genuine circle, not just a point or an empty conic.
The line and circle through the respective site lists can be taken
over algebraic numbers whenever two line sites or three circle
sites are available, by the normalized coordinates over $K$.
The circle equation in those coordinates is a nonzero multiple of
the norm form plus affine terms. Under every embedding, the same
site indices lie on the corresponding nonsingular conic, still of
this form. In fact one can normalize the norm coefficient to one,
solve for the affine terms on three sites and conjugate; neither
the determinant nor the squared radius after completing the square
becomes zero.

On the physical circle take a Laurent parameter $z$ such that
coordinates are affine combinations of $z,z^{-1}$, and use one
$z'$ on the $j$th conic. Such parameters exist over $\mathbb C$:
translate the center and take the two linear factors of the
nonsingular binary norm, scaled so their product is one there.
Any evaluation from $V_1$ on the circle has orders between $-2$
and $2$, since the norm is affine there. By (15), $z',1/z'$ are
therefore represented by Laurent polynomials in $z$ of those
orders on the circle sites. Their product is one identically:
after clearing the denominator the degree is at most eight, with
at least ten distinct roots of the difference from one. Hence
$z'=\alpha z^\nu$ for $1\le |\nu|\le2$ and $\alpha\ne0$; the parameter
cannot be constant. Conversely $z$ is a Laurent polynomial of orders
between $-2$ and $2$ in $z'$ there, again by (15). Composing gives
identity by the same root count, so $|\nu|=1$. Consequently the
restrictions of $U_1,U_j$ modulo constants on these circle sites
coincide. The same holds for $U_k$ in the triple, and by conjugation
for every triple, since site indices are fixed. Thus the restriction
rank of $Y$ modulo constants on the circle is at most $2s/3$.

If at most nine sites lie off the circle, this implies
$v\le2s/3+9$. But $v-2s/3=4s/3-e>5s/6+3h>9$,
using $s>6h$, $h\ge1$ and the divisibility of $s$ by three
in this case. If at least ten sites lie off the circle, they are
on the line. An affine parameter there and one on its conjugate
line are polynomial functions of each other of degree at most
three, by (15). Composing gives identity at ten distinct parameters,
hence polynomial identity. Both parameters are therefore affine
in each other. The rank on those sites modulo constants is at most
$s/3$ by the same within-triple argument. Combining the two sets
costs at most one further dimension for the difference of constants,
so $v\le s+1$, contradicting $v>3s/2$.

This eliminates the last triple possibility and proves $b+2g\le4$.

## 6. Circular completion and the exact orders

The two-line exclusion and $b+2g\le4$ imply that at least $n-1$
sites are on a circle, as in [2506, §5][2506]. For $b=2$ there is
a real quadratic relation irreducible over the reals and a cubic
relation with leading part $\rho$ times a linear form. Since $n>6$,
the quadratic divides the cubic by the intersection bound (a
common nonreal factor brings its conjugate). Its leading form
must be proportional to $\rho$. For $b=3$, both $x\rho$ and
$y\rho$ reduce to degree at most two on the sites. The resulting
two real cubic relations have a common real factor, since $n>9$.
Its leading form divides both $x\rho,y\rho$, and so is proportional
to $\rho$. The remaining lines have independent leading parts,
hence meet in just one point.

Take **all** $M\ge n-1$ sites on this circle, scaled to unit radius,
with angles $A$ measured in turns. By the difference count of
[2496, §4][2496],
$$
                 M\le k=|A-A|\le2d+1<3M/2 .
$$
Indeed each length permits at most two directed angular differences.
For $z=a-b$ the sets $A-a,A-b$ in $A-A$ overlap in more than $M/2$
elements. Thus more than half the $x\in A$ have $x-z\in A$.
Two differences have a common such $x$, proving $A-A$ a subgroup.
Hence the sites lie on a regular $k$-gon and **all**
$\lfloor k/2\rfloor$ chord lengths occur. Here
$2d-1\le k\le2d+1$. In particular $d\ge5$: by (3) $d=s+r>3r$
for $r\ge2$, while $r=1$ gives $n\ge23$ and $q\le3$;
at $r=0$ use $n-1=v\le2d$.

For a primitive $k$th root $\zeta$, the squared chords
$2-\zeta^j-\zeta^{-j}$ span the real cyclotomic subfield over
$\mathbb Q$. Their sum over $1\le j<k$ is $2k$, so the span
contains $1$ and all the traces $\zeta^j+\zeta^{-j}$. These span
the subfield by averaging powers with their conjugates. Its
dimension is $\varphi(k)/2$ by cyclotomic irreducibility. Thus
$k=2d$ is impossible: the chords exhaust the palette and would
give $s=\varphi(k)/2\le d/2$ whereas $s>2r$.

We give the off-circle test explicitly to cover also the even
boundary $n=2d$ and incomplete odd polygons. Suppose there is one
site off the circle. It sees at least $\lceil M/2\rceil\ge d$
different distances if noncentral, by circle intersection. There
is at most one nonchord distance, so at least $d-1>2$ of these
distances must be chords. Two circle sites must be equidistant
from it since $M>d$. Their perpendicular bisector is a symmetry
axis of the full $k$-gon. As $k$ is odd the axis contains a vertex
of that polygon, not necessarily occupied. Rotate it to $1$, so
the off-circle site has signed real coordinate $t$ with
$t\ne0,\pm1$. Put $z_i=\zeta^i+\zeta^{-i}$. A match to a chord
requires
$$
                     z_j=t z_i+1-t^2 .
$$
Two distinct matches imply $t\in\mathbb Q(\zeta)$ by subtraction.
Apply the field automorphism $\sigma:\zeta\mapsto\zeta^2$ and use
$\sigma(z_i)=z_i^2-2$. Every matched $z_i$ satisfies
$$
              (t X+1-t^2)^2-2=\sigma(t)(X^2-2)+1-\sigma(t)^2 .
$$
The linear coefficient of the difference is $2t(1-t^2)\ne0$,
so at most two distinct values can match, a contradiction.
This is the calculation of [2654, §5][2654], with no diameter
comparison needed here.

Thus an extra site must be the center, adding a new distance as
$6\nmid k$. It does not increase the squared rank since $1$ is
in the chord span. With center, $k=2d-1$, so $M=n-1=k$; without
center, $k=2d+1$, with at most one vertex missing. In either case
$s=\varphi(k)/2$.

If $k$ is prime the first two rows of the theorem follow.
If composite, let $p$ be its least prime divisor and write $k=pm$.
Counting multiples of $p$ gives
$$
                  p\le m\le k-\varphi(k)\le 2r+1 .
$$
With center this upper bound improves to $2r-1$, contrary to
$k=n-1>4r^2-2r+7$. Without center $k\ge n>4r^2-2r+8$.
If $p\nmid m$, then $\varphi(k)\le(p-1)(m-1)$, so
$p+m\le2r+2$ and $k\le(r+1)^2$, impossible. If $p\mid m$ and
$m>p$, oddness gives $m\ge3p$, hence $k\le(2r+1)^2/3$, again
impossible. We are left with $k=p^2$, giving $r=(p-1)/2$.

Conversely each positive chord length occurs $k$ times on a full
odd polygon, and $k-2$ times after one deletion, so all persist.
An added center in the prime case supplies $k$ pairs of the new
length. These counts and the cyclotomic dimension formula give
all the asserted converse statements. $\square$

## Checks

The proof does not rely on computation. With assertions enabled,
run **python3 -IB verify.py** and compare with [replay.txt](replay.txt).
The diagnostics test the dimension budgets, the marked-block
argument, the triple incidence bound and the polygon alternatives.
Repository inputs and comparisons are pinned in
[antecedents.sha256](antecedents.sha256).

[ep]: https://www.erdosproblems.com/132
[2488]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md
[2496]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2506]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/defect-two-regular-twenty-five-gon-classification-2506/theorem.md
[2654]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/wei-cycle-two-spare-distances-2654/theorem.md
[2691]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/rational-defect-two-2691/theorem.md
[2697]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/rational-defect-three-2697/theorem.md
[2732]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/seven-eighths-convex-inverse-2732/theorem.md
[2932]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/defect-three-odd-rank-2932/theorem.md
[2734t]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/nine-distances-rank-six-2734/triple.md
