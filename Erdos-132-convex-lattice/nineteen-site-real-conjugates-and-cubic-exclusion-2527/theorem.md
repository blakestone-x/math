# Real conjugates and exclusion of the cubic stabilizer at nineteen sites

Let $S$ be nineteen distinct planar sites with exactly nine positive distances. Let $L$ be the rational span of their squared distances and assume $\dim_{\mathbb Q}L=6$. Write $V=\operatorname{span}_{\mathbb Q}(S-S)$, $v=\dim_{\mathbb Q}V$, and $q=18-v$. Assume $q\ge9$. No assumption on multiplicities is made.

Scale so that one positive squared distance is one, and let $E$ be the field generated over $\mathbb Q$ by the resulting nine squared labels $\lambda_i$. Thus $E$ is the field of squared-distance ratios. With site 1 as origin, let $G$ be the matrix of inner products given by polarization:
$$
 G_{ab}=(d_{1a}^2+d_{1b}^2-d_{ab}^2)/2,
$$
where $d_{ab}$ is the distance between sites $a,b$.

**Theorem.** Every real embedding of $E$ gives a positive-semidefinite matrix $G^\sigma$ of rank two. In particular the stabilizer $\{c\in\mathbb R:cL\subset L\}$ cannot have degree three over $\mathbb Q$.

By [2520][zero] and [2524][three], $q\in\{9,10\}$ and the remaining stabilizer degrees are six, or two only at $q=10$. In the degree-six case the ratio field has degree six. The theorem does not assert which remaining cases occur. It does not settle [Erdős–Pach #132](https://www.erdosproblems.com/132).

## 1. A split-plane moment test

The rank of $G$ is two: nineteen collinear points would give at least eighteen positive distances. This rank is preserved by every embedding since it is specified by minors. Some pair still has squared label one, so a real conjugate cannot be negative semidefinite. Suppose instead that a real conjugate has one positive and one negative eigenvalue.

Use the notation of [2520, §§1–2][zero]. The rational space $W$ consists of zero-sum weights annihilating the site coordinates, so $\dim W=q$. For $j\ge1$ let $D_j$ be the matrix of the $2j$th powers of the distances. Write $P$ for the projection off the constants, $T_j=P D_j|_W$ for its full centered action, and $R_j$ for its compression to $W$. Compressions can equivalently be treated as bilinear forms. All rational spaces may be extended to the reals or complexes as needed.

For physical complex coordinates $z_a=x_a+i y_a$ let $W_l\subset W_{\mathbb R}$ annihilate all the moments
$$
                M_{s,t}(w)=\sum_a w_a z_a^s\overline z_a^{\,t},
                \qquad s+t<l .
$$
Then $W_2=W_{\mathbb R}$. Recall from [2520, (1)][zero] the following facts.

* The jump $\dim W_l-\dim W_{l+1}$ is the rank of the restriction of $D_l$ to $W_l$, which is semidefinite up to sign.
* If a moment of degree $l$ with exponents $s,t$ is nonzero on $W_l$, then every $j$ with $l/2<j\le l$ and $s,t\le j$ is a pivot: $T_j$ is not in the span of the preceding full actions. There are at most three pivots. The $i$th pivot accounts for a jump of size at most $2i+1$.
* The same moment identities hold on a subspace of $W$. In particular, a first nonzero full action there of degree $l\ge3$ with nonzero compression has only pure moments surviving at $l$.

Extend $\sigma:E\to\mathbb R$ to an automorphism of $\mathbb C$ over $\mathbb Q$. This works also for transcendental entries. Indeed $E$ is finitely generated; choose a transcendence basis of $E$ and its image under $\sigma$, extend both to transcendence bases of $\mathbb C$, and match the remaining elements by a bijection (both complements have the same infinite cardinality). This extends $\sigma$ between the fields obtained by adjoining the remaining elements to $E$ and $\sigma(E)$, respectively. Extend to their algebraic closures as in [2520, §2][zero].

Factor the real indefinite Gram matrix as the difference of two rank-one positive matrices. Thus there are real site vectors $x',y'$ such that $G^\sigma=x'x'^{\mathsf T}-y'y'^{\mathsf T}$. Put $u=x'+y'$ and $v'=x'-y'$. Then
$$
 2G^\sigma=u(v')^{\mathsf T}+v'u^{\mathsf T}
    =\sigma(z)\sigma(\bar z)^{\mathsf T}+
      \sigma(\bar z)\sigma(z)^{\mathsf T}.
$$
Rank two implies that the two pairs of columns span the same plane over $\mathbb C$. If $\sigma(z)=a u+b v'$ and $\sigma(\bar z)=c u+d v'$, then $ac=bd=0$ and $ad+bc=1$. Thus the latter columns are reciprocal nonzero scalings of $u,v'$ up to swap. We do not suppose that $\sigma(\bar z)$ is the complex conjugate of $\sigma(z)$.

Let $N\subset W_{\mathbb R}$ be defined over $\mathbb Q$, and suppose $N\subset W_l$. Then on $N$ the corresponding moments of $u,v'$ of degrees below $l$ also vanish, by conjugating the identities on a rational basis. The same holds for any swap-invariant collection of vanishing degree-$l$ moments. For
$$
             m_s(w)=\sum_a w_a u_a^s (v'_a)^{l-s}
$$
we have
$$
 (-1)^l w^{\mathsf T}D_l^\sigma w
             =\sum_{s=0}^l\binom ls^2\,m_s(w)m_{l-s}(w).
                                                               \tag{1}
$$
Indeed the conjugated squared distance is $(u_a-u_b)(v'_a-v'_b)$, and in expansion only the terms of degree $l$ in each site survive.

If at most $a$ coordinates remain in a swap-invariant list of possibly nonzero moments, a **semidefinite** restriction in (1) has rank at most $\lceil a/2\rceil$. Each distinct exchanged pair contributes one positive and one negative square to the ambient form, with at most a single unpaired center. Pullback cannot increase either inertia index. In particular two pure moments allow semidefinite rank at most one. This does not infer semidefiniteness from conjugation: that property will be justified separately in each use.

## 2. Nonzero fourth-power class

As in [2520][zero], let $\mathcal F$ be the six-dimensional rational label space obtained by applying rational-linear functionals on $L$ to the row $\lambda$. Let $b_j$ denote the class of $\lambda^{\circ j}$ modulo the span of $\mathcal F$, with powers taken entrywise. The full action factors through the three-dimensional quotient. The conclusion and profiles of 2520 in the case $b_2\ne0$ give a rational projective direction for $b_2$ and two possibilities.

* **Quadratic rank three.** The restriction of $D_2$ to $W$ is semidefinite of rank three. Its conjugate restriction is a nonzero scalar multiple because $b_2$ is a rational direction and the action is defined over $\mathbb Q$; the scalar is real since both matrices are real and nonzero. But (1) permits semidefinite rank at most two from three coordinates.
* **Quadratic rank two.** The profile is $(2,2,5)$ at degrees $(2,3,4)$. The rational space $N=W_3$ is killed by the full $T_2$; the cubic compression there has rank two, and $b_3$ modulo the line of $b_2$ is a rational direction by [2520, §6][zero]. Thus the conjugate cubic compression on $N$ is again a nonzero real scalar multiple of the physical semidefinite restriction. The only surviving degree-three moments are the two pure ones by the weighted identity with $j=2$, giving a contradiction to (1).

For the second argument explicitly in split coordinates, the quadratic moments vanish on $N$ by transferring the physical identities on a rational basis, **not** by reading a radical of an indefinite form. The vanishing of $T_2|_N$ also transfers. With $A,B,C,D$ denoting the cubic moments of $x'^3,x'^2y',x'y'^2,y'^3$, expansion of this centered fourth-power identity gives $A-C=B-D=0$ since the two centered coordinate vectors are independent. The negative of the restricted sixth-power form is $8(A^2-3B^2+3C^2-D^2)=32(A^2-B^2)$; the term involving the two traces vanishes. Rank two would make the linear map to $(A,B)$ onto, genuinely giving inertia $(1,1)$, not a definite form on a smaller image.

## 3. Zero fourth-power class

Suppose $b_2=0$. Recall from [2520, §3][zero] that the compression space on $W$ has dimension three, contains the identity, and is spanned over $\mathbb C$ by compressions of mixed products
$$
                \lambda^\alpha\circ\lambda^\beta
$$
of conjugate label rows, each of rank at most four. Here $\alpha,\beta$ range over automorphisms of $\mathbb C$ over $\mathbb Q$. At the first index $h$ with $T_h\ne0$, we have $h\ge3$, $b_h$ is a rational projective direction and $R_h$ has rank $p=1$ or $2$. Its nonzero rank follows from injectivity of compression on the action space. This is a first **full** action, so $W\subset W_h$ over the reals, and the mixed degree-$h$ moments vanish on $W$.

If $p=2$, the conjugate restriction is semidefinite by the rational direction, contradicting (1) on the pure moments. Suppose $p=1$. Completing $R_h$ to a basis with two mixed-product compressions gives $q\le1+4+4=9$, so $q=9$. Thus
$$
                     N=\ker R_h=W_{h+1}
$$
is rational and has dimension eight. The restrictions of the compression space to $N$ have dimension exactly two: they kill the direction $R_h$, and are spanned by mixed products of rank at most four but include the identity on $N$. Choose two such generators, normalizing them so that their sum is identity, possible since neither one alone suffices. Their ranks are four and their ranges complementary. As in 2520, §2, the normalized generators must be projections onto these ranges, so **every** element of the pencil has rank zero, four or eight. Moreover every real symmetric member of rank four is semidefinite: it is a scalar multiple of one projection, the scalar is real by taking the trace, and the projection is then real symmetric.

Take the first jump on $N$, of degree $l>h$. Its size is the rank of the restriction of $D_l$ there, which cannot be eight since any jump is at most seven. Thus it is four. There must be a later jump accounting for the remaining four dimensions (the physical Vandermonde matrix separates all sites). Since there are at most three pivots on $W$, the jump at $l$ is at the second pivot.

Here $l\ge4$. For $l=4$ there are only five moment coordinates. For $l\ge5$ a surviving moment with both exponents at least two would force the three pivots $l-2,l-1,l$ already by the second pivot, impossible. Thus at most four coordinates remain then. The conjugate restriction of $D_l^\sigma$ to $N$ is real symmetric of rank four by rationality of $N$ and preservation of minors. It lies in the very same pencil, defined over $\mathbb Q$, and so is semidefinite. Applying (1) on $N=W_l$ with at most five remaining coordinates gives rank at most three, a contradiction.

This proves the real-embedding assertion.

## 4. Application to the cubic stabilizer

In the cubic case of [2524, §§2–3][three], first take its normalization instead of the unit-label one. There is a degree-three field $K$, the ratio field $E=K(t)$ of degree nine, and a $K$-basis of the $K$-span of $V$ on which the Gram pencil has a real rank-two indefinite conjugate over $K$. The actual translated site vectors, written on that basis, have coordinates in $K$ and span $K^3$ over $K$. Hence the conjugate site Gram matrix is a pullback of the indefinite one by a real surjective matrix: the nonzero spanning minor over $K$ stays nonzero. Its two nonzero inertia indices are still one each. Returning to the unit-label normalization divides by the conjugate of a nonzero element of $E$, a real nonzero scalar; this preserves indefiniteness. This contradicts the theorem.

### Independent check in the zero-class cubic branch

Here is another obstruction specific to that branch, not using a negative sign of the metric. Use $N=\ker R_h$ as in §3 but allow either $p=1$ or $2$, so $\dim N=m\ge7$. The restrictions to $N$ again form a two-dimensional pencil by the same identity and rank-four argument. There are exactly two projective directions of rank at most four in this pencil. Indeed the homogeneous determinant has degree $m$ and is nonzero because the identity occurs. A direction of rank at most four is a root of multiplicity at least $m-4$, by expanding in a basis starting with vectors in its kernel. Three would exceed $m$. At least two are needed to span the pencil by mixed products.

Changing normalization merely rescales all labels, leaves the rational space $\mathcal F$ unchanged and preserves the zero class and the first radical. In the 2524 normalization the labels are a row $a+t b$ with $a,b\in K^9$. For each of the three embeddings of $K$, their images span a projective line of label rows: $a,b$ are independent over $K$, since otherwise the original labels could not have rational rank six. Each embedding extends to three embeddings of $E$ giving three distinct projective points on that line, by separability of the cubic. All these rows have entrywise square in $\mathcal F_{\mathbb C}$ since $b_2=0$. Thus the product of any two in the same group is also in $\mathcal F_{\mathbb C}$: the class of the square of the row $a'+T b'$ is a vector polynomial of degree at most two vanishing at three distinct values, so all its coefficients vanish.

Each pair of different groups contributes at most **one** nonzero projective direction of mixed-product restrictions on $N$. Fix one row of the first group. As the second varies on its line, restriction after entrywise multiplication is a linear map of the two-dimensional row space to the pencil. Rank two would carry the three selected projective points to three distinct directions, impossible. Thus each nonzero row of this three-by-three array of products gives just one direction and has at least two nonzero entries. The same holds for columns. Two nonzero rows therefore share a nonzero column entry position, so have the same direction.

The three unordered pairs of groups are transitively permuted by automorphisms over $\mathbb Q$ (the embeddings are transitive and pairs correspond to complementary singletons). The pencil, $N$ and the set of the two low-rank directions are invariant under this semilinear action. Thus all pairs contribute or none do. They cannot all be zero since mixed products span the pencil and within-group products vanish. Consequently we have an equivariant surjection from three pairs to two directions. Transitivity of the domain forces equal-sized fibers, impossible. This separately excludes the zero-class cubic branch.

## Reproduction

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). These are exact checks of the split ranks, the radial expansion, the exceptional pencil dimensions and the two-direction counting argument. They are not premises of the proof.

[zero]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[three]: https://github.com/blakestone-x/math/blob/123e4a38c83336d46cbbc03a10cc2c6c4db062ad/Erdos-132-convex-lattice/six-dimensional-length-span-stabilizer-trichotomy-2524/theorem.md
