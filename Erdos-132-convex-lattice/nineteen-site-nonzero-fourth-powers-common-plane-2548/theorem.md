# A common plane from fourth moments at nineteen sites

Let $P=\{p_a:1\le a\le19\}$ consist of nineteen distinct planar sites realizing exactly nine positive distances. Let $\lambda\in\mathbb R^9$ list the distinct **squared** distances in any order. Put
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_j\},\qquad
 V=\operatorname{span}_{\mathbb Q}(P-P).
$$

**Theorem.** Suppose $\dim_{\mathbb Q}L=6$ and $\dim_{\mathbb Q}V=8$. Then for every $c\in\mathbb Q^9$,
$$
                 \sum_j c_j\lambda_j=0
          \quad\Longrightarrow\quad \sum_j c_j\lambda_j^2=0 .
$$

Equivalently, these hypotheses with **nonzero fourth-power class** are impossible. There is no assumption on the multiplicities. We treat only this gate; we do not use any exclusion for the complementary zero class. No larger rational affine dimension or lower squared-length rank is excluded here. This is not a solution of [Erdős–Pach #132](https://www.erdosproblems.com/132). No priority is claimed.

## Proof map

We argue by contradiction. Six embedded coordinate planes $U_i$ span an eight-space. A common rank-three Schur correction produces six four-dimensional supports $S_i$ containing the respective $U_i$. The rest of the proof has three parts:

1. [Moment cancellation](moments.md) constructs a common two-plane $R$ with $S_i=U_i\oplus R$ for all $i$. A zero-correction exception would put the squared-length ratios in a multiquadratic field.
2. [Quintics](quintics.md) rules out $S_i=S_j$ whenever $U_i\cap U_j=0$. Four degree-five relations would force a circle containing at least thirteen sites.
3. [Projected relations](supports.md) uses the first two results and the four-dimensional space of relations among the six planes to obtain the contradiction. It treats equal projected kernels, including both types of three-pair systems.

## 1. Six embedded planes

Translate and scale so that a site is the origin and $L$ is a real degree-six field $K$, by [2532][field]. This preserves the hypotheses and the nonzero class. The field of ratios of squared distances is then $K$: after dividing by one nonzero label the labels still span $K$. We recall the construction from [2539, §§1–2][nine], but here the rational dimension of $V$ is **eight**, not nine.

Take the rational zero-sum space $H=\mathbf1^\perp$ on the sites. In it let
$$
       W=\{w\in H:\textstyle\sum_a w_a p_a=0\},\qquad
       X=H/W,\qquad Y=\operatorname{ann}_{H^*}(W)=X^* .
$$
Thus $\dim W=10$, $\dim X=\dim Y=8$. Extend these spaces to $\mathbb C$ after taking the rational kernel. We use symmetric bilinear forms; a covector in $H^*$ is a vector of site values modulo constants, also called a centered evaluation.

In coordinates on two real-independent site differences, the site columns $s_a$ and the nonsingular basis Gram matrix $J$ have entries in $K$, by polarization and inversion. Such differences exist since nineteen collinear sites have at least eighteen positive distances. Let $\sigma_i$ for $1\le i\le6$ be the six embeddings, with $\sigma_1$ physical. The maps
$$
                     \pi_i(w)=\sum_a w_a\sigma_i(s_a)
$$
on $H$ descend to $X$. Together they identify $X$ with an eight-dimensional subspace of $\bigoplus_{i=1}^6 B_i$ where $B_i=\mathbb C^2$: the power-basis evaluation matrix of $K$ is invertible by separability, so the embeddings identify $K^2\otimes_{\mathbb Q}\mathbb C$ with the whole block sum. Each $\pi_i$ is onto by the choice of basis differences. Put
$$
               U_i=\pi_i^*(B_i^*)\subset Y,\qquad
                         \Delta_i=\ker\pi_i\subset X .
$$
The six planes $U_i$ span $Y$. The Galois group of a splitting field acts semilinearly and transitively on the indices, preserving the displayed subspace because rational inputs give fixed tuples under the combined coefficient and index action.

Let $D(f)$ be the zero-diagonal matrix for label row $f$, assigning entry $f[j]$ on every pair of label $j$. Write $C(f)$ for its bilinear form restricted to $H$. Put
$$
 f_i=\sigma_i(\lambda),\quad h_i=f_i^{\circ2},\quad
                G_i=C(f_i),\quad H_i=C(h_i),
$$
where $\circ$ denotes entrywise operations. Then
$$
              G_i(w,w')=-2\pi_i(w)^{\mathsf T}
                                  \sigma_i(J)\pi_i(w').       \tag{1}
$$
Thus $G_i$ belongs to $\operatorname{Sym}^2 U_i$, of rank two on $X$. The $f_i$ form a basis of $\mathcal F_{\mathbb C}$ where $\mathcal F$ is the rational space of rows evaluating rational-linear functionals on $K$ at the nine labels. This follows again from the embedding matrix since the labels span $K$. In particular $C(\mathcal F_{\mathbb C})$ kills $W$ on all of $H$.

## 2. The rank-three moment and Schur data

The class $b_j$ of $\lambda^{\circ j}$ modulo $\mathcal F_{\mathbb C}$ is taken in a three-dimensional quotient. The failure of the asserted implication says exactly $b_2\ne0$, since the rational relations among the labels annihilate exactly $\mathcal F$ over $\mathbb Q$. Let
$$
 T_j(w)=C(\lambda^{\circ j})(w,-)\in H^*,\qquad w\in W ,
$$
be the full centered action. Let $W_l\subset W$ kill all physical polynomial evaluations of degree less than $l$, first on real weights and then complexified.

Here are the precise consequences of [2520, §§1, 2, 4, 6][mom] for $q=10$, $b_2\ne0$:

* $b_2$ is a rational direction. The rank of $H_1$ on $W$ is three and its radical there is the rational space $W_3$ of dimension seven. Also $T_2(W_3)=0$.
* Modulo the line of $b_2$, $b_3$ is a nonzero rational direction. The compression of $T_3$ on $W_3$ has rank two and radical $W_4$ of dimension five. Hence $W_4$ is rational, and $T_3$ on $W_3$ is rational up to scale because $T_2$ vanishes there.
* The degree-four jump on $W_4$ is five. Thus its five fourth moments are independent.

For each $i$ let $\mathcal P_{l,i}$ be the space of degree-at-most-$l$ polynomial evaluations in the two block coordinates of the sites, including constants, and put $\overline{\mathcal P}_{l,i}=\mathcal P_{l,i}/\mathbb C\mathbf1\subset H^*$. The full fourth moments imply that no nonzero polynomial of degree at most four vanishes on the physical sites. Otherwise multiply by a monomial to reach degree four and evaluate against $W_4$ to get a nontrivial dependence. Thus $\dim\mathcal P_{l,i}=\binom{l+2}{2}$ for $0\le l\le4$, first physically and then by conjugating evaluation ranks. Also
$$
              \mathcal P_{4,i}=\mathcal P_{3,i}\oplus W_4 .     \tag{2}
$$
For this last assertion, inclusion of $W_4$ in $\mathcal P_{4,i}$ is needed; we prove it in [Moment cancellation, §1](moments.md). Only the dimensions are used in this file.

Choose a rational label row $b$ representing the direction of $b_2$. For $\eta_1\in K^\times$, $\eta_i=\sigma_i(\eta_1)$ we then have
$$
                h_i/\eta_i=b+\sum_j c_{ij}f_j .                \tag{3}
$$
Indeed the quotient has rational coordinates, so its scalar $\eta_1$ belongs to $K$. Uniqueness shows the coefficients $c_{ij}$ respect the Galois action on both indices.

Let $D$ complement $W_3$ in $W$ over $\mathbb Q$. The common rank-three correction and the resulting forms are
$$
 \begin{aligned}
  S_*&=C(b)_{-,D}\big(C(b)_{D,D}\big)^{-1} C(b)_{D,-},\\
  A_i&=H_i/\eta_i-S_*=A_0+\sum_j c_{ij}G_j,\qquad
                                  A_0=C(b)-S_* .               \tag{4}
 \end{aligned}
$$
The subscripts use a basis of $D$ for the indicated rows and columns. All $H_i/\eta_i$ agree on $W\times H$ with $C(b)$ by (1) and (3). The $D$ block is nonsingular; removing $S_*$ eliminates these rows and columns, while $W_3$ was already killed on all of $H$. Hence the $A_i$ are forms on $X$. The correction is rational, with image
$$
                        \mathcal B=T_2(W)\subset H^* ,
$$
a rational three-space.

In physical orthonormal coordinates $x,y$, write $t=x^2+y^2$, $a_1=x^2-y^2$, $a_2=2xy$. In centered site values the fourth-power form is
$$
 H_1=4t\otimes t+2a_1\otimes a_1+2a_2\otimes a_2
          -4(x\otimes xt+xt\otimes x+y\otimes yt+yt\otimes y).  \tag{5}
$$
This follows by expanding the squared Euclidean distance twice; terms depending on just one endpoint disappear on $H\times H$. The seven functions in (5) are independent modulo constants by degree-three injectivity. The coefficient matrix is nonsingular, so $H_1$ has rank seven. On the preimage in $H$ of $\Delta_1$ its restriction has rank at most three since only the three quadratic terms survive. Conjugating minors gives both rank statements at every embedding, without any positivity claim there.

Subtracting the Schur correction removes three units of rank both globally and on the preimage of each corresponding $\Delta_i$, as $D$ lies in all these preimages. Consequently
$$
              \operatorname{rank} A_i=4,\qquad
                         A_i|_{\Delta_i\times\Delta_i}=0 .      \tag{6}
$$

## 3. The support four-spaces

Write $S_i=\operatorname{im} A_i\subset Y$. From (6), in a basis of $Y$ starting with a basis of $U_i$ the matrix of $A_i$ has shape
$$
                       \begin{pmatrix} *&M\\ M^{\mathsf T}&0\end{pmatrix},
                      \qquad M\text{ of size }2\times6 .
$$
The lower block row must have rank at least two since the whole rank is four. So $M$ has rank two. It follows that $S_i$ contains $U_i$, and that $A_i+cG_i$ has that same image and rank four for **every** scalar $c$: the image is the sum of the first plane and the range of the lower left block. In particular $A_i$ is in both $\operatorname{Sym}^2 S_i$ and the space of quadratics all of whose terms have a factor from $U_i$.

By (4) and the rank sum $7=3+4$, the image of $H_i$ is exactly $\mathcal B\oplus S_i$. In the physical plane $S_1$ therefore consists of evaluations built from the seven functions in (5). Its leading cubic parts lie among the circular cubics, that is the span of $xt,yt$.

The remaining proof follows the three files in the proof map. The relevant conclusions are obtained separately: [moments](moments.md) gives $S_i=U_i\oplus R$ simultaneously, [quintics](quintics.md) forbids equal $S_i$ at independent $U_i$, and [supports](supports.md) shows that these assertions cannot both hold.

## Reproduction

Run **python3 -IB verify.py** with assertions enabled and compare [replay.txt](replay.txt). All calculations in the proof are analytic; the script checks auxiliary formulas and small incidence cases.

[mom]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[field]: https://github.com/blakestone-x/math/blob/28c7bbe4e252bfd8a406308928e3c5ad0a44b5a6/Erdos-132-convex-lattice/nineteen-site-quadratic-stabilizer-exclusion-2532/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/0c9d0e257623902dc417f15419cafaacfbe76e4f/Erdos-132-convex-lattice/nineteen-site-degree-six-field-affine-rank-nine-exclusion-2539/theorem.md
