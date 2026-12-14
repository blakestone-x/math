# Defect two at the even boundary: Schur interpolation

Let $n$ distinct points in the plane realize $d$ distinct positive
distances. Suppose the rational span of their **squares** has dimension
$s=d-2$.

**Theorem.** If $s\ge11$, then
$$
                            n\le 2d-1 .
$$

The hypothesis concerns two independent rational linear relations,
with no constraint on their coefficient sums. The order threshold here
is explicit. The rank bound cannot simply be lowered to ten: a regular
25-gon has $d=12,s=10$. This is not a claim that $2d-1$ is attained at
every rank, nor a resolution of the unrestricted rare-distance question.

By [2506][b] the only case left is $n=2d=2s+4$, since the regular
25-gon is outside the present range. We use its embedding method
(following [2499][c], [2502][d]) and [2496][a]. Two new cases are the
residual rank-two comparison with an exceptional permutation, and an
invertible three-dimensional block where the scalar parameter need
not have bounded degree. We treat both explicitly.

## 1. Original sites and the embedding blocks

No line contains $d$ of the sites. Otherwise take $d$ collinear sites
and choose scalar coordinates with left endpoint zero. Their $d-1$
positive coordinates are all but one of the entire distance list; call
the other length $w$, and call the least positive coordinate $\delta$.
Subtracting $\delta$ from any larger coordinate gives a positive
distance and hence another coordinate or $w$. Iteration decreases
strictly until it reaches $\delta$ or $w$. Thus all coordinates lie
in $\mathbb Q\delta+\mathbb Qw$ and all their squared lengths in
the span of $\delta^2,\delta w,w^2$. This would give at most four
dimensions for the whole palette, impossible. In particular there
is no cover by two lines.

Use the notation of [2506 §§1–3][b]. In detail, let $V$ be the rational
span of the site differences, $H=\mathbf1^\perp$ over $\mathbb Q$,
and $T:H\to V$ the onto map $Tw=\sum_j w_jp_j$ for sites $p_j$.
Put $W=\ker T$, $q=\dim W$, $v=\dim V$ and $e=2s-v$. By [2496][a]
$$
        3\le q\le7,\qquad e=q-3\le4,\qquad v\ge2s-4>3s/2.
$$
Hence after a similarity the squared labels $\ell_j$ span a real
number field $K$ of degree $s$. Use coordinates in an independent
pair of site differences, giving $V\subset K^2$ and a nonsingular
physical metric matrix $J$ over $K$ by polarization. Write
$$
 C(x)=-\tfrac12\sum_j x_j A_j\big|_{H\times H},\qquad
 G_i=C(f_i),\quad R_i=C(h_i),\quad
 f_i=\sigma_i(\ell),\quad h_i=\sigma_i(\ell^{\circ2}),
$$
as symmetric bilinear forms and their label rows. Here $A_j$ is
the adjacency of label $\ell_j$, $\circ2$ squares entries, and
$\sigma_i$ are the $s$ embeddings of $K$ into its normal closure in
$\mathbb C$, the first the physical embedding. Put $J_0=C(\mathbf1)$,
half the ordinary dot product on $H$.

After complexifying, the embedding coordinates identify $H_{\mathbb C}/W_{\mathbb C}$ with a codimension-$e$ subspace $E$ of the direct sum
of $s$ two-dimensional blocks. Each $G_i$ is the pullback of the
metric $\sigma_i(J)$ on block $i$ only. The rows $f_i$ form a basis
for a space $\mathcal F$ defined over the rationals, by the invertible
Vandermonde matrix of a primitive element. On $\Delta_i$, the preimage
of block $i$ being zero, one has
$$
                       \operatorname{rank}(R_i|_{\Delta_i})\le3.    \tag{1}
$$
As in [2506 §1][b], these assertions use only polarization and
separability, then the rank-three fourth-power identity on the physical
zero-first-moment space and conjugation of its vanishing minors. They
do not use a smaller bound on $e$.

Our target is, for some real $a$,
$$
                       \operatorname{rank}(R_1-aG_1)\le4 .         \tag{2}
$$

**Projection bound.** For a sum of $k$ different nonzero weighted
blocks $G_i$, restricted by setting $b$ other blocks to zero, the rank
is at least
$$
                  2k-2\left\lfloor e(k+b)/s\right\rfloor.         \tag{3}
$$
Indeed the $e$ equations of $E$ can be written by applying the
embeddings to a rational system of trace equations
$\operatorname{Tr}_{K/\mathbb Q}(ux+vy)=0$, since the trace pairing is
nondegenerate. Their matrix has in each block the two columns of
embedded coefficients. Choose a basis of $e$ columns. Every Galois
translate is again a basis: conjugation acts on coefficients and
permutes the blocks transitively. Averaging over translates gives
$e(s-k-b)/s$ basis columns on the unused blocks. Hence these blocks
have column rank at least the ceiling of that number, and can absorb
that many conditions when projecting to the $k$ tested blocks with
the $b$ blocks zero. Thus projection loses at most
$\lfloor e(k+b)/s\rfloor$ dimensions. Restriction costs at most twice
the codimension in rank, and pullback from the projected image preserves
rank, proving (3).

If $h_1\in\mathcal F$, expand $R_1=\sum c_jG_j$ via the unique row
expansion and let $k$ count nonzero coefficients away from block one.
Use (3) with $b=1$ and (1). For $k=3$, the lost dimensions number at
most $\lfloor16/11\rfloor=1$, so rank is at least four. The lower
bound is nondecreasing with $k$ because $e<s$. Thus $k\le2$.
Taking $a=c_1$ proves (2); the coefficient is real by uniqueness and
complex conjugation.

## 2. The normalized rows

Suppose $h_1\notin\mathcal F$. Since $J_0$ is nondegenerate on $W$
and all $G_j$ annihilate $W$, the all-ones row is outside $\mathcal F$.
Complete it by a rational row $u$ modulo $\mathcal F$. Write
$$
                   h_1=\alpha\mathbf1+\beta u+\sum_j d_j f_j.
$$
Here $\alpha,\beta\in K$ by the rational quotient coordinates and
they are not both zero. If $\beta\ne0$, set
$\tau=\alpha/\beta$, $\tau_i=\sigma_i(\tau)$ and
$\gamma_i=\sigma_i(\beta)$, so
$$
          R_i/\gamma_i=B_i+\sum_j c_{ij}G_j,\qquad
          B_i=C(u)+\tau_iJ_0.                                    \tag{4}
$$
If $\beta=0$, use instead $\gamma_i=\sigma_i(\alpha)$ and
$B_i=J_0$ in (4). All $c_{ij}$ are determined at the label-row
level, hence transform by simultaneous permutation of the two indices
under Galois automorphisms. Write $r=\operatorname{rank}(B_1|_W)$;
by (1), $r\le3$. For $\beta=0$ we have $q=r=3$.

Set $t=[\mathbb Q(\tau):\mathbb Q]$ and
$P_*=\{i:\tau_i=\tau\}$ if $\beta\ne0$; for $\beta=0$ take $t=1$
and all indices. In either case $m=|P_*|=s/t$. Every orbit of the
subgroup fixing the parameter has size **at least** $m$ on the
embedding indices. Indeed the subgroup has index $t$, and each
point stabilizer in it has size at most that of a point stabilizer
in the original transitive group, whose index is $s$.

When $r<q$, $\beta\ne0$ and $t\le\lfloor q/(q-r)\rfloor\le4$ by
the rational characteristic polynomial of $C(u)|_W$ relative to
$J_0|_W$, with $-\tau$ an eigenvalue of multiplicity at least $q-r$.
The radical $W_0$ of $B_1|_W$ annihilates $B_1$ on **all** of $H$
and has dimension at most two. To recall why [2506 §3][b] applies:
a basis of $W_0$ over the reals can be taken with entries in
$\mathbb Q(\tau)$. Its members have zero quadratic moments by (1)'s
physical fourth-power identity. Thus (4) gives a centered linear
evaluation with entries in $\mathbb Q(\tau)$ for the covector
$B_1(w,-)$ on $H$. A nonzero such evaluation would imply $v\le s+t$
by projection onto a line, contrary to $v\ge2s-4>s+4$. Consequently
all centered label matrices act as scalars on $W_0$, with the squared
and fourth powers acting as zero. At the first nonzero power $l\ge3$
the weighted moment argument there leaves only the two conjugate pure
moments, jointly injective. When $q=r$ set $W_0=0$.

The complete list of cases under (4) is therefore
$$
\begin{array}{c|c|c|c}
 q & e & r & t\\ \hline
 3&0&1&1\\
 3&0&2&\le3\\
 3&0&3&\text{not bounded here}\\
 4&1&2&\le2\\
 4&1&3&\le4\\
 5&2&3&\le2
\end{array}
$$
where always $t\mid s$. The third row includes the special
$\beta=0$ convention. We first compare rows over a common parameter,
then treat the two exceptional mechanisms.

## 3. Common-parameter comparisons

Choose $Y$ in $W_{\mathbb C}$ complementary to the complexified
radical, so $B_1|_Y$ is nonsingular of rank $r$. For $i,k\in P_*$
distinct, restrict (4) at $i,k$ to $\Delta_i\cap\Delta_k$ and
eliminate $Y$. By (1) both residual ranks are at most $3-r$; the
corrections coincide since the rows at $Y$ coincide. Thus
$$
  \operatorname{rank}\left(
   \sum_{j\notin\{i,k\}}(c_{ij}-c_{kj})G_j
        \Big|_{\Delta_i\cap\Delta_k}\right)\le2(3-r).             \tag{5}
$$
For $r=3$ no column can disagree: (3) with $b=2,e\le2$ gives
positive rank for every positive number of disagreements (start with
$k'=1$, then use monotonicity). For $r=2$ at most one column can
disagree by (3) with $b=2,e\le1$ at $k'=2$. For $r=1,e=0$ at most
two can disagree.

For now take $r=3,m\ge e+3$ or $r=2$ (then $m\ge4$, and $m\ge6$
if $e=1$). In the $r=2$ case, a column with nonconstant entries on
$P_*$ off the diagonal has an orbit of at least $m$ such columns.
Each contributes at least $m-2$ disagreements among pairs of rows
off its diagonal. But $m(m-2)>\binom m2$, contradicting (5).
Thus for either rank each column has a constant off-diagonal value
$b_j$ among the rows in $P_*$.

The form $B'=B_1+\sum b_j G_j$ agrees with $R_i/\gamma_i$ on each
$\Delta_i$ for $i\in P_*$, and it annihilates $W_0$ on the whole
space. Eliminating $Y$ gives a residual form on $E$ whose rank is
at most $3-r$ after any of these single-block deletions. Choose
a basis of $E$ by solving its equations with $e$ pivot coordinates:
each basis vector uses the common pivot blocks and at most one other.
If $r=3$, any two such vectors avoid a common deletion index in
$P_*$ because $m>e+2$. Hence their residual pairing is zero. For
$r=2$ the residual rank is at most one globally: if some diagonal
entry is nonzero, use that coordinate as a pivot. The pivot and
any two basis vectors use at most $e+3<m$ blocks, so the rank-one
test on a deletion gives a zero Schur entry for the two coordinates.
If all diagonal entries are zero, any two vectors lie together in
a deletion, forcing their cross entry to be zero.

This gives rank at most three for $B'$, and (2) follows with
$a=\gamma_1(c_{11}-b_1)$, real by conjugation fixing the physical
embedding and $P_*$. In the row $q=4,e=1,r=3$, one more possibility
is $m=3$ (then $s=12,t=4$). The same argument works by choosing the
single equation pivot in a block **outside** $P_*$, possible because
every block has a nonzero trace coefficient. Now any two basis
vectors use at most two indices inside $P_*$. The row $q=5,e=2,r=3$
always has $m\ge6$.

## 4. The exceptional permutation ($q=3,r=1$)

Here $t=1$ and $E$ is the full block space. If all columns are
constant off their diagonals, form $B'$ as above. Its residual after
eliminating the one-dimensional $Y$ has rank at most two after deleting
any block. Every minor of size three uses at most six blocks in its
rows and columns, hence survives some deletion, so the bound is global
and (2) follows.

Otherwise every column is nonconstant off its diagonal by transitivity.
Among the $s-1$ values in a column, all but one must agree. If not,
the number of unequal pairs in that column is at least $2(s-3)$:
the number of equal pairs is maximized by class sizes $s-3,2$ under
a cap $s-3$, by transferring entries to larger classes up to that cap.
Transitivity preserves the class sizes, so the total would exceed
$2\binom s2$, contrary to (5). The map sending a column to its unique
exceptional row commutes with the transitive action, so is onto and
bijective. Write $\pi(i)$ for the column with exception at row $i$.
This is a permutation with no fixed point.

Let $b_j$ be the majority value in column $j$, and let $S$ be the
residual form on the full block space after eliminating $Y$ in
$B_1+\sum_j b_jG_j$, discarding the common radical $W_0$ in $W$.
Write $\widehat i$ for deletion of block $i$; denote the ambient
metric on block $j$ again by $G_j$. Since changing coefficients of the
$G_j$ does not affect the Schur correction, the residual forms
$$
             S_i=(S+\eta_i G_{\pi(i)})|_{\widehat i},
             \qquad \eta_i=c_{i,\pi(i)}-b_{\pi(i)}\ne0 ,
$$
all have rank at most two by (1).

If $k\notin\{i,\pi(i),\pi^{-1}(i)\}$, restrict $S_i,S_k$ to
the common deletion of $i,k$. Their difference has rank four,
supported precisely on blocks $\pi(i),\pi(k)$. Its column space
lies in the sum of their column spaces, which has dimension at most
four. Equality forces both restricted column spaces to be supported
on these two blocks.

To pass back to the whole single deletion, for a desired entry of
$S_i$ let its row block be $j\ne\pi(i)$ and its column block $l$;
both differ from $i$. Choose $k$ outside
$$
               \{i,\pi(i),\pi^{-1}(i),j,l,\pi^{-1}(j)\}.
$$
This is possible since $s\ge11$. The entry survives deleting $k$,
and $j$ is neither of the two target blocks, so the entry vanishes.
Thus $S_i$ is supported only on $\pi(i)$ by symmetry. For any row
and column blocks $j,l$ of $S$, choose $i$ outside
$\{j,l,\pi^{-1}(j)\}$. The corresponding entry agrees with that
of $S_i$ and is zero. Hence $S=0$.

In particular the **undeleted** form $R_1/\gamma_1-
(c_{11}-b_1)G_1$ has rank at most $1+2=3$: after the same Schur
elimination only the exceptional block remains. The coefficient
$a=\gamma_1(c_{11}-b_1)$ is real by uniqueness of the majority
value under complex conjugation. This proves (2).

## 5. Invertible-block interpolation ($q=r=3$)

Only $m<3$ is left, so $t\ge6$ and $\beta\ne0$. Use the
$J_0$-orthogonal complement of $W_{\mathbb C}$ to lift the block
space; the restriction of $J_0$ to $W_{\mathbb C}$ is nonsingular.
Here $e=0$. In this splitting write the pencil as
$$
  C(u)+zJ_0=
   \begin{pmatrix}
      A(z)& F\\ F^\top& B(z)
   \end{pmatrix},
$$
with the first block on $W$, so $F$ is constant and $A,B$ have
degree at most one. Every $A(\tau_i)$ is invertible by conjugation
from $A(\tau)$. Consider the polynomial matrix
$$
                   N(z)=\det A(z)\, B(z)-F^\top
                         \operatorname{adj}(A(z)) F .
$$
The determinant has degree at most three and each adjugate entry
at most two, so **every** entry, including those on a diagonal block,
has degree at most four.

At $z=\tau_i$ the Schur complement of $A(z)$ in (4) vanishes on
the deletion of block $i$, by (1) and $r=3$. Hence for $j\ne k$
the $j,k$ cross block of $N(\tau_i)$ vanishes whenever $i$ avoids
both $j,k$. For block $j$ alone the diagonal block of $N(\tau_i)$
is a scalar multiple of its metric $\sigma_j(J)$ whenever $i\ne j$.
Test this latter condition by fixed linear functionals killing that
metric; these tests are polynomials of the same degree bound.

There are at least five distinct values $\tau_i$ in each test.
If $t\ge7$, avoiding two indices removes at most two values.
If $t=6$, then $m=2$ since $s\ge11$ and $s=6m$ with $m<3$.
Each value occurs twice, so avoiding two indices removes at most one.
Thus all cross blocks vanish identically, and each diagonal block is
identically proportional to its metric. In particular at $\tau$ the
Schur complement for $R_1$ is supported only on block one by (1)
and is proportional there to the block metric. Subtracting the
corresponding multiple of $G_1$ makes the complement zero, proving
(2). This scalar is real: conjugation preserves the orthogonal
splitting and the physical block, and both physical forms are real.

## 6. Finishing on the circle

The physical argument of [2506 §5][b] now applies without a change
of rank threshold. It needs no two-line cover, at least two sites
off any line, $n>9$, and (2), all proved above. In brief, the number
of independent quadratics modulo affine evaluations plus twice the
number of independent circular cubics modulo quadratics is at most
four. With a conic this forces a common circle, and without a conic
the two circular cubic equations give a circle with at most one site
off it.

At least $2d-1$ sites on a circle have at most $2d+1$ directed
angular differences including zero. This is less than $3/2$ times
their count. Thus by the translate-overlap argument of [2506 §6][b]
the difference set is a cyclic subgroup of order
$2d-1\le k\le2d+1$. All $\lfloor k/2\rfloor$ positive chords occur,
of squared rank $\varphi(k)/2$ by the cyclotomic span calculation
there. If $k=2d$, the rank of the full palette would be at most
$d/2<d-2$. For $k=2d\pm1$, prime order gives chord rank at least
$d-1$, too high. Composite order would require
$\varphi(k)\ge k-5$: for $k=2d+1$ all labels are chords, while
for $k=2d-1$ at most one label is not a chord. But the least prime
divisor $p$ gives $\varphi(k)\le k-k/p$ with
$k/p\ge\sqrt k\ge5$. Equality $k=25$ is possible in this last
comparison when $s=11$, $d=13$, $k=2d-1$. We must check it.

Here the circle already contains all 25 vertices of a regular 25-gon,
and there is one additional site. A central point adds the radius,
whose square lies in the chord span by [2506 §6][b], keeping the
rank at ten. A noncentral point would need at least thirteen distinct
distances to the 25 vertices, hence exactly thirteen. At least one
vertex pair is equidistant, so the line through the center and this
point is a reflection axis of the polygon. Scaling the circle to
radius one, rotating the axis through a vertex, write the extra
site as $(x,0)$, $x\ne0$, and set $u_j=\cos(2\pi j/25)$,
$0\le j\le12$. The thirteen squared distances are
$1+x^2-2x u_j$, all distinct. Exactly twelve are squared chords.
Taking any two of those twelve and subtracting shows $x$ is in
$\mathbb Q(\zeta+\zeta^{-1})$ with $\zeta=e^{2\pi i/25}$, since
both chords and both cosines belong to that field and the two cosines
are different. This also puts the thirteenth square in the same
degree-ten field, impossible. If $k>25$ then $k/p>5$ immediately.
This completes the proof. $\square$

The proof is analytic. Run **python3 -IB verify.py** with assertions
enabled and compare [replay.txt](replay.txt) for supplementary checks.

[a]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[b]: https://github.com/blakestone-x/math/blob/37a1fcb264abda6f3c616ba1799e3dea8c762e18/Erdos-132-convex-lattice/defect-two-regular-twenty-five-gon-classification-2506/theorem.md
[c]: https://github.com/blakestone-x/math/blob/aae2328998d5fb9aa6284e7233068786dcbbb440/Erdos-132-convex-lattice/seven-field-block-obstruction-2499/theorem.md
[d]: https://github.com/blakestone-x/math/blob/4396ba4af2b45b015263dcf4e2f53837fe5ee51f/Erdos-132-convex-lattice/nineteen-site-seven-block-defect-exclusion-2502/theorem.md
