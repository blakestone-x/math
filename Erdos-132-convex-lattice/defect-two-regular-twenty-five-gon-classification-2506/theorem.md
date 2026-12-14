# Defect two at the odd polygon bound: the regular 25-gon

Let $S$ consist of $n$ distinct planar sites realizing $d$ distinct
positive distances. Let $s$ be the rational dimension of the span of
their **squares**.

**Theorem.** Among sets with $d-s=2$ and $s\ge7$, the bound
$$
                         n\le2d+1
$$
holds, with equality precisely for the vertices of a regular 25-gon
up to similarity. In this case $(n,d,s)=(25,12,10)$.

This is a classification under a rational rank condition. In particular
it does not classify all planar sets with $n\ge2d+1$, or prove the
unrestricted rare-distance conjecture.

**Method and credits.** We use the kernel and field bounds of [2496][a]. The
embedding-block, fourth-moment and Schur argument is adapted from
[2499][b], which treats a full degree-seven coordinate space at nineteen
sites. The deficient-image comparisons also build on [2502][d].
Compare [2503][c] for the bound $n\le2d+2$ at $s\ge4$.
Here we give the details allowing nonprime degrees, including the
exceptional four conjugate eigenvalues, and prove the circle completion.
No case classification at nineteen sites is assumed.

## 1. The physical forms and their conjugates

Suppose $n\ge2d+1=2s+5$. A line contains at most $d+1$ sites.
In fact the sites cannot lie in two lines: otherwise one line has
$d+1$ sites and there is a site off that line. These $d+1$ sites
are an arithmetic progression. Indeed, translating their leftmost
coordinate to zero, their positive coordinates exhaust the distances,
and subtraction of the least positive one from any larger one stays
in the list. Thus all distances are integral multiples of the step.
The off-line site's distances to adjacent progression vertices differ
by strictly less than the step, so are equal for all the vertices,
impossible. In particular the sites are not collinear.

Denote the squared labels by $\ell_1,\ldots,\ell_d$, with rational
span $L$. Put $V=\operatorname{span}_{\mathbb Q}(S-S)$ of dimension
$v$, $H=\mathbf1^\perp$ over $\mathbb Q$, and $W=\ker T$ of dimension
$q$ for $T:H\to V$, $Tw=\sum_a w_a p_a$ with $p_a$ the sites.
This map is onto. By [2496 §§1–2][a],
$$
 4\le q=n-1-v\le7,\qquad 0\le e=2s-v\le q-4\le3 .
$$
Indeed $v\le2s$ by polarization, and the affine-kernel bound at defect
two is seven. Since $v\ge2s-3>3s/2$, after a similarity $L$ is a
field $K$ of degree $s$ inside the reals. Express vectors in a basis
of two real-independent site differences: their dot products give an
invertible Gram matrix $J$ over $K$, and hence $V\subset K^2$ by
solving with $J$. The physical dot product is given by $J$ in this
basis. Real moments below use orthonormal coordinates.

For a label row $u$ let $C(u)$ be the symmetric bilinear form
$$
 C(u)(w,w')=-\tfrac12 w^\top\Big(\sum_j u_j A_j\Big)w'
$$
on $H$ or its scalar extensions, with $A_j$ the zero-diagonal
adjacency at squared label $\ell_j$. Thus $C(\mathbf1)$ is half the
usual dot product on $H$. For the $s$ embeddings $\sigma_i$ of $K$
into its normal closure in $\mathbb C$, starting with the physical
embedding, put
$$
 f_i=\sigma_i(\ell),\quad h_i=\sigma_i(\ell^{\circ2}),\qquad
 G_i=C(f_i),\quad R_i=C(h_i)
$$
where the square is entrywise. These are bilinear, not Hermitian.
The rows $f_i$ are independent and span a space $\mathcal F$
defined over $\mathbb Q$: the labels' rational coefficient matrix
in a power basis has rank $s$, and the embedding matrix of the basis
is an invertible Vandermonde by separability.

By the same scalar extension, $H_{\mathbb C}/W_{\mathbb C}$ identifies
via $T$ with a codimension-$e$ subspace $E$ of
$\bigoplus_{j=1}^s\mathbb C^2$. Here and below, the individual
embeddings on rational input are extended **linearly**. The physical
identity $G_1(w,w')=(Tw)^\top J(Tw')$ and its conjugates show that
$G_j$ on $H_{\mathbb C}$ is the pullback of $\sigma_j(J)$ on block $j$.
Write $\Delta_j$ for the preimage of the zero $j$th block.
One has
$$
                   \operatorname{rank}(R_j|_{\Delta_j})\le3.       \tag{1}
$$
Indeed on the real physical zero-first-moment space in $H_{\mathbb R}$
(the real part of $\Delta_1$) expansion gives
$$
 -2 R_1(w,w)=2(\operatorname{tr} M_w)^2+4\operatorname{tr}(M_w^2),
       \qquad M_w=\sum_a w_a p_a p_a^\top.                         \tag{2}
$$
The rank bound follows and passes to the other embeddings by conjugating
a kernel basis and the vanishing minors in the normal closure. Positivity
is used only at the physical embedding.

Our goal is to find a real $a$ with
$$
                     \operatorname{rank}(R_1-aG_1)\le4.            \tag{3}
$$

## 2. If the squared row lies in the embedding span

Suppose $h_1\in\mathcal F$. Expand $R_1=\sum_j c_jG_j$ using the
unique label-row expansion. Then $c_1$ is real by complex conjugation.
Let $J_*$ consist of the $k$ nonphysical block indices with $c_j\ne0$.
On the physical-zero slice the diagonal form on these $k$ blocks has
rank $2k$ before restriction. The slice projects onto a subspace of
codimension at most $e$, so (1) gives $2k-2e\le3$: restricting a form
to codimension $b$ loses at most $2b$ ranks by deleting rows and
columns. In particular $k\le4$.

For precision, take $e$ rational equations defining $V\subset K^2$.
They are of the form $\operatorname{Tr}_{K/\mathbb Q}(ax+by)=0$,
since the trace pairing is nondegenerate (pair a nonzero element with
its inverse) and has the right dimension. On $E$ their columns on
block $j$ therefore have entries $\sigma_j(a),\sigma_j(b)$ from the
respective rows. Let $I$ be the inactive indices outside
$\{1\}\cup J_*$, and let $r_I$ be the dimension of the span of their
equation columns in $\mathbb C^e$. Projection onto $J_*$ with block
one set to zero loses at most $e-r_I$ dimensions: the inactive blocks
can supply any correction in that column span.

For $k=4$ or $3$ the set $I$ is nonempty. If $e>0$ each block supplies
at least one nonzero column. Thus $k=4$ is impossible, since the loss
is at most two dimensions and rank at least four would remain.
For $k=3$, the same contradiction holds if the loss is at most one.
The only remaining possibility would have $e=3$ and $r_I=1$.
By Galois transitivity all blocks then have one-dimensional column
span. The blocks yielding each fixed line form classes of equal size,
because equality of lines is preserved under the transitive action.
There are at least three classes since the full equation rank is three.
Yet the $s-4>s/3$ inactive blocks would give a single class. This is
impossible, so $k\le2$, proving (3) with $a=c_1$.

## 3. A common scalar action

Suppose instead that $h_1\notin\mathcal F$. The all-ones row is
outside $\mathcal F$ because its form is nonsingular on $W$ whereas
all $G_j$ annihilate $W$. Complete with a rational row $u$ so that
$\mathcal F,\mathbf1,u$ span the label space. Write
$$
                   h_1=\alpha\mathbf1+\beta u+\sum_j d_j f_j .
$$
The quotient defining $\alpha,\beta$ has rational coordinates, so
$\alpha,\beta\in K$. If $\beta=0$ then $\alpha\ne0$ contradicts (1)
on $W$ of dimension at least four. Define $\tau=\alpha/\beta$,
$\tau_i=\sigma_i(\tau)$, $\beta_i=\sigma_i(\beta)$, and write
$$
  R_i/\beta_i=B_i+\sum_j c_{ij}G_j,\qquad B_i=C(u)+\tau_i C(\mathbf1).
                                                                    \tag{4}
$$
These are identities induced from **label rows**, so their coefficients
satisfy $\gamma(c_{ij})=c_{\gamma i,\gamma j}$ for every automorphism
of the normal closure, by uniqueness.

Set $r=\operatorname{rank}(B_1|_W)$, using real spans, and $W_0$
its radical. By (1), $r\le3$. The number $-\tau$ is an eigenvalue
of the rational operator representing $C(u)|_W$ relative to
$C(\mathbf1)|_W$, with eigenspace $W_0$ of dimension $q-r$. Its
algebraic degree $t$ thus satisfies
$$
             t=[\mathbb Q(\tau):\mathbb Q]\le \lfloor q/(q-r)\rfloor .
$$
The radical has a real basis with entries in $\mathbb Q(\tau)$.
For a member $w$ of this basis, (2) gives $M_w=0$.
The vector representing $B_1(w,-)$ by the ordinary dot product on
$H$ belongs to $\mathbb Q(\tau)^n$, and by (4) it is also a centered
linear evaluation on the physical points: in the expansion of
$\sum_b w_b |x-p_b|^4$ only a constant and a linear part remain.
If nonzero, taking differences of its entries maps $V$ by a nonzero
linear projection into $\mathbb Q(\tau)$. The kernel in $V$ has
rational dimension at most $s$ by dotting with a nonzero member of
the kernel line section, unless it is zero already. This is impossible:
$v>s+t$, since for $q=4$ one has $e=0,t\le4$, and for $q\ge5$
one has $e\le3,t\le2$, with $s\ge7$.
Consequently $B_1(W_0,H)=0$, not merely $B_1(W_0,W)=0$.

It follows that on $W_0$ every centered label matrix acts by scalars
times the inclusion into $H_{\mathbb R}$: in the label basis of (4)
only the all-ones term acts nontrivially. Both the squared and fourth
power matrices vanish after centering on $W_0$. To see that
$\dim W_0\le2$, use [2499 §3][b] or the following argument. Let $D_l$
have entries $|p_i-p_j|^{2l}$ and let $l$ be the least positive index
with nonzero centered scalar action there, which exists by Vandermonde
on the nonzero labels. Then $l\ge3$. In complex planar coordinates
$z_a$, let $M_{ab}'=\sum_j w_j z_j^a\bar z_j^b$. Expansion by increasing
powers gives vanishing of all moments of degrees below $l$ and joint
injectivity at degree $l$: if moments below $j$ vanish then
$$
 (-1)^j w^\top D_j w=\sum_{a+b=j}\binom ja^2 |M_{ab}'|^2.
$$
At $j=l-1$ weight the first site additionally by its squared radius.
The paired value is zero since $D_{l-1}w$ is constant and
$\sum_j w_j |z_j|^2=0$. Expansion leaves, up to sign,
$$
    \sum_{\substack{a+b=l\\a,b\ge1}}
                 \binom{l-1}a\binom{l-1}b |M_{ab}'|^2=0 ,
$$
since surviving terms have degree $l$ at each site. Only the two
conjugate pure moments remain. Hence $q-r\le2$, as required.

Thus only the following rows need be considered in this branch:

| $q$ | $e$ | $r$ | possible upper bound on $t$ |
|---|---|---|---|
| 4 | 0 | 2 | 2 |
| 4 | 0 | 3 | 4 |
| 5 | 0 or 1 | 3 | 2 |

## 4. Comparing embeddings over the eigenvalue field

Let $P_*=\{i:\tau_i=\tau\}$, of size $m=s/t$ by extension of field
embeddings. Its elements form a transitive set for the group fixing
$\mathbb Q(\tau)$ in the normal closure. On these rows $B_i=B_1$.
Choose $Y\subset W_{\mathbb C}$ complementary to the complexified
radical $W_0$, so $B_1|_Y$ is nonsingular of rank $r$.

For distinct $i,k\in P_*$ restrict both sides of (4) for those two
rows to $\Delta_i\cap\Delta_k$. Each left side has rank at most three.
Its rows and columns at $Y$ agree with those of the other form,
since the $G_j$ all annihilate $W$. Eliminate the common invertible
block on $Y$ by a Schur complement. Both remaining forms have rank at
most $3-r$; their difference suffers no Schur correction. Thus
$$
 \operatorname{rank}\left(
      \sum_{j\notin\{i,k\}} (c_{ij}-c_{kj})G_j
                     \Big|_{\Delta_i\cap\Delta_k}\right)\le 2(3-r).
                                                                    \tag{5}
$$
For $e=0$ the left side is twice the number of disagreements among the indicated
columns. For $e=1$ one has $r=3$, so no disagreement is possible
either. Indeed the projection onto any proper subset of the $s-2$
surviving blocks is onto even with $i,k$ fixed zero, by the trace
equation's nonzero component on every unused block. And if all $s-2$
blocks contribute, restricting to one hyperplane leaves rank at least
$2(s-2)-2>0$.

If $r=3$ this proves that for each column $j$, the values $c_{ij}$
with $i\in P_*,\,i\ne j$ are constant, denoted $b_j$. There is at
least one such row since $s\ge7$ and $t\le4$. If $r=2$, we have
$e=0,t\le2,m\ge4$. Each pair of rows then disagrees off those two
indices in at most one column. If any column in $P_*$ had nonconstant
off-diagonal values, transitivity and (4) would force all $m$ of
them to do so. Each contributes at least $m-2$ unequal pairs among
its $m-1$ entries. This exceeds the total allowance since
$m(m-2)>\binom m2$. Columns outside $P_*$ exist only when $t=2$:
the quadratic field is normal, and its other embedding also has a
single orbit of $m$ extensions under the group fixing that field.
Thus nonconstancy there would force at least $m(m-1)$ disagreements.
This also fails. Hence we have $b_j$ in all cases.

Put
$$
                          B'=B_1+\sum_j b_j G_j .
$$
On every $\Delta_i$ for $i\in P_*$ this agrees with $R_i/\beta_i$.
It annihilates $W_0$ on the full domain. Eliminate $Y$ once in $B'$.
The residual form on $E$ has rank at most $3-r$ after imposing any
one block zero at an index in $P_*$. Indeed the same Schur operation
restricts to each such subspace since $Y$ is in all of them.

* If $r=2$, then $E$ is the full block space. Its residual form has
  rank at most one globally. If every diagonal entry in a block-coordinate
  basis is zero, then any two indices have zero cross entry by the
  same rank bound on a deletion avoiding them. Otherwise pivot at a
  nonzero diagonal entry: any two coordinates and this pivot use at
  most three blocks, so a deletion among the $m\ge4$ tests shows the
  Schur entry for the two coordinates vanishes.
* If $r=3,e=0,m\ge3$, every pair of block coordinates is seen together
  in some deletion, so the residual form is zero. If $r=3,e=1$, then
  $t\le2$ and $m\ge4$. Choose a pivot coordinate with nonzero coefficient
  in the equation of $E$. Use the basis which sets one nonpivot coordinate
  to one, all other nonpivot coordinates to zero and solves for the
  pivot. Two such vectors use at most three blocks between them and so
  are seen together in a deletion. Again the residual form is zero.

These cases give $\operatorname{rank} B'\le3$. From (4),
$R_1-\beta_1(c_{11}-b_1)G_1=\beta_1 B'$, proving (3). The coefficient
is real since complex conjugation fixes $\tau$, preserves $P_*$ and
fixes index one.

**The exceptional two-row comparison.** The only remaining case is
$r=3,e=0,m=2$, so $q=4,s=8,t=4$. We cannot infer agreement of a
mixed block simply from two deletions. Instead, the rational operator
on $W$ from §3 has four distinct conjugate eigenvalues, and its four
eigenlines span $W_{\mathbb C}$. At each eigenline the corresponding
$B_i$ annihilates that line against the whole $H_{\mathbb C}$, by
conjugating the conclusion for $W_0$ in §3. This is legitimate since
it was shown on a basis defined over $\mathbb Q(\tau)$.

Use the $C(\mathbf1)$-orthogonal complement of $W_{\mathbb C}$ as
the lift of the full block space. There are no cross terms between
$W_{\mathbb C}$ and this lift for $C(u)$: on each eigenline, subtract
the corresponding multiple of $C(\mathbf1)$ from $B_i$. Thus this is
true also for all forms (4), so the Schur correction from the $W$
part is **zero** here. Their restrictions to $W_{\mathbb C}$ all have
rank three by conjugacy. From (1) each row's form therefore vanishes
on the lifted blocks outside its own index.

Fix a pair of distinct block indices $j,k$. Among the indices $i$
outside the pair there are at least two with distinct $\tau_i$,
since all four values occur twice. Therefore
$C(u)+\tau_i C(\mathbf1)$ vanishes on the cross term of blocks $j,k$
for two distinct scalars, forcing both cross terms separately zero.
Similarly on block $j$ alone, two choices of $i\ne j$ force $C(u)$
and $C(\mathbf1)$ there each to be proportional to $G_j$, by (4).
In particular $R_1$ is supported on $W$ and block one only, and can
be made zero on block one by subtracting a multiple of $G_1$. This
multiple is real since conjugation preserves the orthogonal splitting
and the physical block, and both forms are real. This proves (3) in
the exceptional case too.

## 5. From rank four to a circle

Use orthonormal coordinates $(x,y)$ and the space $\mathcal P_j$
of evaluations on $S$ of real polynomials of degree at most $j$.
Write
$$
 b=\dim\mathcal P_2-3,\qquad
 g=\dim\big(\mathcal P_2+\operatorname{span}
      \{x(x^2+y^2),y(x^2+y^2)\}\big)-\dim\mathcal P_2 .
$$
We have $2\le b\le3$: any five sites with no three collinear admit
independent quadratic interpolation by products of two lines through
the nontargets. If some line has at least three sites, take three
there and two off it (a line has at most $d+1$ sites); interpolate
the first three, then adjust the other two by multiples of the line
equation by affine polynomials.

As in [2499 §5][b],
$$
                           b+2g\le\operatorname{rank}(R_1-aG_1).
$$
In fact on $\mathcal P_1^\perp$ the form has rank $b$ with radical
$\mathcal P_2^\perp$ by (2). This radical pairs with all of $H_{\mathbb R}$
with rank $g$: after ignoring a constant, the fourth-power expansion
against such a weight $w$ leaves just
$-4(x,y)\cdot\sum_j w_j p_j |p_j|^2$ up to the factor $-1/2$, and
the centered coordinates are independent. Eliminating the nonsingular
$b$-part leaves these pairings unchanged, and a zero block paired
to a complement by an invertible $g$-square submatrix contributes
at least $2g$ to rank.

If $b=2$, there is a nonzero quadratic equation on the sites,
necessarily irreducible over $\mathbb R$ by the two-line exclusion.
Also $g\le1$, giving a cubic equation with leading form
$(ux+vy)(x^2+y^2)$ for some real $u,v$ not both zero.
The quadratic must divide this cubic, so its leading form is proportional
to $x^2+y^2$ and all sites lie on a circle.

If $b=3$, then $g=0$ gives two cubic equations with leading forms
$x(x^2+y^2)$ and $y(x^2+y^2)$. They have a nonconstant common real
factor. Its leading form divides $x^2+y^2$, irreducible over the reals,
so the factor is a circle equation after normalization. The remaining
linear factors have independent leading terms and meet at just one
point. Hence at least $n-1$ sites lie on the circle (in particular
its real locus cannot be empty or a singleton).

For both divisibility claims: two coprime real equations of degrees $i,j$
cannot both vanish on all $n>ij$ sites. Otherwise at degree
$N=n-1$ with $N\ge i+j$ their polynomial multiples within that bound
have sum of codimension
$$
 \binom{N+2}2-\binom{N-i+2}2-\binom{N-j+2}2+\binom{N-i-j+2}2=ij,
$$
since their intersection consists of multiples of their product.
But products of $n-1$ lines interpolate all $n$ sites independently.
Here $n\ge19>9$.

## 6. The order and the possible extra site

Let $A$ be the angles in turns of **all** sites on this circle and
$M=|A|\ge n-1\ge2d$. Each positive chord gives at most two directed
differences, so
$$
             M\le k=|A-A|\le2d+1<3M/2.
$$
For $z=a-b\in A-A$, the translates $A-a,A-b\subset A-A$ have
intersection of size at least $2M-k>M/2$. Equivalently more than half
the elements $x\in A$ have $x-z\in A$. Given $z,w\in A-A$, a common
such $x$ gives $z-w\in A-A$. Thus $A-A$ is a subgroup, and $A$ lies
in a translate of the cyclic group of order $k$. All $\lfloor k/2\rfloor=d$
positive polygon chord lengths occur, exhausting the palette.

After dividing by the squared radius, the squared chords belong to
$\mathbb Q(\zeta+\zeta^{-1})$ for a primitive $k$th root $\zeta$,
so $s\le\varphi(k)/2$ by cyclotomic irreducibility and conjugation.
In fact equality holds: the sum of $2-\zeta^j-\zeta^{-j}$ over
$j=1,\ldots,k-1$ is $2k$, giving the constant in the span. The
$\zeta^j+\zeta^{-j}$ then lie in the span, and span the real subfield
by averaging the power basis with its conjugate.

For even $k=2d$ this gives $s\le d/2<d-2$. For odd $k=2d+1$
we have $\varphi(k)=k-5$, so $k$ is composite. Its least prime
divisor $p$ satisfies $k/p\le5$ by excluding the multiples of $p$.
Since $p\le k/p$ and $k\ge19$, this forces $p=k/p=5$. Hence $k=25$,
$d=12$ and $s=10$.

Scale the circle to radius one. An extra site cannot be the center,
since a unit chord would require a sixth of a turn. If all 25 polygon
vertices are present, any noncentral extra site would need at least
thirteen distances to them, impossible. If only 24 are present, an
extra site is necessary and each of the twelve distances occurs twice
from it. Reflection in its line through the center therefore preserves
the 24 vertices: it exchanges each equidistant pair. This reflection
preserves the full polygon since it sends one vertex to another, and
so fixes the missing vertex. Put that vertex at $(1,0)$ and write the
extra site as $(x,0)$, $x\ne0$.

Writing $u_j=\cos(2\pi j/25)$ for $1\le j\le12$, the two lists
$$
                (1+x^2-2x u_j)_j,\qquad (2-2u_j)_j
$$
are equal as multisets since the first gives all twelve squared
distances and the second all twelve squared chords. Variance gives
$x^2=1$ as the $u_j$ are not constant; their sum $-1/2$ then gives
$x=1$ by the means. This is the missing vertex itself, not an extra
site off the circle. Thus the regular 25-gon is forced. Conversely it
has twelve positive chord lengths with squared span of dimension ten
by the calculation above, proving equality. $\square$

The argument is analytic. Run **python3 -IB verify.py** and compare
[replay.txt](replay.txt) for supplementary checks.

[a]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[b]: https://github.com/blakestone-x/math/blob/aae2328998d5fb9aa6284e7233068786dcbbb440/Erdos-132-convex-lattice/seven-field-block-obstruction-2499/theorem.md
[c]: https://github.com/blakestone-x/math/blob/69100d0576a0ec0202f9c5dcc01fb41259c61936/Erdos-132-convex-lattice/two-rational-relations-planar-distance-bound-2503/theorem.md
[d]: https://github.com/blakestone-x/math/blob/4396ba4af2b45b015263dcf4e2f53837fe5ee51f/Erdos-132-convex-lattice/nineteen-site-seven-block-defect-exclusion-2502/theorem.md
