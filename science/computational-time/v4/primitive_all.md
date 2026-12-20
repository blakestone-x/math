# Classification for any fixed number of indivisible signals

**Supplement to primitive.md.** The simultaneous condition there selects entire matrix families. The number of stages fixes their sizes. We use Vinberg's representation and the T-algebra axioms in Kong, Tunçel and Xiu [1, Definition 2.3, Theorem 2.4 and equations (2)–(3)].

**Theorem.** Fix an integer $k\ge2$ and a proper homogeneous cone of dimension at least two. Both the cone and its dual admit positive measures on extreme rays whose $k$th convolution powers are uniform volume if and only if, up to linear coordinates, the cone is one of

- complex Hermitian positive semidefinite matrices of size $k$, in dimension $k^2$,
- real symmetric positive semidefinite matrices of size $k-1$, in dimension $k(k-1)/2$, available for $k\ge3$.

In particular no initial assumption of self-duality, boundary smoothness or irreducibility is needed. This theorem uses the primal and dual operational laws with the same number of stages.

## 1. Identities for the triangular spaces

Write $A_{ij}$ for an upper triangular block and $n_{ij}$ for its real dimension, with $n_{ij}=n_{ji}$. For $i<j<l$, multiplication $A_{ij}\times A_{jl}\to A_{il}$ satisfies
$$
 \|ab\|^2=\langle (ab)b^*,a\rangle
 =\langle a(bb^*),a\rangle=\|a\|^2\|b\|^2.
$$
Here the first equality uses the trace pairing and the second is Axiom VII. Products of composable upper blocks associate by Axiom VI.

Suppose $k\ge3$, since the two-stage case follows from primitive.md and the usual Hermitian two-by-two representation of the four-dimensional Lorentz cone. Write $r$ for the triangular rank and $m=n_{1r}$. For each middle index $1<i<r$ put $a_i=n_{1i}=n_{ir}$. Equations (2) and (3) of primitive.md imply these equalities, positivity of all $a_i$ and $m$, and
$$
 (k-1)m=2+\sum_{1<i<r} a_i,\qquad
 (k-2)a_i=2+\sum_{\substack{1<j<r\\j\ne i}}n_{ij}. \tag{1}
$$
For each unit $b_i\in A_{ir}$ the map $z\mapsto z b_i$ embeds $A_{1i}$ isometrically into $A_{1r}$, so $a_i\le m$. If $b_i b_j^*=0$, the images are orthogonal since
$$
 \langle z_i b_i,z_j b_j\rangle
 =\langle (z_i b_i)b_j^*,z_j\rangle
 =\langle z_i(b_i b_j^*),z_j\rangle .
$$
In particular this holds whenever $n_{ij}=0$.

## 2. A packing argument forces at most two components per block

Process the middle indices in any order, assigning each one of $k-2$ colors and simultaneously choosing a unit vector $b_i\in A_{ir}$. At step $i$, for each color sum the $n_{ij}$ over previously assigned vertices $j$ of that color. By (1) the total over all colors is at most $(k-2)a_i-2$. Therefore one color has sum strictly less than $a_i$. For this color the linear constraints $b_i b_j^*=0$ have total codimension at most that sum in the $a_i$-dimensional space $A_{ir}$. A nonzero solution exists, so normalize it and assign that color to $i$.

Within each color the isometric images in $A_{1r}$ are mutually orthogonal. Thus $\sum a_i\le(k-2)m$, and (1) yields $m\le2$.

If $n_{ij}>0$ for middle indices $i<j$, then $a_i=a_j$ and $n_{ij}\le a_i$. Indeed multiplication by a fixed unit of $A_{ij}$ gives isometric inclusions $A_{1i}\to A_{1j}$ and $A_{jr}\to A_{ir}$, while multiplication by a fixed unit of $A_{jr}$ gives $A_{ij}\to A_{ir}$. Consequently middle dimensions one and two cannot coexist. If they did, the connecting block would be zero and there would be orthogonal subspaces of dimensions one and two in a space of dimension at most two.

When $m=1$, all middle dimensions equal one. Equation (1) gives $r=k-1$, and each middle row sums to $k-4=r-3$ over other middle indices. All off-diagonal blocks have dimension one. This also covers no middle indices, in which case $k=3$.

When $m=2$ and all middle dimensions are two, (1) gives $r=k$ and every middle off-diagonal dimension must equal two by saturation of the row sums. There are middle indices when $m=2$ and $k\ge3$.

It remains to exclude $m=2$ with all $a_i=1$. There are $2k-4$ middle indices, and each is adjacent through a nonzero block to $k-4$ other middle indices. In particular $k\ge4$ is necessary. Each image $A_{1i} b_i$ is a well-defined line in the two-dimensional space $A_{1r}$ independent of the unit choice. Nonadjacent indices give orthogonal lines. Adjacent indices give the same line, since multiplication by a nonzero element of $A_{ij}$ identifies the relevant one-dimensional spaces and upper triangular multiplication associates. There are at most two distinct lines. Each class has $k-3$ members by the degree count, so there are at most $2k-6$ indices, a contradiction.

## 3. Identifying the cone

We have shown that every off-diagonal dimension is the same $m\in\{1,2\}$. Here is a direct identification with ordinary matrices. Identify $A_{1r}$ isometrically with $\mathbb F=\mathbb R$ or $\mathbb C$ according to $m$. Identify each $A_{ir}$ for $1<i<r$ with this space by left multiplication by a chosen unit of $A_{1i}$. Then for $1\le i<j<r$, left multiplication by elements of $A_{ij}$ maps $A_{jr}$ to $A_{ir}$.

For $i=1$ the resulting family of operators contains the identity by the coordinate choice. When $m=2$ a perpendicular unit in $A_{1j}$ acts by an orthogonal operator $J$. Expanding $\|(I+tJ)v\|^2=(1+t^2)\|v\|^2$ shows $J$ is skew, hence a quarter turn in the real plane. The operator family is exactly the complex scalars. The real case is immediate. For $1<i<j<r$ postcompose the action with the chosen unit in $A_{1i}$. Associativity identifies the operator with that of an element in $A_{1j}$. It too is multiplication by a scalar in $\mathbb F$. Thus all upper blocks are identified isometrically with $\mathbb F$ and their composable products are ordinary multiplication.

For $i<j<l$, the coordinate of $a_{il}b_{jl}^*$ is the corresponding scalar product $a_{il}\overline{b_{jl}}$. Indeed pairing against an arbitrary $z_{ij}$ gives $\langle a_{il},z_{ij}b_{jl}\rangle$ by the trace identity, exactly the real inner product with that scalar product. Diagonal entries are squared norms in the column squares. It follows that the cone parametrization $TT^*$ becomes ordinary upper triangular factorization over $\mathbb F$. This proves the asserted linear equivalence, including the direct two-index case.

Conversely in the complex size-$k$ and real size-$(k-1)$ examples all blocks have dimension two and one respectively, and both criteria of primitive.md hold. Equivalently, ordinary Gaussian integration on a single column gives a rank-one signal whose $k$-fold convolution is volume up to scaling. This completes the classification.

[1] L. Kong, L. Tunçel and N. Xiu, [Homogeneous Cone Complementarity Problems and P Properties](https://www.math.uwaterloo.ca/~ltuncel/publications/HCCP-P.pdf). The triangular criteria and the interpretation of the assumptions are given in primitive.md. The classification argument is submitted for independent review.

## 4. A finite second-moment criterion suffices

The classification has a version with no assumed convolution identity. On $K$ choose any linear functional $s$ strictly positive on nonzero elements. Let $Y$ have the probability law proportional to $e^{-s(y)}dy$ on $K$. Do the same on $K^*$ with its own choice of functional and reference variable.

**Corollary.** It suffices on each side to have $k$ independent random variables $X_j$ on extreme rays, with finite second moments and the same mean, such that $\sum_j X_j$ has the mean and covariance of the corresponding $Y$. The $X_j$ need not have the same law. Even pairwise uncorrelatedness of the vectors, with every cross-covariance zero, suffices. Conversely every cone in the classification admits these experiments for every choice of the two tilts.

In fact an equivalent deterministic test dispenses with the $X_j$ altogether. For every homogeneous quadratic polynomial $q$ vanishing on the extreme rays, require
$$
 \mathbb E q(Y)=(1-1/k)\,q(\mathbb E Y). \tag{2}
$$
Use the same rule independently on the dual cone. The space of such polynomials is finite dimensional, so checking a basis suffices.

**Proof.** For $S=\sum_j X_j$, polarization and zero cross-covariances give
$$
 \mathbb E q(S)=q(\mathbb E S)-\sum_j q(\mathbb E X_j)
 =(1-1/k)q(\mathbb E S),
$$
since $q(X_j)=0$ almost surely and the means agree. Matching first and second moments yields (2).

A linear cone automorphism transports the chosen tilt to the trace tilt by transitivity of the adjoint action, proved in primitive.md. The polynomial family transforms with it. In triangular coordinates the polynomials
$$
 q_i(y)=y_{ii}y_{rr}-\|y_{ir}\|^2\qquad(i<r)
$$
vanish on every extreme ray. Section 2 of primitive.md proves this for $y_{rr}>0$. When $y_{rr}=0$, the last triangular diagonal is zero and $y_{ir}=0$ as well. Under the trace tilt the left side of (2) is $d_i d_r-n_{ir}d_r/2$ and the unscaled right-hand value $q_i(\mathbb E Y)$ is $d_i d_r$. Thus $k n_{ir}=2d_i$. The reversed polynomials on the dual give its corresponding condition. The classification above applies. Conversely the exact measures of primitive.md, independently exponentially tilted and normalized, supply the moment experiment on every allowed cone. This proves all the equivalences.

One may also use a bounded uniform sample $Z$ from the section $s(z)=1$. Indeed $Y=HZ$ with an independent unit-rate gamma variable $H$ of shape $D$, by slicing along rays. The bounded version of (2) is
$$
 \mathbb E q(Z)=(1-1/k)\frac{D}{D+1}\,q(\mathbb E Z).
$$
This requires exact population moments and prior identification of the quadratic constraints on indivisible changes. A finite sample can only estimate them.

**Why independence by itself fails.** In the five-dimensional Lorentz cone with the height tilt, $Y$ has mean $(5,0)$ and covariance $5I_5$. This follows from the preceding slicing formula and covariance $I_4/6$ of the uniform four-ball. Choose independent positive radii $R_1,R_2$ of means $(5+\sqrt5)/2,(5-\sqrt5)/2$ respectively, each of variance $5/2$. Gamma laws realize these specifications. Take independent uniform directions $U_1,U_2$ on the unit three-sphere in four spatial coordinates, independent of both radii. Then $X_j=(R_j,R_jU_j)$ are independent and indivisible. Their summed time variance is five and their summed spatial covariance is $(\mathbb E R_1^2+\mathbb E R_2^2) I_4/4=5I_4$ since the squared means sum to fifteen. Cross-covariances vanish by symmetry. The summed mean also agrees with $Y$. The cone is self-dual, so the same construction works for tests. Thus the two-stage moment criterion without equal means would accept dimension five.
