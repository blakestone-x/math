# Ten planar distances of squared rank at least seven, and odd rank at defect three

Let $S=\{p_1,\ldots,p_n\}$ be distinct points in the Euclidean plane.
Write $\lambda=(\lambda_1,\ldots,\lambda_d)$ for the list of distinct
positive **squared** distances and put
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_i\},\qquad
 s=\dim_{\mathbb Q}L,\qquad
 V=\operatorname{span}_{\mathbb Q}(S-S),\qquad v=\dim_{\mathbb Q}V .
$$
The defect $d-s$ counts all independent rational linear relations,
without a coefficient-sum constraint. A distance is rare if it occurs
on at most $n$ unordered pairs.

**2932. Theorem.** Each of these conditions, for $n\ge21$, implies
two distinct rare distances:

* $d\le10$ and $s\ge7$;
* $d-s=3$ and $s$ odd.

**Corollary.** A failure at $n=21$ or $22$, or at any $n\ge21$ with
$d\le10$, requires $s\in\{5,6\}$. The low-rank side of this corollary
uses [2866, Theorem B][2866], including its computer-assisted inputs.

The proof below gives a uniform defect-three affine bound, then treats
the borderline field reconstruction at $s=7$. It extends the moment
and mixed-product arguments of [2496] and [2520]. The theorem of
[2520] itself concerns nineteen sites and is not invoked at another
order. No algebraicity assumption is made on the sites. These are
partial results for [Erdős–Pach #132][ep]; no priority claim is made.

## 1. Affine bound at defect three

**Lemma.** Suppose $d-s=3$, $n\ge21$ and $n\ge s+14$. Then
$$
                    q:=n-1-v\le10.                                      \tag{1}
$$
No hypothesis on multiplicities is needed.

Work over $\mathbb Q$ unless scalars are extended. Let $H=\mathbf1^\perp$
in the space of site weights, $P$ orthogonal projection onto $H$,
and $W=\{w\in H:\sum_a w_a p_a=0\}$, of dimension $q$. Write $A_i$ for
the zero-diagonal adjacency matrix at label $\lambda_i$. Put
$$
 \mathcal F=\{(f(\lambda_i))_i:f:L\longrightarrow\mathbb Q
                   \text{ rational-linear}\},\qquad
 \mathcal B=\mathbb Q^d/\mathcal F .
$$
This quotient has dimension three. A row $c$ defines a full action
$T(c)=P(\sum_i c_i A_i)|_W$ into $H$ and a compression $R(c)$
obtained by projecting further onto $W$. Both depend only on its
class: for rational $h\in H,w\in W$,
$$
 \sum_i \lambda_i h^\top A_i w
 =-2\Big(\sum_a h_a p_a\Big)\cdot\Big(\sum_b w_b p_b\Big)=0
$$
and one can apply $f$ to this identity. The negative all-ones label
row gives inclusion and identity, respectively. Put
$$
 D_j=\sum_i\lambda_i^j A_i,\quad
 b_j=[(\lambda_i^j)_i],\qquad T_j=T(b_j),\quad R_j=R(b_j)\quad(j\ge1).
$$
Compression to a real subspace below means restriction of the associated
bilinear form to that subspace in both slots. Thus $b_1=0$. The powers through $j=d$ span all label rows by
Vandermonde since the $\lambda_i$ are distinct and nonzero.

### Moment facts

For a real subspace $U\subset W_{\mathbb R}$, let $U_l$ consist of its
weights annihilating all polynomial evaluations of degree below $l$.
In physical complex coordinates $z_a$, write
$M_{a,b}(w)=\sum_t w_t z_t^a\bar z_t^b$. Thus $U_2=U$, and the jump
$\dim U_l-\dim U_{l+1}$ is the real rank on $U_l$ of the moments of
degree $l$. Write $W_l$ for the same filtration on $W_{\mathbb R}$.
For $w\in U_l$, $l/2<j\le l$, the weight $t_i=w_i|z_i|^{2(l-j)}$
lies in $H_{\mathbb R}$ and satisfies [2496, §1][2496]
$$
 t^\top D_i w=0\quad(1\le i<j),\qquad
 (-1)^l t^\top D_j w=
 \sum_{\substack{a+b=l\\a,b\le j}}
           \binom ja\binom jb |M_{a,b}(w)|^2 .                         \tag{2}
$$
Both sites in each surviving term must have degree at least $l$,
leaving only degrees $(l,l)$ in the last expression. In particular
the form of $D_l$ on $U_l$ has radical $U_{l+1}$. A nonzero sum in
(2) forces $j$ to be a pivot: $T_j|_U$ lies outside the span of the
earlier full actions on $U$.

Here are the dimension consequences, with no rationality needed for $U$:

1. With at most two pivots, $\dim U\le7$; with three, $\dim U\le13$.
   Indeed a jump at the $i$th pivot $l$ is at most $2i$ if $l<2i$.
   If $l>2i$, a moment with both exponents at least $i$ would force
   all $i+1$ pivots $l-i,\ldots,l$, so only $i$ conjugate pairs remain.
   At $l=2i$ a bonus of one needs the middle moment and forces the
   first $i$ pivots to be $i+1,\ldots,2i$. Hence at most one bonus
   is possible. All dimensions are counted by Vandermonde on the sites.
2. If the compressions to $U$ are scalar, there is at most one jump:
   at its first jump the restricted form is nonzero and nonsingular.
   In particular a nonzero space with scalar **full** actions
   (multiples of inclusion) and $T_2|_U=0$ has dimension at most two.
   For the latter assertion, the first nonzero action has index $l\ge3$,
   gives a nonzero compression, and (2) at $j=l-1$ leaves only the two
   pure moments of degree $l$.
3. $R_2$ has rank at most three and kernel $W_3$. On $W_3$,
   expansion gives
   $$
       T_2w=-4P\Big(p_a\cdot\sum_b w_b p_b |p_b|^2\Big)_a .             \tag{3}
   $$
   The image lies in the span $\mathcal X$ of the two centered
   coordinate vectors. These are independent: collinearity would
   require $d\ge n-1$, whereas $d=s+3\le n-11$. On every subspace
   of $W_3$ the rank in (3) is the rank of the mixed cubic moments
   $M_{2,1},M_{1,2}$ (one conjugate pair). Thus its cubic jump is
   at most two plus this rank, and is nonzero if this rank is positive.
   In particular $T_2$ annihilates $W_4$.

Assume now $q\ge11$. By item 1, $q\le13$ and $v\ge n-14\ge7$.
Every nonzero projection of the sites onto one real coordinate has
rational affine dimension at least $v-s$: on the kernel line in $V$,
dotting with any nonzero member injects that section into $L$ by
polarization. Two independent projections have ranks summing to at
least $v$ by joint injectivity. Each such rank is the rational rank
of the entries of the centered coordinate vector, since its entries
and their differences span the same rational space.

### Nonzero fourth powers modulo the label space

Use all automorphisms of $\mathbb C$ over $\mathbb Q$. As in
[2520, §2][2520], an invariant complex subspace has a rational basis:
its reduced row-echelon basis is fixed, and the fixed field is
$\mathbb Q$. For the latter, separability moves an algebraic irrational;
a transcendental element can be included in a transcendence basis
and moved by translation by one. Extend over an algebraic closure in
either case. In particular the orbit span of a vector is the
complexification of the subspace cut out by all its rational linear
relations. We conjugate algebraic identities or ranks, never positivity.

Let $h$ be the dimension of the orbit span of $b_2$ in
$\mathcal B_{\mathbb C}$. If $h=3$, the identity is a sum of three
scaled compressions of rank at most three, impossible since $q>9$.

If $h=2$, take the common kernel of the compressions of the orbit.
It is defined over $\mathbb Q$ and its real form $N\subset W_3$ has
dimension at least $q-6\ge5$. Compressions to $N$ are scalar: two
independent classes give zero there and the identity remains.
If $T_2(N)\ne0$, the cubic jump on $N$ is positive and at most four
by (3), contrary to item 2. If $T_2(N)=0$, conjugate on a rational
basis of $N$: now the two independent classes kill $N$ as full
actions, so all full actions there are scalar. This contradicts item 2
again.

If $h=1$, $T_2$ is a scalar multiple of a rational map, and
$U=W_3=\ker R_2$ has a rational basis. Thus $T_2(U)$ is a rational
subspace of $\mathcal X$ and has dimension at most one since $v>2$.
If it is zero, the nonzero class $b_2$ kills $U$ as a full action;
there are at most two pivots on $U$, contradicting
$\dim U\ge q-3\ge8$. For $q=11$ it must indeed be zero, since
$v=n-12\ge s+2$ excludes a rational line in $\mathcal X$.

We are left with $q\ge12$ and $\dim T_2(U)=1$. The cubic jump is
between one and three, so $\dim W_4\ge q-3-3\ge6$. The classes
$b_2,b_3$ are independent since $D_3$ has nonzero compression to
$U$ whereas $D_2$ has zero compression there. Both compress to
zero on $W_4$, so all compressions to $W_4$ are scalar. A quartic
jump has size at most five, hence is zero by item 2. Therefore
$W_4=W_5$. On this space $T_3$ takes values in $\mathcal X$:
in the degree-six distance expansion the summed site needs degree
at least five, leaving at most affine terms. Its kernel there has
dimension at least four. Both $T_2$ and $T_3$ annihilate this kernel,
giving scalar full actions there, again impossible by item 2.

### Closed fourth powers

It remains to treat $h=0$. We give the squarefree reduction of
[2520, §3][2520] with arbitrary $d$ to make the transfer explicit.
We have
$$
 \mathcal F+\operatorname{span}_{\mathbb Q}
 \{f\circ g:f,g\in\mathcal F\}=\mathbb Q^d,                            \tag{4}
$$
where $\circ$ denotes coordinatewise product. Otherwise take a
nonzero rational row annihilating the left side and restrict to
its support of size $m$. The restriction of $\mathcal F$ has
dimension $k\ge m-3$ and is totally isotropic for the nonsingular
diagonal form with that row on the diagonal, so $2k\le m\le6$.

The conjugates of $\lambda$ span $\mathcal F_{\mathbb C}$ by the
rational-relations characterization above. Choose $k$ conjugate
rows giving a basis on the support, including the physical row.
Their $m$ columns and zero give $m+1$ distinct points in $\mathbb C^k$.
On them each coordinate square is a homogeneous linear combination
of the coordinates, since $b_2=0$ and the same holds on conjugation.
Reducing squares decreases degree, so squarefree monomials span
all polynomial evaluations. The physical coordinate alone gives
interpolation, hence $m+1\le2^k$, leaving only $(m,k)=(6,3)$.

The eight squarefree monomials now have just one relation up to
scale. If there were a nonzero relation of degree at most two, choose
a term of maximum degree, multiply by the monomial on its complementary
indices and reduce squares. Only that term contributes the cubic,
producing an independent relation, a contradiction. Thus the seven squarefree monomials
through degree two give a basis, but our annihilating row extended at
zero by minus its sum kills all seven. This proves (4).

Consequently the compression space is spanned over $\mathbb C$
by compressions for rows $\lambda^\sigma\circ\lambda^\tau$.
Each has rank at most four. Indeed the weights in $W$ kill every
quadratic and affine evaluation by $R_2=0$, and likewise in each
conjugate coordinate system. In the product of two squared-distance
expansions only the product of the two cross dot products survives
on pairing with $W$ on both sides. It factors through the four moments
$\sum_a w_a(p_a^\sigma)_i(p_a^\tau)_j$ for $1\le i,j\le2$, where
automorphisms act on the two real coordinates and products are
bilinear, not Hermitian.

Two such compressions cannot span the identity of rank $q\ge11$.
Thus compression on the three-dimensional quotient is injective.
Let $l\ge3$ be the index of the first nonzero full action. Its
compression is nonzero, all lower moments vanish on $W$ by (2)
and induction, and (2) at $j=l-1$ kills the mixed moments of
degree $l$. Hence its compression has rank at most two. Complete
this compression to a basis with two of the mixed-product generators;
the identity then has rank at most $2+4+4=10$, a contradiction.
This proves (1).

## 2. The field threshold at seven

**Lemma.** If $s=7$ and $v\ge10$, a similarity makes $L$ a number
field of degree seven. No restriction on $d$ is needed.

This sharpens the sufficient inequality $v>3s/2$ in [2496, §2][2496]
at this specific rank. Choose two perpendicular nonzero vectors in
$V$: the kernel of pairing with the first has dimension at least
$v-7>0$. In orthonormal coordinates on these axes write $X,Y$ for
the projections of $V$ with respective rational dimensions $x\ge y$,
and $X_0,Y_0$ for the pure-axis sections. Thus
$$
 5\le x\le7,\qquad
 \dim X_0=v-y,\qquad \dim Y_0=v-x,\qquad X_0 X,\ Y_0 Y\subset L .
$$
Here $2x\ge x+y\ge v$; the upper bound uses a nonzero member of $X_0$.
Products are
of real numbers. Scale so that $1\in X_0$, keeping notation for
all scaled spaces.

Among rational subspaces $0\ne A\subseteq X_0$, $B\supseteq X$
with $AB\subset L$ and
$\dim A+\dim B=v+x-y\ge10$, maximize $k=\dim B$.
The pair $(X_0,X)$ is admissible and $x\le k\le7$. For $0\ne a\in A$,
$0\ne b\in B$, set $z=b/a$. The replacement
$$
                (A\cap z^{-1}B,\ B+zA)
$$
is admissible: the first space retains $a$, the dimension sum is
unchanged, and for the added products use
$z(A\cap z^{-1}B)A\subset BA$. Hence $zA\subset B$ by maximality.
Holding $a$ fixed and varying $b$ gives
$$
                 A/a\subset K=\{t\in\mathbb R:tB\subset B\}.
$$
This stabilizer is a field by injectivity and hence surjectivity of
multiplication by every nonzero member on $B$. Also $K\subset B$ as
$1\in B$. Its degree divides $k$ and is at least $10-k$. For each
$k=5,6,7$ only degree $k$ is possible. Thus $B=K$, and $a\in X\subset K$
gives $K=aB\subset L$.

For $b,b'\in Y$ nonzero, choose $0\ne w\in Y_0$ with $wb,wb'\in K$.
These are at most $2(7-k)$ linear conditions in $Y_0$ since
$Y_0Y\subset L$ and $K\subset L$, whereas
$\dim Y_0=v-x\ge10-k>2(7-k)$. Therefore $b'/b\in K$, so for fixed
$b$ we have $Y\subset bK$. Also $b^2\in K$ since $wb\in K$ and
$w/b\in K^\times$. Every squared distance now belongs to $K$,
showing $L=K$ as asserted.

## 3. Applications

Suppose the two-rare conclusion fails. The diameter is rare
([2488, §§4–5][2488]), so
$\binom n2\ge 1+(d-1)(n+1)$, giving $n\ge2d$.
At equality $n=2d$ only one diameter pair is possible, ruled out
by [1930]. Thus $n\ge2d+1$.

Whenever a similarity makes $L$ a field of odd degree, [2644, Theorem 1][2644]
rules out failure: the field contains all squared-distance ratios
and the element $-1$ has negative norm and zero valuation at every
finite prime.

First take $d-s=3$ with $s$ odd. We have $n\ge2s+7$ and $n\ge21$,
so $n\ge s+14$. By (1),
$$
                 v\ge n-11\ge\max(10,2s-4).
$$
For $s\le5$ or $s\ge9$ this gives $v>3s/2$, hence the field
conclusion by [2496, §2][2496]. For $s=7$ use §2 above.
In all cases the odd degree gives a contradiction.

Now take $d\le10$ with $s\ge7$. There are only four possibilities
for $d-s$.

* Zero: linear independence suffices for [2488].
* One: $q\le3$ by [2496, §1][2496], whence $v\ge17$. Since
  $v\le2s$ by pairing with a physical basis, $s\le9$ forces $s=9$.
  Again $v>3s/2$, giving an odd-degree field.
* Two: [2506] gives $n\le2d+1$, with equality only for
  $(n,d,s)=(25,12,10)$, outside this range.
* Three: necessarily $s=7$, already proved.

Finally, for $n=21,22$, failure forces $d\le10$ by $n\ge2d+1$.
Combining the first assertion with [2866, Theorem B][2866] gives
the corollary. $\square$

## Reproduction and scope

Run **python3 -IB verify.py** with assertions enabled and compare
with [replay.txt](replay.txt). The checks exercise the finite dimension
gates, weighted identities on rational examples, and support reduction;
they are diagnostics, not an exhaustive geometric premise. Exact
repository inputs are in [antecedents.sha256](antecedents.sha256).
Only the corollary uses [2866]. Neither remaining squared rank is
resolved by this argument.

[ep]: https://www.erdosproblems.com/132
[1930]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md
[2488]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md
[2496]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2506]: https://github.com/blakestone-x/math/blob/37a1fcb264abda6f3c616ba1799e3dea8c762e18/Erdos-132-convex-lattice/defect-two-regular-twenty-five-gon-classification-2506/theorem.md
[2520]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2866]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/ten-minimum-dyadic-layer-2866/theorem.md
