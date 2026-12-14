# Excluding a quadratic stabilizer of the squared lengths at nineteen sites

**Theorem.** There is no set $S$ of nineteen distinct planar sites satisfying all four conditions:

* exactly nine positive distances;
* the rational span $L$ of their **squares** has dimension six;
* $V=\operatorname{span}_{\mathbb Q}(S-S)$ has rational dimension eight;
* $K=\{c\in\mathbb R:cL\subset L\}$ is a quadratic field over $\mathbb Q$.

The proof requires no bound on the multiplicities. In the terminology of [2529][rot] it excludes the rotating family, as well as the finite branches $m=[E:K]=4,5,6$, where $E$ is the squared-distance **ratio field**. Those three degrees relative to $K$ mean absolute degrees $8,10,12$ over $\mathbb Q$, respectively. The rotating alternative is handled without assuming any algebraicity beyond its stated coefficients.

**Consequence.** For nineteen sites, nine positive distances and rational squared-distance rank six, $L$ must be a real number field of degree six up to scaling. Indeed $q=18-\dim_{\mathbb Q}V$ is at most ten by [2520][mom]. The stabilizer trichotomy [2524][tri] then applies. Its cubic-stabilizer case has $q\ge9$ and is excluded by [2527][real]; its quadratic case is the present theorem. The field case is not excluded here, as do lower squared-distance ranks. This is not a resolution of [Erdős–Pach #132](https://www.erdosproblems.com/132).

## Proof map

1. This file sets up two four-dimensional blocks and the label products. The hypotheses force $q=10$.
2. [Gram nets](geometry.md) proves that the selected projective parameter sets are either not covered by any two lines, or are four points in general position with a controlled arrangement of supports. In particular the finite degree-five case and the two-disjoint-triples option at degree six are eliminated there.
3. [Products and Schur restriction](products.md) excludes every nonzero fourth-power class. It also excludes the zero class for the rotating family and the other finite degree-six option.
4. [Four by four](colors.md) excludes the zero class for finite degree four by a rank-saturation argument over $\mathbb C$, including the possibility of isotropic tensors.

Here and below, the fourth-power class means the class of the squared-label row squared **again**, modulo the rational label space from 2520. All quotient and moment-rank inputs are from that note. We do not claim priority.

## 1. Rational spaces and two embedding blocks

Translate one site to the origin, and use the normalization and basis of [2529, §1][rot]. Thus $V$ is four-dimensional over $K$ and $L$ is three-dimensional over $K$. Choose a $K$-basis $1,x,y$ of $L$, adapted to the alternative in [Gram nets](geometry.md). As in 2529 we may choose a real $b>0$, $B=b^2\in L$ and a $K$-basis
$$
              (1,0),\quad (0,b),\quad(x,d/b),\quad(y,e/b)
                                                               \tag{1}
$$
of $V$, with $B,d,e$ a basis of $L$ over $K$. The site coordinate columns $s_a\in K^4$ on (1) span $K^4$ over $\mathbb Q$. The nine distinct positive squared labels form the row
$$
                     \lambda=f_0+x f_1+y f_2 ,
            \qquad f_i\in K^9 .
$$
The nine coefficient columns $(f_{0j},f_{1j},f_{2j})$ span $K^3$ over $\mathbb Q$, since evaluation on $1,x,y$ identifies this rational space with $L$.

Let $\kappa$ be the nontrivial automorphism of $K$, and put $s_{+a}=s_a$, $s_{-a}=\kappa s_a$. On $H=\mathbf1^\perp\subset\mathbb C^{19}$ use the maps
$$
      \pi_\pm(w)=\sum_a w_a s_{\pm a}\in\mathbb C^4.
$$
Together they map onto $\mathbb C^4\oplus\mathbb C^4$, with kernel $W$, the complexification of the rational affine dependencies of the sites. Indeed the origin is included, so rational zero-sum weights realize all tuples of $K^4$ in the first block. A rational basis $1,\omega$ of $K$ has invertible two-embedding evaluation matrix, proving surjectivity after complexification and identifying the kernel. In particular $\dim W=10$.

Likewise, let $F_+$ be the complex span of the $f_i$, $F_-$ that of the $\kappa f_i$. The two-embedding matrix and the rational spanning property of the label columns give
$$
          F_+\oplus F_-=\mathcal F_{\mathbb C},\qquad
                     \dim F_\pm=3 ,
$$
where $\mathcal F$ is the rational label space consisting of evaluations of rational-linear functionals $L\to\mathbb Q$ on $\lambda$.

For a label row $f$, write $D(f)$ for the zero-diagonal matrix assigning the entry $f[j]$ to the pairs of label $j$. Its restriction as a symmetric **bilinear form** to $H$ is denoted by $C(f)$. Write $R(f)$ for its compression to $W$ and $T(f)$ for its full action on $W$ into $H$ (subtract the mean of the output). As in [2520][mom], both $R$ and $T$ factor through the three-dimensional quotient by $\mathcal F_{\mathbb C}$. We identify forms and compressed operators using the standard bilinear dot product on spaces defined over $\mathbb Q$; in particular the negative all-ones label row gives identity on $W$.

For $f=\sum_i a_i f_i\in F_+$, let $\Gamma(f)$ be the matrix on $K^4$ in (1) obtained by replacing each entry of the physical Gram matrix, expressed on $1,x,y$, by the matching combination of $a_0,a_1,a_2$. We extend scalars to $\mathbb C$. Then
$$
  D(f)_{ab}=(s_a-s_b)^{\mathsf T}\Gamma(f)(s_a-s_b),\qquad
  C(f)(w,w')=-2\pi_+(w)^{\mathsf T}\Gamma(f)\pi_+(w').
                                                               \tag{2}
$$
The analogous formulas on $F_-$ use conjugated coefficients, the other block and $\pi_-$. Both linear matrix families are injective by the first formula and occurrence of every label. Each family, projectivized, is a plane of symmetric matrices, called a net. In each net the physical or conjugate-parameter rows selected in [geometry.md](geometry.md) have rank two and span the corresponding $F_\pm$.

## 2. Moment formula for a product

For a rank-two row $f$ in either net, put $U_f=\operatorname{im}\Gamma(f)$, regarded as a two-dimensional space of linear functionals on that coordinate block. Write $\xi_{f,a}\in U_f^*$ for evaluation at $s_{\pm a}$. The quadratic form $\Gamma(f)$ on the block factors through evaluation on $U_f$, inducing a nonsingular symmetric form $Q_f$ on $U_f^*$. Thus
$$
 q_{f,a}=Q_f(\xi_{f,a},\xi_{f,a}),\qquad
 D(f)_{ab}=q_{f,a}+q_{f,b}-2Q_f(\xi_{f,a},\xi_{f,b}).
$$
With $\circ$ denoting entrywise multiplication, let
$$
              M_{fg}(w)=\sum_a w_a\,\xi_{f,a}\otimes\xi_{g,a}.
$$
If $w,w'\in H$ kill the first moments of both projected coordinate systems, expansion gives
$$
 \begin{split}
 C(f\circ g)(w,w')={}&
        (w\cdot q_f)(w'\cdot q_g)+(w\cdot q_g)(w'\cdot q_f)\\
      &+4(Q_f\otimes Q_g)\big(M_{fg}(w),M_{fg}(w')\big).
 \end{split}                                                     \tag{3}
$$
This holds in particular on $W$, and for two rows in $F_+$ also on $\ker\pi_+$. At $g=f$ the expression factors through the three-dimensional symmetric moment $M_{ff}$, since $w\cdot q_f$ is its trace against $Q_f$. For $f,g$ in the same group, $M_{fg}(w)$ is the restriction of the symmetric form
$$
                 M_\pm(w)=\sum_a w_a s_{\pm a}s_{\pm a}^{\mathsf T}
$$
to $U_f\times U_g$. In particular if $M_{ff}$ and $M_{gg}$ vanish on a weight space, only the tensor term in (3) remains there. All these statements are bilinear identities, with no positivity assumed over $\mathbb C$.

## 3. The two moment gates

The selected rows in each group, specified in [geometry.md](geometry.md), include the original row $\lambda$ in the first group. They have the following properties, proved there:

* If $b_2=[\lambda^{\circ2}]\ne0$ modulo $\mathcal F_{\mathbb C}$, each selected $f$ has $[f^{\circ2}]=\beta_f b_2$, $\beta_f\ne0$.
* If $b_2=0$, then $[f^{\circ2}]=0$ and $M_{ff}|_W=0$ for every selected $f$.

For clarity, here are the compression consequences of [2520][mom] used in [products.md](products.md) and [colors.md](colors.md).

**Nonzero gate.** By §6 there, the moment jumps are $(3,2,5)$ at degrees $(2,3,4)$. On $W$, $R(\lambda^{\circ2})$ has rank three. On its rational radical $N$ of dimension seven the compression of $\lambda^{\circ3}$ has rank two. The restricted compression space on $N$ has dimension exactly two, since the quotient has dimension three, $b_2$ is killed, and identity and the rank-two compression remain. In particular its kernel among label rows is $\mathcal F_{\mathbb C}+\mathbb C\lambda^{\circ2}$, and it has no nonzero form of rank one. Indeed a combination with a nonzero identity coefficient has rank at least $7-2=5$.

**Zero gate.** By §3 there, the compression on $W$ is injective on the quotient and its image is spanned by compressions of mixed products of conjugate rows, each of rank at most four. The first nonzero radial compression has rank at most two. Since identity has rank ten, that rank must be two: complete it by two of the rank-at-most-four generators, which must then each have rank four. Expressing identity in this basis, all coefficients are nonzero. Normalizing by these coefficients gives three projections $P_2,P_A,P_B$ of ranks $2,4,4$ with complementary ranges: the range dimensions sum to ten, and the identity expansion forces the projections to act as identity on their own ranges and zero on the others. Consequently any combination has rank the sum of the ranks used. Every selected mixed product has compression of rank at most four by (3), so its compression is zero or lies on one of the three individual projection lines.

All products of selected rows, including products within one group, suffice to span the zero-gate compression space. Indeed the selected rows span $F_++F_-$, whose products together with the linear summand span all labels by [2520, (3)][mom]. This use of (3) in that note does **not** require products alone to span the entire label space.

The exclusions are completed in the three files indicated in the proof map.

## Reproduction

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). The checks are auxiliary to the analytic proof.

[mom]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[tri]: https://github.com/blakestone-x/math/blob/123e4a38c83336d46cbbc03a10cc2c6c4db062ad/Erdos-132-convex-lattice/six-dimensional-length-span-stabilizer-trichotomy-2524/theorem.md
[real]: https://github.com/blakestone-x/math/blob/aeea18381a3b81126a5fc587a439c2173973ed32/Erdos-132-convex-lattice/nineteen-site-real-conjugates-and-cubic-exclusion-2527/theorem.md
[rot]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-convex-lattice/quadratic-stabilizer-rotation-and-specialization-2529/theorem.md
