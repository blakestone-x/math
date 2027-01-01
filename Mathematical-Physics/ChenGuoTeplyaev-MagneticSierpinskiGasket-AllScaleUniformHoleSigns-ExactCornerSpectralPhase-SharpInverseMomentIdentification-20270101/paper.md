# The complete corner spectral-type phase diagram and sharp inverse-moment identification for all scale-uniform sign holonomies on the infinite Sierpiński gasket

Blake Stone — 1 January 2027

## Abstract

The infinite one-sided Sierpiński lattice allows a different real magnetic holonomy on downward holes of each size, even if all surviving upright unit-triangle signs are fixed. For arbitrary assignments that are uniform within each hole scale, we give the complete pure-point/singular-continuous phase diagram of the normalized corner spectral measure. Each decimation level either contributes a uniformly massive flat eigenvalue branch or has only two moving inverse branches. Infinitely many flat levels imply a purely atomic corner measure; finitely many but at least one give a nontrivial mixture of atomic and singular continuous components; no flat levels give a purely singular continuous measure. There is no absolutely continuous corner component in any of these cases. An exact triangular moment recursion further shows that the local corner measure determines the entire infinite scale-sign sequence. If two assignments first differ at hole scale $n$, their energy moments first differ at order $4\cdot2^n$, with an explicit nonzero difference. This gives a sharp finite-data threshold for identifying magnetic holonomy at a prescribed scale from a single local spectral measure. We make no claim of a global spectral-type classification for arbitrary spatially varying hole signs or of noise-robust inversion from approximate moments.

## 1. Scale-wise uniform but otherwise arbitrary magnetic signs

Take the one-sided infinite gasket graph

$$
 G_0=\text{unit triangle on }0,e_1,e_2,\qquad
 G_{N+1}=G_N\cup(G_N+2^N e_1)\cup(G_N+2^N e_2),\qquad
 G_\infty=\bigcup_{N\ge0}G_N,
 \tag{1}
$$

where $e_1,e_2$ are unit vectors at angle $60^\circ$. All vertices have degree four except the origin, which has degree two. The Hilbert space is degree-weighted $\mathcal H=\ell^2(V,\deg)$ and the magnetic operator in a real sign connection $\omega$ is

$$
 (L^\omega u)(x)=u(x)-\frac1{\deg(x)}\sum_{y\sim x}\omega_{xy}u(y),
 \qquad\omega_{xy}=\omega_{yx}\in\{\pm1\}.
 \tag{2}
$$

The source is Chen–Guo's bounded degree-normalized graph operator [1, (1.4)], not the compact continuum fractal Laplacian. It is self-adjoint with spectrum in $[0,2]$ by the degree-weighted edge-square identity. Let $e_o=\mathbf1_{\{0\}}/\sqrt2$ denote the normalized corner vector.

Choose an upright unit-triangle sign $s_0\in\{\pm1\}$ and an arbitrary infinite sequence of hole signs

$$
 (t_0,t_1,t_2,\ldots)\in\{\pm1\}^{\mathbb N_0}.
 \tag{3}
$$

We prescribe $s_0$ on every surviving upright unit face and $t_j$ on every downward hole of side length $2^j$, including the surviving unit down faces at $j=0$. There are no other restrictions on the sequence. These signs define an actual gauge class on (1): every finite loop is in some finite $G_N$, and its bounded planar face cycles form a basis of the finite cycle space. The old faces remain unchanged under exhaustion, so their signs prescribe a character of the finite cycles of the union. Choose a spanning tree, put sign +1 on tree edges and assign each non-tree edge the value of the character on its fundamental cycle. This realizes the prescription. A different realization with the same bounded-face signs has loop-trivial ratio and is gauge equivalent by integration along paths, with gauge normalized to one at $o$. These facts were also detailed in [3, §1].

This family is strictly larger than the standard two-parameter ambient triangular-lattice half-flux construction: at uniform ambient face signs the larger-hole signs are forced by the products of all elementary ambient faces enclosed, including deleted faces of the ambient lattice. Here the signs of all holes at each scale can be freely chosen, irrespective of the ambient rule. But the family is still more restrictive than arbitrary spatial variation from hole to hole within a single scale.

Define inductively

$$
 s_{n+1}=s_n t_n,\qquad \epsilon_n=s_n t_n=s_{n+1}.
 \tag{4}
$$

Partition fine edges into side-two upright cells. The coarse connection on each side is the fine path product. Its upright unit holonomy is the product of three old upright unit signs and one old central down sign, $s_n^3t_n=s_nt_n$. A coarse downward hole of side length $2^j$ has the same boundary path in the fine graph as the old downward hole of side length $2^{j+1}$, so has sign $t_{n+j+1}$. Rescaling the coarse graph gives exactly (1). Thus the $n$-th coarse operator, denoted $L_n$, has sign $s_n$ and hole sequence $(t_n,t_{n+1},\dots)$. Any needed gauge between the induced and chosen realization preserves the normalized corner vector. In particular the normalized corner measure $\nu_n(B)=\langle e_o,E_{L_n}(B)e_o\rangle$ is well defined at every scale.

Call a level **flat** if $\epsilon_n=+1$, and let

$$
 F=\#\{n\ge0:\epsilon_n=+1\}\in\{0,1,2,\ldots,\infty\}.
 \tag{5}
$$

The name will be justified by the exact constant spectral branch of its local matrix.

## 2. Results

**Theorem 1 (complete local type phase diagram).** In the family (1)–(4), the corner measure $\nu_0$ has the following exact type:

* If $F=\infty$, it is purely atomic (pure point).
* If $0<F<\infty$, it has both nonzero atomic and nonzero singular continuous parts, and no absolutely continuous part.
* If $F=0$, it is purely singular continuous.

More quantitatively, if $F<\infty$ and $\eta$ is the total mass of the singular continuous part of $\nu_0$, then

$$
 3^{-F}\le\eta\le(2/3)^F .
 \tag{6}
$$

In particular the mass bounds include $\eta=1$ at $F=0$. All statements concern the cyclic subspace of the normalized corner vector, and not the full spectral-type multiplicities or compact eigenbasis of arbitrary scale-dependent connections.

**Theorem 2 (exact arbitrary-sequence probability and moment recursion).** For each level let $\mu$ be the coarse energy variable and form the explicit matrices (8) below; the corner law $\nu_n$ is obtained from $\nu_{n+1}$ by their first-coordinate matrix spectral measures. This is an exact nonstationary probability transition for every sequence (3), including all flat and exceptional endpoint branches.

Let $M_r(n)=\int\lambda^r\,\nu_n(d\lambda)$. There are explicit polynomials $P_{r;s_n,t_n}$ with rational coefficients such that

$$
 M_r(n)=\int P_{r;s_n,t_n}(\mu)\,\nu_{n+1}(d\mu),
 \quad \deg P_{r;s,t}\le\lfloor r/2\rfloor,\quad
 [\mu^j]P_{2j;s,t}=(-1/4)^j.
 \tag{7}
$$

Every moment is rational and is computed exactly by a finite recursion to $M_0=1$ and $M_1=1$. In particular the whole moment sequence, and hence the probability measure on $[0,2]$, is uniquely determined by the signs and recursion. No limit of arbitrary unresolved deeper moments enters the finite formula for any fixed $r$.

**Theorem 3 (sharp inverse identification).** The single local measure $\nu_0$ uniquely identifies $s_0$ and the entire sign sequence $(t_n)_{n\ge0}$. Its third moment gives $s_0$ and its fourth then gives $t_0$. More generally the energy moments of orders at most $4\cdot 2^n$ determine every $t_0,\dots,t_n$ and $s_0$.

This threshold is sharp for exact moments: if two sign assignments have the same $s_0$ and first differ at the hole sign $t_n$, then all their energy moments of orders less than $4\cdot2^n$ agree, whereas their moments at order $4\cdot2^n$ differ in absolute value by

$$
 \frac1{32}\,4^{-4(2^n-1)} .
 \tag{8a}
$$

If $s_0$ itself differs, the first difference is at energy moment order 3, of magnitude $1/8$. Formula (8a) is an exact information-resolution result; since its difference becomes extremely small at deep scales it is not a numerical stability or noise-robust measurement claim.

The complete standard ambient half-flux compact basis was established in [2] using Teplyaev's zero-field theorem, with Chen–Guo's earlier pure-point statement credited. A distinct hole assignment with a purely singular continuous normalized corner law and exact selfsimilar inverse branches was established in [3]. The present theorem treats the full sequence family rather than two special examples, and derives an inverse recovery statement not needed for either earlier proof.

## 3. Exact one-step law, for all signs and at all spectral values

Partition at one level into old vertices and the new triple of each side-two cell. Write the degree-weighted operator as $\begin{pmatrix}I&B\\B^*&D\end{pmatrix}$. The old degrees before and after restriction are exactly $d(a)=2m(a)$, where $m(a)$ is the number of side-two cells at the old corner (one at the origin, two elsewhere). Every new degree is four. This gives an old row factor $1/d(a)$ and a new row factor $1/4$ in the respective signed adjacency blocks.

At this level write $s=s_n$, $t=t_n$, $\epsilon=st$. Gauge each independent new triple so that its three internal edge signs equal $t$. The local new block is $D=\delta_0P_0+\delta_1P_1$, with $\delta_0=1-t/2$, $\delta_1=1+t/4$, and $P_0,P_1$ the orthogonal constant and sum-zero-plane projectors (direct summed over the triples).

As established directly in [2, (14)], and derived here in summary, the residue-free weighted corner coupling identities are
$BP_iB^*=k_i(L_{n+1})$, with all coefficients affine:

$$
 H_{s,t}(\mu)=
 \begin{pmatrix}1&\sqrt{k_0(\mu)}&\sqrt{k_1(\mu)}\\
 \sqrt{k_0(\mu)}&\delta_0&0\\
 \sqrt{k_1(\mu)}&0&\delta_1\end{pmatrix},
 \quad
 \begin{array}{c|cc}
 \epsilon &k_0(\mu)&k_1(\mu)\\ \hline
 +1 &(3-2\mu)/6&\mu/12\\
 -1 &0&(2-\mu)/4.
 \end{array}
 \tag{8}
$$

Indeed the two incident midpoint edges at any old corner have sign product $st=\epsilon$, so their local corner map is a diagonal row-sign matrix times $M_\epsilon$, where $(M_\epsilon v)_i=v_{i+1}+\epsilon v_{i-1}$ in cyclic opposite-midpoint labels. The local products $M_\epsilon P_iM_\epsilon^T$ are respectively $4P_0,P_1$ for $\epsilon=+1$ and $0,3P_1$ for $\epsilon=-1$. Each old diagonal gets factor $m(a)/(4d(a))=1/8$, and each off-diagonal coarse edge gets the factor $1/(4d(a))$ multiplied by its local product entry. The path sign through the middle vertex of a coarse edge is the product of the two respective row signs times $\epsilon$. Substituting gives (8). The exact same diagonal coefficient holds at the origin by $d=2m$. This proof does not require a spectral parameter inverse or a complete eigenbasis of the coarse operator.

The operators $Q_i=BP_iB^*=k_i(L_{n+1})$ are positive. When $\epsilon=+1$, positivity of $Q_0$ implies $\sigma(L_{n+1})\subset[0,3/2]$. When $\epsilon=-1$ we use its universal bound $[0,2]$. Hence the square roots in (8) are real over the relevant spectrum.

Here is a precise reduction valid for arbitrary coarse spectral type, including possible kernels of $Q_i$. The polar decomposition of $P_iB^*$ has initial space $(\ker Q_i)^\perp$ and final space $\overline{\operatorname{ran}P_iB^*}$ in the new triple sector, and its partial isometry identifies those two spaces. Their complements in the new sector are exactly $P_i\mathcal H_n\cap\ker B$. These complements reduce the full operator and have energy $\delta_i$. Under the polar identification the old space plus the two ranges is the operator matrix (8) with $\mu=L_{n+1}$, restricted to $\mathcal H_o\oplus(\ker Q_0)^\perp\oplus(\ker Q_1)^\perp$. In the enlarged space $\mathcal H_o^{\oplus3}$ the omitted copies of $\ker Q_i$ are decoupled reducing eigenspaces at $\delta_i$, so they have no effect on the first-coordinate spectral measure. In particular we may use the full matrix (8) even at a scalar energy with $k_i(\mu)=0$: the artificial decoupled coordinate contributes zero first-coordinate spectral weight. This avoids any ambiguity at the exceptional energies.

Let $T_{s,t}$ be the positive linear probability-preserving operator on measures obtained by integrating the first-coordinate spectral measure of (8) against a measure of coarse energies in the admissible interval. The spectral theorem for $L_{n+1}$ gives exactly, for every continuous $h$,

$$
 \int h(\lambda)\,\nu_n(d\lambda)
 =\int [h(H_{s_n,t_n}(\mu))]_{11}\,\nu_{n+1}(d\mu),
 \qquad \nu_n=T_{s_n,t_n}\nu_{n+1}.
 \tag{9}
$$

Here 11 means the first coordinate corresponding to the old vector. This follows first for polynomials by matrix functional calculus, then for continuous functions by uniform approximation. It determines an equality of finite Borel measures. The coarse origin vector has the same normalization and gauge choice, so no site or phase factor is missing.

### 3.1. Flat levels: one constant branch and two regular moving branches

Suppose $\epsilon=+1$. For $t=+1$, the three scalar eigenvalues of (8) are

$$
 \lambda_f=3/2,\qquad
 \lambda_\pm(\mu)=\frac{5\pm\sqrt{25-16\mu}}8,\qquad 0\le\mu\le3/2 .
 \tag{10}
$$

Direct expansion of the determinant gives
$\det(\lambda I-H)=(\lambda-3/2)(4\lambda^2-5\lambda+\mu)/4$.
The leading factor is a truly constant spectral branch even though the coarse energy varies. The other two eigenvalues are distinct (their discriminant is at least one); both are separated from $3/2$ (they lie in $[0,5/4]$). For $t=-1$, the corresponding matrix is $2I-JH_{+}(\mu)J$ with $J=\operatorname{diag}(1,-1,-1)$ and $H_+$ the $t=+1,\epsilon=+1$ matrix. Thus all energies in (10) are reflected by $\lambda\mapsto2-\lambda$, with all first-coordinate spectral weights unchanged. The constant branch is therefore

$$
 \lambda_f=1+t/2.
$$

Its spectral weight is obtained from a normalized eigenvector of (8): choose first coordinate one, and the other two coordinates $\sqrt{k_i}/(\lambda_f-\delta_i)$. Both denominators are nonzero. For $t=+1$ their absolute values are $1,1/4$, and the reflected case has the same absolute values. Hence its squared normalized first-coordinate weight is

$$
 w_f(\mu)=\frac1{1+k_0(\mu)+16k_1(\mu)}
         =\frac1{3/2+\mu},\qquad
      \frac13\le w_f(\mu)\le\frac23 .
 \tag{11}
$$

This identity includes endpoint couplings equal to zero. At $\mu=0$ the decoupled plane coordinate contributes zero first weight; at $\mu=3/2$ the decoupled constant coordinate does the same. These phantom rows may appear in the full matrix but not in the first-coordinate measure. The actual nonzero flat branch always has the weight (11).

All other weights are the first-coordinate projector weights of the two simple branches in (10) or their reflections; thus they are continuous nonnegative functions summing to $1-w_f(\mu)$. The two moving maps are injective and Lipschitz with Lipschitz inverses on the admissible interval: differentiate (10), obtaining absolute derivatives $1/\sqrt{25-16\mu}$ between $1/5$ and 1. No branch crossing or additional degeneracy occurs even at endpoints. We may decompose the probability transition as

$$
 T_{s,t}=F_{s,t}+N_{s,t},\quad
 F_{s,t}\xi=\left(\int w_f(\mu)\,\xi(d\mu)\right)\delta_{\lambda_f}
 \tag{12}
$$

for any finite positive measure $\xi$ in the admissible interval, where $N_{s,t}$ transports along the two moving branches with their weights. In particular

$$
 \frac13\|\xi\|\le\|N_{s,t}\xi\|\le\frac23\|\xi\|,
 \quad
 \frac13\|\xi\|\le\|F_{s,t}\xi\|\le\frac23\|\xi\|,
 \tag{13}
$$

where $\|\cdot\|$ denotes mass for positive measures.

### 3.2. Moving-only levels

Suppose $\epsilon=-1$, so $k_0=0$ and the first-coordinate problem reduces to two coordinates, with matrix $\begin{pmatrix}1&\sqrt{k_1}\\\sqrt{k_1}&1+t/4\end{pmatrix}$. Its two eigenbranches on $\mu\in[0,2]$ are

$$
 \lambda_\pm(\mu)=\frac{2+t/4\pm\Delta(\mu)}2,\qquad
 \Delta(\mu)=\sqrt{1/16+2-\mu}.
 \tag{14}
$$

They are distinct with absolute derivatives $1/(4\Delta(\mu))\in[1/\sqrt{33},1]$, and their first-coordinate weights are

$$
 w_\pm(\mu)=\frac12\mp\frac{t}{8\Delta(\mu)} .
 \tag{15}
$$

The weights are nonnegative, continuous and sum to one; when $\mu=2$ one may vanish but the two branches remain distinct. Thus the probability transition has no flat branch. Put $F_{s,t}=0$, $N_{s,t}=T_{s,t}$ in this case, so $\|N_{s,t}\xi\|=\|\xi\|$.

A nonflat transition always maps atomic measures to atomic measures (each atom has at most two image points). It maps a nonatomic measure to a nonatomic measure: the preimage of a point under each moving branch is empty or a singleton, of zero measure, and weighting does not change that conclusion. A singular measure supported on a null set is mapped to a singular measure, since every moving branch is Lipschitz on its compact admissible interval and maps null sets to null sets. In particular singular continuous measures stay singular continuous under all nonflat branches, and the transported mass of any such measure satisfies exactly the bounds in (13) or is unchanged at a moving-only level. A flat transition sends every finite positive measure to one atomic measure. These facts hold without any assumption on overlap of images of different depths; a finite positive sum of nonatomic singular measures remains nonatomic singular, irrespective of overlapping supports.

## 4. Proof of the complete corner type phase diagram

### 4.1. A finite number of flat levels

If $F<\infty$, from some depth onward all levels have $\epsilon_n=-1$. Relation (4) then gives $s_{n+1}=-1$ at each such level, so, starting one level later, $s=-1,t=+1$ at every remaining scale. This is exactly the fixed-hole connection B of [3]: all upright unit faces sign -1, all downward holes sign +1, selfsimilar at all scales. Its normalized corner measure was proved in [3, Theorem 1] to be purely singular continuous, with zero atoms and total mass one. Specifically it is the unique invariant probability of the inverse quadratic branch system there, on a Lebesgue-null Cantor set. That theorem is used only for this eventually constant tail, where all its assumptions match.

Apply the finite recursion (9) from that tail back to the original level. A moving-only level preserves singular-continuous mass, and an originally atomic measure remains atomic. At a flat level, (11)–(13) split the incoming singular continuous component of mass $a$ into an atomic positive component and a remaining singular continuous component of mass between $a/3$ and $2a/3$. At any subsequent earlier transition previously present atomic mass is not lost: each probability transition transports an atom to finitely many atoms with total original mass. Therefore after the $F$ flat transitions the singular-continuous mass satisfies exactly (6); there is no absolutely continuous part. If $F>0$, the bound forces positive singular-continuous mass and positive atomic mass. If $F=0$, the tail measure is transported only by moving branches and remains purely singular continuous of mass one. This proves both finite cases of Theorem 1.

### 4.2. Infinitely many flat levels

Suppose $F=\infty$. For any finite depth $N$ the exact probability recursion gives

$$
 \nu_0=T_{s_0,t_0}T_{s_1,t_1}\cdots T_{s_{N-1},t_{N-1}}\nu_N .
 \tag{16}
$$

Expand each transition as $F+N$ in (12) (the letter $N$ for the nonflat transition is unrelated to the depth index in this formula). Every term of the resulting finite sum of positive measures with at least one flat transition is finitely supported: that transition collapses whatever probability entered it to one point, and every earlier transition transports a finite set to a finite set. The one term with no flat transition has mass at most $(2/3)^{F_N}$, where $F_N=\#\{0\le n<N:\epsilon_n=+1\}$, by iterative application of (13), and it has no further constraints here. Thus for each $N$ there is a finite atomic submeasure of the actual probability $\nu_0$ with total mass at least $1-(2/3)^{F_N}$.

Take the union of these finite supports over all positive integers $N$. It is countable, and its $\nu_0$ measure is at least $1-(2/3)^{F_N}$ for every $N$. Since $F_N\to\infty$, the countable union has mass one. Therefore $\nu_0$ is purely atomic. This proves the infinite case without assuming that the spectral types at deep levels are already known, that the flat weights are independent of incoming energy, or that the finite-level atomic submeasures are nested. In particular no unproved interchange of infinite products and probabilities is involved.

Combining §§4.1–4.2 proves Theorem 1. It classifies every possible scale-uniform sign sequence (3), as \(F\) takes one of these three possibilities. It neither requires nor gives a global classification of spectral measures for vectors other than the normalized corner state.

## 5. Exact moment recursion, polynomial structure and the first signs

### 5.1. The triangular structure

For each integer $r\ge0$ define

$$
 P_{r;s,t}(\mu)=[H_{s,t}(\mu)^r]_{11}.
 \tag{17}
$$

A matrix-product term in this entry follows a length-$r$ closed index walk from the first index back to itself. The other two indices are leaves of a star: there is no matrix element connecting them to each other. Each excursion from the first index to leaf $i$ and back uses two off-diagonal factors $\sqrt{k_i}$, with any number of diagonal stays on that leaf contributing constants $\delta_i$. Thus the pair contributes $k_i(\mu)$ multiplied by a rational constant independent of $\mu$. Diagonal stays at the first index contribute 1. There can be at most $\lfloor r/2\rfloor$ excursions, and each $k_i$ is affine with rational coefficients. This proves that (17) is a polynomial in $\mu$ of degree at most $\lfloor r/2\rfloor$, rational coefficients, despite the square roots in (8). The conclusion remains valid for a vanished leaf, because then all terms visiting it are identically zero.

When $r=2j$, the terms attaining degree $j$ must make exactly $j$ excursions and have no diagonal stays. Each excursion independently chooses one leaf, so their entire sum is

$$
 [k_0(\mu)+k_1(\mu)]^j
   =\left(\frac{2-\mu}{4}\right)^j .
 \tag{18}
$$

All other terms have lower degree. Its leading coefficient is $(-1/4)^j$, nonzero, uniformly in the signs. This proves (7)'s polynomial assertion.

By (9) the moment at level $n$ is the expectation of (17) under $\nu_{n+1}$, a rational linear combination of the moments of order at most $\lfloor r/2\rfloor$ at the next level. For every level the zero-th moment is one and the first moment is one (the first diagonal of (8), also the exact diagonal at the normalized corner). Recursing for any fixed $r\ge2$ repeatedly halves the highest needed order until only those universal base moments remain. Thus at most $\lfloor\log_2 r\rfloor$ layers of the sign sequence are needed in this generic recursion. Every resulting moment is exactly rational. There is no terminal unknown moment or convergence issue. Since probability measures on $[0,2]$ are determined by their moments (polynomials are uniformly dense in continuous functions), this also gives a unique full measure consistent with the arbitrary-sequence identities (9). This proves Theorem 2.

For the inverse, suppose the local sign pair at level $n$ is known. For $j\ge1$ the even moments satisfy

$$
 M_{2j}(n)=(-1/4)^j M_j(n+1)
       +\sum_{\ell<j} a_{j,\ell}(s_n,t_n)M_\ell(n+1),
 \tag{19}
$$

where the lower coefficients are explicitly obtained from (17). Starting with $M_0(n+1)=1$, this triangular linear system reconstructs every coarse moment to order $J$ from the even moments through order $2J$ of the fine measure. All coefficients are exact rationals. We will identify the signs first using moments of orders only three and four, making this inversion unambiguous.

### 5.2. Universally fixed first four moments

Write $K(\mu)=k_0(\mu)+k_1(\mu)=(2-\mu)/4$, and $a_0=-1/2$, $a_1=1/4$ so that $\delta_i=1+t a_i$. The first coordinate of (8) immediately gives $P_1=1$ and $P_2=1+K$. Since the coarse mean is one at every level,

$$
 M_1(n)=1,\qquad M_2(n)=5/4 .
 \tag{20}
$$

Using the first row and first column of the squared matrix in (8) gives the exact identities

$$
 P_3=1+3K+t\sum_i a_i k_i,\qquad
 P_4=(1+K)^2+\sum_i k_i(1+\delta_i)^2
     =1+6K+K^2+4t\sum_i a_i k_i+\sum_i a_i^2k_i.
 \tag{21}
$$

Under the coarse measure, $\mathbb E\mu=1$, $\mathbb E\mu^2=5/4$. Therefore $\mathbb E K=1/4$ and $\mathbb E K^2=5/64$. From (8),

$$
 \mathbb E\sum_i a_i k_i=-\epsilon/16,\qquad
 \mathbb E\sum_i a_i^2k_i=(2+\epsilon)/64.
 \tag{22}
$$

For verification, at $\epsilon=+1$ the two expected $k$ values are $1/6,1/12$, giving $-1/12+1/48=-1/16$ and $1/24+1/192=3/64$. At $\epsilon=-1$ they are $0,1/4$, giving $1/16$ and $1/64$. Since $t\epsilon=s$, equations (21),(22) yield the exact two sign-reading formulas

$$
 M_3(n)=\frac74-\frac{s_n}{16},\qquad
 M_4(n)=\frac{167+\epsilon_n-16s_n}{64}.
 \tag{23}
$$

For clarity the fourth moments in the four $(s,t)$ cases are

$$
 \begin{array}{c|cccc}
 (s,t)&(+,+)&(+,-)&(-,+)&(-,-)\\ \hline
 M_3&27/16&27/16&29/16&29/16\\
 M_4&19/8&75/32&91/32&23/8 .
 \end{array}
 \tag{24}
$$

The values are independent of the larger remaining hole signs; no prior deeper spectral type is used. They are exactly the moments of the normalized corner vector, with its degree-two boundary normalization preserved in §3. In particular a local third moment uniquely determines $s_n$, and then a local fourth moment uniquely determines $\epsilon_n$, hence $t_n=s_n\epsilon_n$.

## 6. Sharp inverse identification

The reconstruction algorithm is now exact. Given all moments of $\nu_0$, read $s_0,t_0$ from (23). Apply (19) to determine the coarse moments uniquely. Then read $s_1,t_1$ from those, and repeat. (The recovered $s_1=s_0t_0$ provides a consistency check and is not an additional unknown.) If only moments up to order $4\cdot2^n$ are supplied, the first triangular inversion determines coarse moments up to order $4\cdot2^{n-1}$, and so forth until there are at least four moments at depth $n$. Thus one recovers through $t_n$ exactly. This is injective recovery of the entire scale-wise uniform sign sequence from the single corner spectral measure.

We prove the sharp statement on the first different moment and its magnitude. Suppose two assignments have the same $s_0$ and first differing hole sign at depth $n$. By (4), all sign pairs at earlier levels are identical and $s_n$ is identical. At depth $n$ the local measures agree through moment order three by (20),(23), including order zero. Their fourth moments differ by $2/64=1/32$ in magnitude because $\epsilon_n=s_nt_n$ flips sign. At any earlier level whose local sign pair is identical for the two assignments, suppose the two measures at its next coarser level first differ at moment order $j$. Formula (17) has degree at most $\lfloor r/2\rfloor$ for order $r$. Hence every finer moment of order $r<2j$ agrees. For order $2j$, formula (19) gives an actual difference of $(-1/4)^j$ times the difference of the two order-$j$ coarse moments: all the lower moments agree and the leading coefficient is nonzero. This proves both the exact first differing order and the exact magnitude multiplier.

Starting with $j=4$ at depth $n$ and repeating through $n$ earlier steps, the first differing order is $4\cdot2^n$ and the magnitude multiplier is

$$
 \prod_{k=0}^{n-1}4^{-4\cdot 2^k}
     =4^{-4(2^n-1)} .
$$

Combined with the initial magnitude $1/32$ this is (8a). If $s_0$ differs, (20),(23) instead give agreement through order two and first difference at order three of magnitude $2/16=1/8$. This establishes the sharp moment threshold and proves Theorem 3.

The inversion theorem is about exact arithmetic information and minimal moment order, not necessarily a feasible noisy experiment at large scale. Indeed the gap (8a) decays exponentially in $2^n$, a precise warning about precision demands. No numerical conditioning guarantee beyond the exact nonzero difference is implied.

## 7. Relation to the standard ambient half-flux cases

For an ambient elementary half-flux connection, the coarse sign update is $(s,t)\mapsto(st,st)$ rather than the arbitrary shifted hole rule (4). Thus after at most two steps both local signs are +1 forever, giving infinitely many flat levels. Theorem 1 correctly predicts a purely atomic corner measure in these standard models, but does not replace the stronger compact-eigenbasis theorem [2]. The fixed-hole counterexample [3], with $s_0=-1$ and all $t_n=+1$, has no flat levels and therefore purely singular continuous corner type. A scale sequence with a finite positive number of flat levels has genuinely mixed atomic and singular continuous measures at that same vertex. These distinctions exist on the same degree-normalized graph with the specified real face holonomies.

All three regimes are realized. An all-positive assignment has $F=\infty$. The fixed-hole negative-upright, positive-hole assignment has $F=0$. For a finite positive number $F=m$, choose $s_0=+1$, $t_n=+1$ for $0\le n<m$, $t_m=-1$, and $t_n=+1$ for $n>m$. Then exactly the first $m$ levels are flat, after level $m$ the upright sign is -1 forever, and the remaining levels are moving-only. This construction realizes every finite count and hence every type in the theorem, including quantitative positive mass of each singular component in the mixed regime.

No statements have been made about a complete global basis or decomposition for these general scale-varying assignments, about arbitrary spatially heterogeneous hole data, or about continuous magnetic fields outside the discrete gasket. The inverse result assumes scale uniformity and the exact corner measure of the normalized graph operator.

## References

[1] J. P. Chen and R. Guo, Spectral decimation of the magnetic Laplacian on the Sierpiński gasket: Solving the Hofstadter–Sierpiński butterfly, Communications in Mathematical Physics 380 (2020), 187–243, arXiv:1909.05662, https://arxiv.org/abs/1909.05662. The source local four half-flux decimation polynomials and standard ambient pure-point statements are prior. We do not claim those polynomials as new. The present type diagrams concern other specified large-hole prescriptions and their normalized corner measures, which are not resolved by the fixed ambient two-parameter iteration.

[2] B. Stone, Complete finite-support spectral resolution at all half-flux values of the infinite magnetic Sierpiński gasket, 1 January 2027, companion manuscript, https://github.com/blakestone-x/math/blob/9640b3d886b65713beb015491f0e715ff57c9cc0/Mathematical-Physics/ChenGuoTeplyaev-He-MagneticSierpinskiGasket-HalfFlux-CompleteCompactEigenbasis-ExactSpectralResolution-20270101/paper.md. Its one-step residue-free weighted block identities and standard ambient complete finite-support basis theorem are directly credited. Teplyaev's established zero-flux lattice compact-eigenbasis theorem and Chen–Guo's Corollary 1.3 pure-point/multiplicity statements are prior.

[3] B. Stone, Identical unit half-fluxes, different magnetic spectral types on the infinite Sierpiński gasket, 1 January 2027, companion manuscript, https://github.com/blakestone-x/math/blob/b2e1cfe52288059f2754eadd18c1c84cb3b4e4af/Mathematical-Physics/ChenGuoTeplyaev-MagneticSierpinskiGasket-SameUnitHalfFlux-DifferentLargerHole-Holonomy-SingularContinuousCornerMeasure-20270101/paper.md. Its selfsimilar fixed-hole assignment $s=-1,t_j=+1$ for all $j$, exact inverse-branch corner probability and purely singular continuous theorem supply the terminal case of §4.1. The present sequence theorem extends that particular example and adds sharp inverse moment identification. He WRS-P003957's unrelated general negative opposite-flux finite-support result, and Chen–Teplyaev's classical half-line singular continuous spectral-decimation construction arXiv:1509.08875, are credited in [3]. The novelty scope is restricted to arbitrary scale-uniform real hole signs and their exact local corner measure/inverse moments.


## Reproducibility and independent audit

The exact local transition, including zero-coupling endpoints and reflected branches, the finite/infinite flat-level probability decomposition, the leading polynomial coefficient, the four sign-reading moments, triangular inversion and first-difference multiplier were independently reconstructed in two separate mathematical reviews. The script `GasketScaleMomentDiagnostic-20270101.py` computes bounded-face sign assignments by exact binary linear algebra on $G_5$ and evaluates the degree-weighted normalized corner moments using rational arithmetic. It reproduces the four cases of (24), and for first differing hole scales 0, 1, 2 verifies agreement through moments 3, 7, 15 respectively and the first differences of magnitude $1/32$, $1/8192$, $1/536870912$, respectively. All moment walks used are within the finite graph before reaching its outer corners at distance 32. The output is `GasketScaleMomentDiagnostic-20270101.txt`. The diagnostic is not needed in the proof. Source SHA-256 `ff30481c69faa7f4602a629e54b712fe5d679c188ec0db34c58890863732267b`, output SHA-256 `213a6bea839478b24f072c3d3482d7bd0c059645da6083a72aa352b6ac9d6dee`.
