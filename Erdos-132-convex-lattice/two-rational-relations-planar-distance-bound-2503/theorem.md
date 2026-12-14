# Two rational relations among planar squared distances

Let $S=\{p_1,\ldots,p_n\}$ be distinct Euclidean planar sites. Write
$\lambda_1,\ldots,\lambda_d$ for their distinct positive **squared** distances,
$L=\operatorname{span}_{\mathbb Q}\{\lambda_i\}$ and $s=\dim_{\mathbb Q}L$.
The defect $d-s$ counts all independent rational linear relations, with
no condition on coefficient sums.

**Theorem.** If $d-s=2$ and $s\ge4$, then $n\le 2d+2$.

**Corollary.** Any nineteen distinct planar sites realizing at most
eight distances have $s\le5$.

Neither result requires a multiplicity hypothesis, a prescribed diameter graph,
or a prime field degree. These are restrictions on possible distance sets;
they do not prove two rare distances at order nineteen.

We use [2496, §§1–2][a] for its affine-kernel and field lemmas. We
adapt the moment and embedding-block method of [2499, §§1–3,5][b].
The new issues here include a possibly quadratic eigenvalue and a missing
rational dimension in the coordinate image. The arguments for these cases
are given below, without importing any seven-block exclusion.

## 1. Affine dimensions

Translate $p_1$ to zero. Let
$$
 V=\operatorname{span}_{\mathbb Q}(S-S),\quad
 H=\mathbf1^\perp\subset\mathbb Q^n,\quad
 W=\{w\in H:\sum_i w_i p_i=0\},\quad
 v=\dim_{\mathbb Q}V,\quad q=\dim_{\mathbb Q}W=n-1-v .
$$
All dot products in $V$ lie in $L$ by polarization. In particular
$v\le2s$ by pairing with a basis of the real span chosen in $V$.

Assume for contradiction that $d=s+2$, $s\ge4$ and $n\ge2d+3=2s+7$.
The sites span the plane, since a line contains at most $d+1$ of them.
By the planar kernel bound of [2496][a],
$$
                  6\le q\le7,\qquad 2s-1\le v\le2s.
$$
Since $v>3s/2$, by the field lemma of [2496][a] we may apply a similarity
so that $L=K$ is a subfield of the reals of degree $s$ over $\mathbb Q$.
The normalization preserves dimensions and relations. Take coordinates
relative to two real-independent members of $V$: the Gram matrix $J$ is
nonsingular over $K$ and solving with it gives $V\subset K^2$. The
ambient form is $x^\top J y$ in this basis. We continue to use physical
Euclidean coordinates, not this basis, for real moments.

Let $A_i$ be the zero-diagonal symmetric adjacency of pairs at label
$\lambda_i$, $P=I-\mathbf1\mathbf1^\top/n$ and
$$
             D_j=\sum_i\lambda_i^j A_i,\qquad T_i=PA_i|_W .
$$
The rational span of the $T_i:W\to H$ has dimension at most two:
for rational $w\in W$ and $y\in H$, $(y^\top A_i w)_i$ is a
rational relation by expanding $y^\top D_1w=0$. Use rational bases of
$W$ and $H$ and equality of row and column ranks. Also $\sum_i T_i=-I$
on $W$, where $I$ denotes inclusion into $H$.

## 2. Vanishing of the centered fourth power

Use real spans when discussing moments. On any nonzero real subspace
$U\subset W_{\mathbb R}$ on which all $T_i$ act by scalars times
inclusion, let $h$ be the first exponent with $PD_h|_U$ a nonzero scalar
times inclusion. It exists because powers one to $d$ of the distinct
nonzero labels form an invertible Vandermonde-type matrix, and $h\ge2$
because $PD_1|_W=0$.

We recall the scalar dimension argument. In complex physical coordinates
$z_i$ let $M_{ab}(w)=\sum_i w_i z_i^a\bar z_i^b$. If all moments of degree
less than $j$ vanish, expanding the two differences yields
$$
 (-1)^j w^\top D_j w
 =\sum_{a+b=j}\binom ja^2 |M_{ab}(w)|^2 .
$$
Only terms of degree $j$ in each site survive. By induction, for
$w\in U$ all moments below degree $h$ vanish, and those of degree $h$
are jointly injective. This gives $\dim U\le3$ for $h=2$. For $h>2$,
$D_{h-1}w$ is constant and the weights $w_i|z_i|^2$ sum to zero. Pairing
and expanding with this extra factor at one site gives
$$
 0=\sum_{\substack{a+b=h\\a,b\ge1}}
          \binom{h-1}a\binom{h-1}b |M_{ab}(w)|^2 .
$$
Now only the two conjugate pure moments remain, giving $\dim U\le2$.
In particular the $T_i$ span exactly two dimensions, since otherwise
$U=W_{\mathbb R}$ would violate the bound.

Choose a rational $B:W\to H$ such that $I,B$ span these maps. Then
$$
                   PD_2|_W=uI+bB,\qquad u,b\in K.
$$
The fourth-power form on $W_{\mathbb R}$ is positive semidefinite
of rank at most three by the formula at $j=2$; its radical $W_0$
annihilates all evaluations of degree at most two. Thus
$\dim W_0\ge q-3\ge3$. If $b=0$, this gives $u=0$.

Suppose instead $b\ne0$. Orthogonally project $B$ back to $W$, giving
a rational self-adjoint operator there (the projection matrix uses an
invertible rational Gram matrix, and self-adjointness follows by the
displayed equation). Its $\tau=-u/b$ eigenspace is $W_0$. The multiplicity
of $\tau$ in the rational characteristic polynomial is at least $q-3$.
Therefore
$$
                   [\mathbb Q(\tau):\mathbb Q]\le
                       \lfloor q/(q-3)\rfloor\le2 .
$$
This allows a quadratic root at $q=6$. Take a basis of $W_0$ over the
reals consisting of vectors with entries in $\mathbb Q(\tau)$, by
elimination. For such a vector $w$,
$$
                PD_2w/b=(B-\tau I)w
$$
has entries in that same field. It is a centered linear evaluation:
expanding $\sum_i w_i|x-p_i|^4$ leaves only a constant and a linear
part, since all moments through degree two vanish.

A nonzero such vector would give a nonzero real-linear functional on
the plane mapping $V$ to $\mathbb Q(\tau)$ by taking differences
of its entries. The kernel inside $V$ has rational dimension at most
$s$: it lies on a line and dotting with any nonzero member injects it
into $K$. This would give $v\le s+2$, contrary to $v\ge2s-1>s+2$.
Hence $PD_2W_0=0$. This makes $B$ and then all $T_i$ scalar on $W_0$,
with first nonzero exponent at least three, contradicting $\dim W_0\ge3$.
We have proved
$$
                            PD_2|_W=0.                       \tag{1}
$$

## 3. Projection through one missing dimension

The rational rows $(y^\top A_i w)_i$ from §1 span the full two-dimensional
relation space, by the rank just proved for the $T_i$. By (1) they
also annihilate $(\lambda_i^2)_i$. Hence there is a well-defined
rational-linear map $f:K\to K$ with $f(\lambda_i)=\lambda_i^2$ for every
$i$. This statement concerns the finite label list, not all elements of
the field.

Let $\sigma_1,\ldots,\sigma_s$ be the complex embeddings of $K$, the
first the physical inclusion. After complexifying rational spaces,
$K^2$ becomes $\bigoplus_{j=1}^s\mathbb C^2$ by applying these embeddings
coordinatewise (use a primitive element and the invertible Vandermonde
at its distinct conjugates). Similarly write
$f(t)=\sum_j c_j\sigma_j(t)$ on $K$, uniquely. In particular $c_1$ is
real by conjugation and uniqueness. The map $H\to V$ taking weighted
point sums is onto. In the block description its complexified image
$E$ has codimension $2s-v\le1$.

Use symmetric **bilinear** forms, not Hermitian ones. On $H$ the form
$-\tfrac12 D_1$ is pulled back from the first block with metric $J$.
The form $-\tfrac12 D_2$ is pulled back from
$$
                   \bigoplus_{j=1}^s c_j\sigma_j(J):
$$
apply $f$ to the squared-distance pairing for rational inputs and
then extend complex-linearly. Let $E_0$ be the part of $E$ where the
first block is zero. It has codimension at most one in the remaining
$s-1$ blocks. Its preimage in $H_{\mathbb C}$ is the complexification
of the physical real zero-sum, zero-first-moment space, **not**
necessarily $W_{\mathbb C}$. On this larger space $D_2$ has rank at most
three by the $j=2$ moment formula over the reals and unchanged rank
under complexification. Pullback along a surjection preserves rank.

Let $k$ count the nonzero coefficients other than $c_1$. Each block
metric is nonsingular. Restricting to $E_0$ costs at most two in rank
(delete at most one row and the corresponding column in adapted bases).
Thus $2k-2\le3$, or $k\le2$.

In fact $k\le1$. Only codimension one needs discussion. The equation
defining $E$ comes from a nonzero rational functional on $K^2$ and
has a nonzero component on **every** block. Indeed the functional is
$(x,y)\mapsto\operatorname{Tr}_{K/\mathbb Q}(ax+by)$ with $a,b\in K$
not both zero: the trace pairing is nondegenerate since for nonzero
$a$ one can pair it with its inverse, so these functionals exhaust the
dual by dimension. Its block coefficients are
$(\sigma_j(a),\sigma_j(b))$. If $k=2$, at least one inactive block
other than the first exists since $s\ge4$. It can solve this one
equation with the first block zero and arbitrary entries on the two
active nonphysical blocks. The projected form on $E_0$ would have
rank four, a contradiction. The same surjectivity is immediate in
codimension zero. We obtain
$$
                 \operatorname{rank}\big((D_2-c_1D_1)|_{H\times H}\big)
                         \le2 .                              \tag{2}
$$

## 4. The physical conic

Let $\mathcal P_j$ be the space of real site evaluations of polynomials
of degree at most $j$. The restriction of (2)'s form to
$\mathcal P_1^\perp$ has radical $\mathcal P_2^\perp$, by the moment
identity since $D_1$ vanishes on this subspace against all of $H$.
Its rank is $\dim\mathcal P_2-3$. This is at least two: if no three
sites are collinear, five sites admit independent interpolation by
quadratics, using a product of two lines through the four nontargets.
Otherwise take three on a line and two off it (a line has at most
$d+1$ sites); interpolate along the line and adjust the two other
values by multiples of its equation by affine polynomials.
Consequently the restriction already has rank two. Every member of
its radical annihilates the full form on $H$: the row space on
$\mathcal P_1^\perp$ has the full rank after restriction of columns,
so no nonzero row there can vanish upon restriction.

It follows that $\dim\mathcal P_2=5$, so there is a nonzero conic
equation $Q=0$ on the sites. A union of two lines would have at most
$2d+2$ sites, so $Q$ is irreducible over $\mathbb R$. Moreover, for
$w\in\mathcal P_2^\perp$, the linear part of $\sum_i w_i|x-p_i|^4$
is $-4x\cdot\sum_i w_i|p_i|^2 p_i$, and vanishes by the preceding
radical assertion and noncollinearity. Thus in physical coordinates
$(x,y)$ a cubic
$$
                        x(x^2+y^2)-Q_1(x,y),\qquad \deg Q_1\le2
$$
vanishes on all sites. It must be divisible by $Q$: otherwise the
quadratic and cubic are coprime, and their multiples of degrees at most
$N=n-1$ would have codimension just
$$
 \binom{N+2}{2}-\binom N2-\binom{N-1}{2}+\binom{N-3}{2}=6
$$
in polynomials up to that degree (their intersection consists of multiples
of their product). Yet products of $n-1$ lines interpolate all $n>6$
sites independently. The leading quadratic part of $Q$ thus divides
$x(x^2+y^2)$ over the reals and is a multiple of $x^2+y^2$. The sites
lie on a circle. At a fixed site of the circle every positive distance
reaches at most two others, giving $n\le2d+1$, a contradiction.

For the corollary, suppose $n=19,d\le8,s\ge6$. If $d=s$, then
$q=0$ by [2496][a] but $v\le2s\le16$. If $d=s+1$, then $q\le3$ by
the same result, but $v\le14$. The only other case is $d=8,s=6$,
where the theorem gives $n\le18$. This proves both claims. $\square$

The proof is analytic. Run **python3 -IB verify.py** and compare
[replay.txt](replay.txt) for supplementary checks of the integer gates,
quadratic eigenvalue exception, and trace-hyperplane ranks.

[a]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[b]: https://github.com/blakestone-x/math/blob/aae2328998d5fb9aa6284e7233068786dcbbb440/Erdos-132-convex-lattice/seven-field-block-obstruction-2499/theorem.md
