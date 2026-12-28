# Matching coordinate tests on pairs of subspaces

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Recursive rank](recursive-rank.md) · [Checks](check_block_matching.py) · [Output](block-matching-results.txt)

## 1. What the matching bound gives

Consider a multiset of queries $(i,j,k)$ with $1\le i,j\le s$ and a coordinate label $k$. Each index occurs as an endpoint for each fixed $k$ at most $b$ times, counting a query at a repeated endpoint just once. For subspaces $U_i$ of a finite-dimensional real Euclidean space write $P_i$ for orthogonal projection onto $U_i$. Use vectors $q_k$ satisfying $\sum_k q_kq_k^{\mathsf T}\preceq I$, for example the coordinate unit vectors. Write $P_W$ for orthogonal projection onto a subspace $W$.

**One-dimensional spaces.** If each $\dim U_i\le1$, then
$$
            \sum_{(i,j,k)}\|P_{U_i+U_j}q_k\|^2
                       \ll bs\log(2s).                                      \tag{1}
$$
The logarithm is necessary. The proof uses Gaussian observations of a uniformly chosen point. It works with no lower bound on any nonzero angle.

**Two-dimensional spaces.** Allow $\dim U_i\le2$. If for each queried pair the largest and smallest **nonzero** singular values of $P_i-P_j$ have ratio at most $K\ge1$, then the right side of (1) becomes $O(Kbs\log(2s))$. Ignore the condition when $P_i=P_j$. For two planes the nonzero singular values are the nonzero principal sines with multiplicities. Exact intersections are allowed. Section 3 gives another sufficient condition based on a few directions in each space.

**Application.** Write $D_x$ for the number of positive distances from $x$ in a planar set of $n\ge3$ sites. If $\max D_x\le cn$ for a sufficiently small absolute $c$, the second pass of [Recursive rank](recursive-rank.md) (RR) can always be done at cost $O(\log^3(2n))$ linear conditions when starting with a positive fraction of the pins as specified in §5. This pass starts with one velocity constraint already imposed at each of its pins. If the first pass has the two-dimensional bound with parameter $K$ as specified there, the full dimension of the infinitesimal motions preserving pinned equalities is
$$
                               O(K\log^3(2n)).                            \tag{2}
$$
The first-pass hypothesis concerns subspaces of the space of motions determined by the configuration. It is **additional**. We do not know that it holds with polylogarithmic $K$ on arbitrary low-distance configurations. In particular (2) does not replace the general subpolynomial estimate of RR.

## 2. A sharp metric estimate

Let $a_1,\ldots,a_s$ be arbitrary points of a finite-dimensional Euclidean space $H$. For each coordinate label $k$ allow a linear map $L_k$ from $H$ into a Euclidean space, with
$$
                             \sum_k\|L_k v\|^2\le\|v\|^2 .
$$
Under the matching condition of §1,
$$
              \sum_{(i,j,k):\ a_i\ne a_j}
                 \frac{\|L_k(a_i-a_j)\|^2}{\|a_i-a_j\|^2}
                         \ll bs\log(2s).                                  \tag{3}
$$
For example take $s=2^d$ vertices of the $d$-dimensional unit cube. Label each edge with its varying coordinate and take the corresponding coordinate functional. Each summand is one and $b=1$, giving $sd/2$.

### Overlap of two Gaussian observations

Take a uniform random index $I$ and put $X=a_I$, $Y_t=\sqrt t X+G$ for $t>0$, where $G$ is an independent standard Gaussian in $H$. Put
$$
                 m_t(y)=\mathbb E[X\mid Y_t=y],\qquad
                 V(t)=\mathbb E\|X-m_t(Y_t)\|^2 .
$$
For every pair at positive distance $d$ assign the unique dyadic $t$ with $1/2<td^2\le1$. The densities $f_i,f_j$ of the observations conditional on these two indices have overlap $\int\min(f_i,f_j)\ge c_0>0$. Indeed the means are at most one apart, and projecting along their difference reduces the integral to the overlap of two unit-variance normal densities on the real line. The orthogonal densities coincide.

Insert $m_t(y)$ between $a_i,a_j$ and integrate the squared triangle inequality against this minimum density. It gives
$$
 c_0\|L_k(a_i-a_j)\|^2
      \le2\sum_{p\in\{i,j\}}\int f_p(y)\|L_k(a_p-m_t(y))\|^2\,dy .
$$
Multiply by $2t$ to bound the normalized contribution up to an absolute constant. For this $t$, summing first by endpoint and label costs at most $O(bstV(t))$ by the matching condition. Thus (3) follows from
$$
                              \sum_{t\in2^\mathbb Z}tV(t)\le4\log s.       \tag{4}
$$

### The information calculation

Here is the finite-input case of the [Guo–Shamai–Verdú I-MMSE identity](https://arxiv.org/abs/cs/0412108) used for (4). Write $f=s^{-1}\sum_i f_i$ and let
$$
          J(t)=s^{-1}\sum_i\int f_i\log(f_i/f).
$$
This is between zero and $\log s$ by convexity and $f_i\le sf$. As $\int f_i\log f_i$ is constant, differentiation only needs the term $-\int f\log f$. The mixture satisfies
$$
      \partial_t f=-\frac1{2\sqrt t}\operatorname{div}(f m_t),
                 \qquad \nabla\log f=-y+\sqrt t\,m_t(y).
$$
These identities follow term by term from the translated Gaussian densities. On any compact interval of positive $t$ the derivatives decay at least as a Gaussian times a polynomial, the mean is bounded and $|\log f|=O(1+\|y\|^2)$ with constants allowed to depend on the finite instance. Differentiating and integrating by parts gives
$$
 J'(t)=-\frac1{2\sqrt t}\int f m_t\cdot\nabla\log f
       =\frac12(\mathbb E\|X\|^2-\mathbb E\|m_t(Y_t)\|^2)
       =\frac12V(t).
$$
Here $\mathbb E[m_t(Y_t)\cdot Y_t]=\mathbb E[X\cdot Y_t]=\sqrt t\,\mathbb E\|X\|^2$. Also $V$ is nonincreasing. For $0<u<t$, a sample at $u$ can be made from $Y_t$ by scaling by $\sqrt{u/t}$ and adding independent Gaussian noise of covariance $(1-u/t)I$. The conditional mean based on $Y_t$ minimizes squared error even with such independent randomness available. Thus $tV(t)\le4(J(t)-J(t/2))$. This telescopes on dyadic scales to give (4).

## 3. From points to subspaces

Put $D=P_i-P_j$. Since $Dv=0$ exactly when $P_i v=P_j v$ is in the common subspace and $v-P_i v$ is perpendicular to the sum, we have the orthogonal decomposition
$$
                            U_i+U_j=(U_i\cap U_j)\oplus\operatorname{im}D .
$$
Suppose the nonzero singular values have ratio at most $K$. Since the rank is at most four,
$$
          \|P_{U_i+U_j} q_k\|^2
                \le\|P_i q_k\|^2+
                   4K^2\frac{\|D q_k\|^2}{\|D\|_F^2},                     \tag{5}
$$
omitting the fraction if $D=0$. The first term costs at most $2bs$ by the trace bound at each endpoint. For the second apply (3) to the matrices $P_i$ with Frobenius norm and the maps $L_k(M)=M q_k$. Indeed the sum of their squared norms on $M$ is at most $\|M\|_F^2$.

For clarity, choose orthonormal bases in the two spaces with diagonal cross inner products by singular value decomposition. A pair of unit basis vectors with inner product $\cos\theta<1$ contributes a two-dimensional block on which $D^2=\sin^2\theta\,I$. Identical vectors contribute zero and unpaired basis vectors contribute singular value one. This proves (1) since for lines the ratio is always one. The unit cube example also gives sharpness for lines by taking $U_i=\operatorname{span}(a_i)$, since an edge difference lies in the sum of its two spaces. For two real planes with a common line the ratio is one. It is also one for complex lines regarded as real planes with a common ambient orthogonal complex structure, since their cross inner product matrices in complex unit frames are scalar multiples of orthogonal matrices.

### Linear dependence on the singular value ratio

Estimate (5) gives a quadratic dependence. We reduce it to linear by mapping both planes to the **same** two-dimensional coordinate space. First reduce to two-dimensional endpoints. Pairs of two lines, zero spaces or identical subspaces cost $O(bs\log(2s))$ by (1) and the trace bound. For a remaining line paired with a plane, enlarge the line by an extra perpendicular direction in a new ambient summand, keeping the test vectors zero there. This preserves the contributions and the singular ratio, since there was already a singular value one. Use one such enlargement per line.

Let $L$ be a random map into $\mathbb R^2$ with independent standard Gaussian entries in orthonormal bases. For each plane put $F_i=(L|_{U_i})^{-1}$ when invertible and zero otherwise. Fix an absolute constant $C_0$ sufficiently large. For each pair call the map good if the restrictions to its two planes are invertible, both inverses have norm at most $C_0$, and the operator norm of $L$ restricted to their sum is at most $C_0$. For each individual pair this event has probability at least $1/2$. Indeed each restriction has a standard two-by-two Gaussian matrix, invertible almost surely, and the restriction on the sum has at most four columns of standard normals. Use the union bound on these three tails. No simultaneous good event is required.

On a good pair put $D'=F_i-F_j$. Its image is the kernel of $L$ on the sum, since a decomposition $z=u+v$ with $u\in U_i,v\in U_j$ and $Lz=0$ gives $z=D'Lu$. For any unit $z$ in the sum,
$$
               z=F_i Lz+(z-F_i Lz)
$$
splits it into vectors in $U_i$ and $\operatorname{im} D'$ of bounded norm. Consequently
$$
        \|P_{U_i+U_j}q_k\|^2\ll
                   \|P_i q_k\|^2+\|P_{\operatorname{im}D'}q_k\|^2 .
$$
The singular ratio of $D'$ is at most $C_1 K$ for an absolute $C_1$. Indeed
$$
        (I-P_j)D'=(I-P_j)F_i,\qquad
        D'=(I-F_j L)(I-P_j)F_i .
$$
Thus the two maps $D'$ and $(I-P_j)F_i$ have comparable norms on every input vector. The latter has singular values comparable to those of $(I-P_j)|_{U_i}$ by the boundedness of $F_i$ and its inverse. These are the principal sines by the basis description above. These comparisons, including zero singular values, follow from the min-max principle.

Take a fixed Euclidean net $\mathcal N$ of mesh $1/(8C_1 K)$ on the unit circle, using $O(K)$ points. For $D'\ne0$ choose a unit $t$ perpendicular to its kernel for which $D't/\|D't\|$ maximizes the absolute pairing with $q_k$ among unit vectors in its image. The nearest net point $t'$ has $\|D'(t'-t)\|\le\|D't\|/8$. Thus $D't'$ is nonzero and its unit normalization has at least half the maximal absolute pairing, since the error also belongs to the image. It follows that
$$
      \|P_{\operatorname{im} D'}q_k\|^2
                 \le 4\sum_{t'\in\mathcal N:\ D't'\ne0}
                       \frac{|\langle D't',q_k\rangle|^2}{\|D't'\|^2}.
$$
For each $t'$ apply (3) to the points $F_i t'$ with the coordinate tests $v\mapsto\langle v,q_k\rangle$. For fixed $L$ this bounds the good queries by $O(Kbs\log(2s))$ in total. Taking expectations and using the individual lower bound on good probability proves the claim of §1.

More generally let $K_i\ge1$ bound the singular ratio for every pair using endpoint $i$. Sort queries by their actual ratios in dyadic bins, taking ratio one for equal subspaces. Apply the preceding estimate at each scale using just the active endpoints. Each endpoint contributes scales summing to at most $4K_i$. Thus one may replace $sK$ by $\sum_i K_i$.

### A directional alternative

In some applications only a particular vector in the sum is needed for each query. For each endpoint choose a list of at most $H_0$ unit vectors in $U_i$. For a query suppose the required subspace is $W=\operatorname{span}(u,v)$ with $u\in U_i,v\in U_j$ unit vectors. Put $d=\sqrt{1-\langle u,v\rangle^2}$. If $d>0$ require representatives $u',v'$ on the respective lists, up to signs, satisfying
$$
                         \|u-u'\|,\ \|v-v'\|\le Kd.                       \tag{6}
$$
Allow also a subspace contained in either endpoint without any representative requirement, covering $d=0$. Then
$$
            \sum_{(i,j,k)}\|P_W q_k\|^2
                     \ll K^2 b s H_0\log(2sH_0)                            \tag{7}
$$
for $K,H_0\ge1$. Indeed every unit vector $a u+c v$ satisfies $|a|,|c|\le1/d$ by projecting perpendicular to the other basis vector. Replacing its two terms by $a u'+c v'$ gives a vector of norm at most $1+2K$. The two errors have norm at most $K$ each and belong to their respective endpoint spaces. Thus the squared pairing against $q_k$ is bounded by a constant times $K^2$ times the sum of the squared projections on $U_i,U_j,\operatorname{span}(u',v')$. Sum the first two by the trace bound, then apply (1) to the $sH_0$ or fewer representative lines. Each still satisfies the same matching bound.

For instance if every endpoint uses just $H_0$ directions, one can take $K=1$ in (7). Unlike an absolute angular net, (6) asks for higher precision on nearly parallel pairs. Without any restriction on the smaller positive principal sine, (5) alone can lose an arbitrarily large factor. Take $U=\operatorname{span}(e_1,e_2)$ and $V=\operatorname{span}(e_1+\varepsilon e_3,e_4)$. The sum has full projection onto $e_3$, whereas $\|(P_U-P_V)e_3\|^2/\|P_U-P_V\|_F^2=O(\varepsilon^2)$. This example only obstructs the particular point estimate.

## 4. A matrix consequence

Let $A$ be a real matrix whose rows have at most $D_0$ nonzero entries of absolute value at most one. Let $Q$ have orthonormal columns and as many rows as $A$ has columns, so the rows of $Q$ are $q_k^{\mathsf T}$ with $\sum_k q_k q_k^{\mathsf T}=I$. Suppose each row $c_l$ of $AQ$ belongs, after transposing, to the sum of two specified endpoint spaces $U_i,U_j$ of dimension at most two. One endpoint may be repeated. For every $i,k$ assume there are at most $b$ rows using endpoint $i$ with $A_{lk}\ne0$. Then, under the singular value condition of §3,
$$
                               \|AQ\|_F^2\ll D_0 Kbs\log(2s).            \tag{8}
$$
Indeed
$$
 \|AQ\|_F^2=\sum_{l,k} A_{lk}\langle c_l,q_k\rangle
    \le (D_0\|AQ\|_F^2)^{1/2}
            \left(\sum_{l,k:\ A_{lk}\ne0}\|P_{U_i+U_j} q_k\|^2\right)^{1/2}.
$$
The same argument works with the directional spaces $W$ of (7) when they contain $c_l$.

A related setup starts with a matrix $B$ on the same row set as $A$, with at most two nonzero **scalar** columns per row. If a column of $B$ and a column of $A$ co-occur in at most $b$ rows, and $B$ has $s$ columns, then
$$
                           \|P_{\operatorname{col}B}A\|_F^2
                                 \ll D_0bs\log(2s).                        \tag{9}
$$
To see this, write $C=P_{\operatorname{col}B} A=BZ$ and take the spans of the individual rows of $Z$ as endpoint spaces. Each nonzero row of $C$ belongs to the sum of the two lines given by its row of $B$, duplicating the endpoint as needed. Use $\|C\|_F^2=\langle C,A\rangle_F$ and the same inequality with the ordinary coordinate vectors, omitting rows of $B$ that vanish. This proves (9) without any bound on the entries of $B$.

## 5. The rank application

Use the real velocity space on $P$ given by all linearized comparisons
$$
    (x-y)\cdot(v_x-v_y)=(x-z)\cdot(v_x-v_z)
                        \qquad (|x-y|=|x-z|>0).                          \tag{10}
$$
Assume $\max_x D_x\le cn$ with sufficiently small absolute $c$ (say $10^{-12}$). The proof below works for any linear subspace $\mathcal S$ of the solutions, with the angle hypotheses tested on the stated spaces. We use the two-pass strategy of [RR §§2–5](recursive-rank.md).

### A pass and its alternatives

Start with $s\ge n/128$ pins $X\subseteq P$ and all $n$ sites as targets. Allow one forbidden bisector line through each pin. On each positive circle about a pin having at least three sites, take the two ordered comparisons from each site to its cyclic neighbors. Drop both orders for forbidden bisectors. At most one partner of a site is lost there by reflection, so there remain at least $s(n-1-2cn)\ge3sn/4$ ordered comparisons. These are symmetric in the targets, with each pin and first target giving at most two comparisons. Count the number of pins of each unordered pair of targets.

**Singleton case.** Suppose pairs with just one pin account for at least $sn/4$ ordered comparisons. We can impose $O(1)$ linear conditions on $\mathcal S$ that force a constraint
$$
                              (z-y)\cdot v_x=0                            \tag{11}
$$
at each of at least $s/64$ pins, for some retained comparison at that pin.

Here are the details. Use only those singleton pairs. Prune targets of current first degree below $s/32$, deleting their rows in both target roles and leaving the pin set unchanged. This costs at most $ns/16$ rows. At each remaining target $y$, pins with any one direction $x-y$ up to sign account for at most $2(2cn+1)$ first rows, since a line meets each positive circle of one pin at most twice. Therefore we may assign $m=\lfloor s/128\rfloor$ disjoint pairs of first rows at each remaining target, with independent directions in each pair, by greedy selection. The small choice of $c$ ensures these estimates since $s\ge n/128$ and $cn\ge1$.

Use the target and pin columns separately as in RR §3. Keep only assigned rows and scale the target blocks by [Pin rank §2](pin-rank.md), obtaining matrices $[A\ B]$ with identity diagonal blocks of $A^{\mathsf T}A$, each target row of squared norm at most $2/m$, and the pin columns orthonormal after replacing each pin block by a basis of its column space. Distinct pins use disjoint rows. The off-diagonal Gram bound gives $\|A^{\mathsf T}A-I\|_F^2\ll n/m$, since each target pair co-occurs in at most two rows. Also $\|A^{\mathsf T}B\|_F^2\ll s/m$ by RR (5), as each pin and target co-occur in at most four rows. Thus the full Gram matrix differs from identity by squared Frobenius norm $O(1)$, which bounds the nullity. Projection to the target coordinates shows that the restrictions of $\mathcal S$ there have dimension $O(1)$. Impose this many conditions to make them zero. This gives (11) by (10) at every pin of the surviving rows, including unassigned rows, hence at least $(sn/4-sn/16)/(2n)>s/64$ pins.

**Repeated case.** Otherwise at least $sn/4$ ordered comparisons come from pairs with at least two pins. For each such pair group its pins into disjoint pairs, ignoring at most one pin. This makes a multigraph on the targets with at least $sn/24$ edges since $\lfloor h/2\rfloor\ge h/3$ for $h\ge2$. Each edge $yz$ carries two distinct pins $x,x'$ lying on $\ell=\operatorname{bis}(y,z)$. The maximum multigraph degree is at most $s$ since each edge through a target uses two occurrences of that first target.

Let $m(T)$ count edges internal to $T$. Set $\eta=1/\log(2n)$ and maximize $m(U)/|U|^{1+\eta}$ over nonempty target sets. Testing all $n$ targets gives $m(U)/|U|\ge s/(24\exp(1))$. For $T\subset U$ with $0<|T|\le|U|/2$ put $a=|T|/|U|$. The number of crossing edges within $U$ is at least
$$
 m(U)(1-a^{1+\eta}-(1-a)^{1+\eta})
             \ge m(U)a(1-2^{-\eta})\gg \eta s|T|.
$$
Consequently every Euclidean-valued function $f$ on $U$, with mean $\bar f$, satisfies
$$
            \sum_{yz\in E(U)}\|f_y-f_z\|^2
                    \gg \eta^2s\sum_{y\in U}\|f_y-\bar f\|^2.           \tag{12}
$$
Indeed treat one real coordinate at a time, subtract its median and take the two nonnegative parts. For either part $g$ the cut inequality integrated over the superlevel sets of $g^2$ gives $\sum_{yz}|g_y^2-g_z^2|\gg\eta s\sum_y g_y^2$. Apply Cauchy–Schwarz using $\sum_{yz}(g_y+g_z)^2\le 2s\sum_y g_y^2$. The two part-energies sum to at most the original energy and the median-centered mass dominates the mean-centered mass.

### The precise first-pass hypothesis in the repeated case

Let $Q$ have orthonormal columns spanning the image of $\mathcal S$ on the $2|U|$ target coordinates, with $r$ columns and two-row blocks $Q_y$. If $r=0$ no further conditions are needed. Otherwise choose an extension of each column to a field of $\mathcal S$. Let $Z_x$ be the $2\times r$ matrix of its values at a pin $x$, using all columns. Write $U_x$ for the row span of $Z_x$ in $\mathbb R^r$. These are the subspaces of dimension at most two.

The hypothesis is that extensions can be chosen so that for each paired edge in $U$ the nonzero singular values of $P_{U_x}-P_{U_{x'}}$ have ratio at most $K$, as in §1. It suffices that the average over pins of their individual worst ratios be at most $K$, by the dyadic variant in §3. This is independent of the chosen orthonormal basis, since its changes give simultaneous orthogonal changes of all spaces. For a second pass with one constraint already known at every pin, the $U_x$ have dimension at most one, and $K=1$ works automatically.

Let $S_\ell$ denote the **linear orthogonal part** of reflection across $\ell$. For an edge of $U$, (10) and $x-z=S_\ell(x-y)$ imply
$$
           (x-z)^{\mathsf T}(Q_z-S_\ell Q_y)=(y-z)^{\mathsf T} Z_x .
$$
There is a second equation with $x'$. The rows $(x-z)^{\mathsf T},(x'-z)^{\mathsf T}$ are independent since $z$ lies off $\ell$. Hence both rows of $Q_z-S_\ell Q_y$ belong to $U_x+U_{x'}$. The coefficients in the inversion can be arbitrarily large.

Stack the two rows per edge as $AQ$. Each row of $A$ uses at most three coordinates with coefficients of magnitude at most one. For each pin and target coordinate there are at most four rows using both, by the two-partner rule and disjoint pairing. Thus (8) yields
$$
         \sum_{yz\in E(U)}\|Q_z-S_\ell Q_y\|_F^2
                             \ll Ks\log(2s).                            \tag{13}
$$
Alternatively the two rows belong to the span of just the two vectors $Z_x^{\mathsf T}(y-z)$ and $Z_{x'}^{\mathsf T}(y-z)$. If both are nonzero, use their unit normalizations in (6), otherwise only one endpoint is needed. Under (6) with $H_0$ representatives per pin, (7) gives the right side $O(K^2 s H_0\log(2sH_0))$ in (13). This variant does not require the singular value hypothesis.

### Removing the reflections

Use the positive semidefinite matrices $H_y=(Q_y^{\mathsf T}Q_y)^{1/2}$. For real rectangular matrices $M,N$ of equal shape one has
$$
         \||M|-|N|\|_F^2\le2\|M-N\|_F^2,
                         \qquad |M|=(M^{\mathsf T}M)^{1/2}.
$$
For symmetric matrices the bound holds with factor one, by expanding both squared norms between the two orthonormal eigenbases and using $||a|-|b||\le|a-b|$. Apply this to the symmetric dilations with off-diagonal blocks $M,M^{\mathsf T}$ and $N,N^{\mathsf T}$ respectively. Retaining just the lower diagonal blocks of their absolute values gives the asserted bound. Since $|S_\ell Q_y|=H_y$, (13) bounds the left side of (12) for $H_y$ up to a factor two.

We have $\sum H_y^2=I_r$, $\operatorname{rank} H_y\le2$. For $J=\sum H_y$ and every unit $u$,
$$
             \|Ju\|^2\le|U|\sum_y\|H_y u\|^2=|U|,\qquad
             \operatorname{tr}J\le\sqrt{2|U|r}.
$$
Thus $\|J\|_F^2\le\|J\|_{\rm op}\operatorname{tr}J\le|U|\sqrt{2r}$. The mean-centered squared Frobenius mass of the $H_y$ is at least $r-\sqrt{2r}$. Now (12) and (13) give
$$
                              r\ll K\log^3(2n).
$$
Impose at most $r$ linear conditions making all velocities on $U$ vanish. Every paired edge in $U$ now gives (11) at both its pins. At most $|U|$ such edges use any one pin, by the two-partner rule. Thus at least $2m(U)/|U|>s/64$ pins obtain one such constraint.

### Combining the passes

For (2), assume that for every set of at least $n/2$ starting pins with no forbidden directions, either the singleton case applies or one can make the choices in the repeated case satisfying its first-pass hypothesis with the same $K$. Use the original velocity space (10) for these tests. The first pass leaves at least $n/128$ pins with one known constraint each. On the subspace satisfying the conditions just imposed, use those pins for a second pass, forbidding at each pin the bisector of the comparison giving its existing constraint. In either case this costs $O(\log^3(2n))$ additional conditions and gives at least $n/(128\cdot64)$ pins with zero velocity. Indeed the two bisectors through each such pin are distinct, so the two constraints are independent.

Repeat on the remaining pins until at least $n/2$ sites have zero velocity. The number of repetitions is bounded absolutely. Each two-pass argument can start from the original space and the resulting conditions can all be imposed together. Each remaining pin then sees three already vanishing sites on one positive circle by the maximum-distance hypothesis. The two independent bisectors force the remaining velocity to vanish by (10). This proves (2). Under the directional alternative throughout the first passes, the same proof gives $O(K^2 H_0\log(2nH_0)\log^2(2n))$.

## 6. Verification and limits

Run [the standard-library check](check_block_matching.py) with Python 3.10 or later and compare [the saved output](block-matching-results.txt). It covers finite projection examples, a common projection with directional nets, the sharp hypercube family, the unequal-sine obstruction and the paired reflection identities. The binary Gaussian calculation uses numerical quadrature. The algebraic checks use exact arithmetic. These tests do not prove the Gaussian estimate or the asymptotic rank conclusion.

The unresolved case for (1) in dimension two involves directions arbitrarily close to coincidence while a second principal sine is much larger. The application needs only projections onto two specific directions per edge, which depend on the bisector. Can one choose the pairing or bound the cost of these exceptional directions using the remaining collinear pins? A bound by $bs$ times a fixed power of $\log(2s)$ in the two-dimensional version of (1) would give a polylogarithmic rank bound with no angle hypothesis. The unrestricted pinned-distance problem is open here.
