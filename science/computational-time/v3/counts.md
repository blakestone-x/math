# When a single bit per interval forces separability

**Research draft, 19 December 2026.** Two questions about a collection of detector clicks have different answers. “Were all the clicks inside this interval?” can agree with an ordinary random point. “Was there at least one click inside this interval?” can fail to have even a joint yes-or-no assignment across the alternative routes. We characterize this second question for a general multilinear measurement model. The result concerns the entire joint distribution on each selected route. Comparing one interval probability at a time cannot establish it.

## 1. Model and theorem

Let $C$ be a closed, pointed, generating convex cone in a finite-dimensional real vector space $V$ of dimension $d$, with a fixed interior unit $u$. Write $a\prec b$ when $b-a$ is interior and $a\le b$ when $b-a\in C$. An effect is an element of $[0,u]$. A state is a linear functional $\ell$ nonnegative on $C$ with $\ell(u)=1$.

Fix $k\ge1$ and a symmetric $k$-linear form $T$ nonnegative on $C^k$, normalized by $T(u,\ldots,u)=1$. Write $P(x)=T(x,\ldots,x)$. A route is a finite chain $0=a_0\prec a_1\prec\cdots\prec a_m=u$. Set $D_j=a_j-a_{j-1}$. Each of $k$ probes registers a single bin. Their joint law is
$$
\Pr(J_1=j_1,\ldots,J_k=j_k)=T(D_{j_1},\ldots,D_{j_k}).
$$
This is a probability distribution by multilinearity. Its bin counts $N_j$ have generating function $P(\sum_j z_jD_j)$. Symmetrizing the input has no effect on these counts. In the complex quantum case the form is evaluation of a permutation-averaged density matrix on the tensor product of the local effects.

An interval $(a_i,a_j]$ means the set of bins $i+1,\ldots,j$. A shared occupancy model assigns one random bit $H(a,b)$ to each such ordered pair on a common probability space. On every chosen route the joint law of all its bits must agree with the indicators of at least one click in each interval. No count, continuity, common probe label, or microscopic response function is postulated. A shared count model assigns cumulative integers $N(a)$ to checkpoints, with $N(0)=0$, $N(u)=k$ and the correct joint law of increments on each route.

**Theorem 1.** The following are equivalent.

1. A shared occupancy model exists.
2. A shared count model exists.
3. $T$ is a convex combination of products of states. Equivalently
$$
P(x)=\sum_s p_s \prod_{i=1}^k\ell_{s,i}(x),
\qquad p_s\ge0,\qquad \sum_s p_s=1.
$$

In the polynomial version one symmetrizes each product to obtain the multilinear form. Polarization is unique. In quantum language it is the permutation average of the preparation that must be fully separable. Entanglement of the original labelled state alone is insufficient.

### From occupied bins to counts

Fix an interior checkpoint $x$. Subdivide $[0,x]$ and $[x,u]$ separately into $2^m$ equal pieces. Count the occupied pieces on each side. On a common sample the sums are nondecreasing under refinement almost surely. Each coarser bit is the logical union of its two child bits, a relation tested on that finite route. The combined sum is at most $k$ almost surely. In the route law two specified probes fall in the same piece with probability at most $2^{-m}$, since the sum is
$$
2^{-m}\big[T(x,x,u,\ldots,u)+T(u-x,u-x,u,\ldots,u)\big]\le 2^{-m}.
$$
For $k=1$ there is no pair. Thus the total tends to $k$ almost surely. Define $N(x)$ as the limiting prefix sum, using the limsup with truncation to $[0,k]$ on exceptional samples.

For any fixed route through $x$, equally subdivide each of its bins instead. The collision bound is still $\binom{k}{2}2^{-m}$ since the diagonal sum over the original bins is bounded by the full sum. Refine only its prefix this way and use the canonical suffix through $x$. Both limiting totals are $k$ with the same suffix. Hence the prefix limit is the same $N(x)$ almost surely. The prefix bits depend only on their endpoint pairs. This argument works at each of finitely many checkpoints on a route. The refined occupancies agree with the coarse counts except on the vanishing collision event, proving the required joint law. No common exceptional set over uncountably many routes is needed.

### From counts to positive linear functionals

Choose $k$ small open balls strictly ordered inside $(0,u)$, so that every selection of one point from each is a strict chain in that order. In the route law the expectation
$$
F(x_1,\ldots,x_k)=\mathbb E\prod_{i=1}^k N(x_i)
$$
is $k!T(x_1,\ldots,x_k)$ plus terms each missing at least one variable. To see this, expand each cumulative count as a sum of labelled indicators. Selecting distinct probes gives the displayed term. Using a probe more than once keeps just the earliest threshold for that probe and omits at least one threshold. Unselected slots contribute $u$. This is a polynomial identity on the ordered balls.

A hidden count table may have no initial measurability in its checkpoint index. Take a countable dense set of interior checkpoints. All strict comparisons on it are monotone simultaneously almost surely. Replace the values throughout the interior by the supremum over dense points strictly below the argument, setting the whole table to zero on the exceptional event. This version is jointly measurable and monotone also for differences in $C$, by inclusion of predecessor sets. At any fixed ordered tuple take increasing, cofinal, dense approximants from below in the balls. Their counts tend to the supremum and their product moments tend to $F$ by continuity of the polynomial. This replacement therefore preserves the required moments.

Take nonnegative smooth densities $f_i$ of integral one compactly supported in the respective balls. For each realization define
$$
L_i(v)=-\int N(x)\,\partial_v f_i(x)\,dx .
$$
This is linear. It is nonnegative for $v\in C$, by writing it as the limit of $\int f_i(x)[N(x+th v)-N(x)]/(th)\,dx$ as $t\downarrow0$ with any fixed $h>0$. Translation and boundedness justify the limit. The $L_i$ are bounded for fixed $v$. Taking the expectation of their product and integrating by parts gives
$$
\mathbb E\prod_i L_i(v_i)=k!\,T(v_1,\ldots,v_k).
$$
Indeed the missing-variable terms vanish and each differentiated linear slot contributes its direction. Nonzero $L_i$ are strictly positive on $u$. Normalize by $L_i(u)$ and give each realization weight $\prod_i L_i(u)/k!$. These weights integrate to one and zero factors make no contribution. This is a mixture of products of states. The state base is compact because $u$ is interior. The convex hull of products is compact in finite dimensions, so a finite mixture suffices.

Only the product moment on the $k$ ordered patches and monotonicity were used in the last argument. In that moment-only formulation take monotonicity on the full interval as given. If the moment is within $\eta$ uniformly, the resulting positive product mixture before normalization, divided by $k!$, differs from $T$ at $(v_i)$ by at most $\eta\prod_i\|\partial_{v_i}f_i\|_1/k!$. The mixture need not have exactly unit mass in this approximate version.

### From products to all routes

Choose a term of the mixture and independent uniform thresholds $U_i$ on $[0,1]$. Set $N(a)=\sum_i {\bf1}\{U_i\le\ell_i(a)\}$. On each route the bin count generating function is the required product, and mixing gives $P$. Define occupancy by $H(a,b)={\bf1}\{N(b)>N(a)\}$. This completes the equivalence.

## 2. A geometric consequence for time models

Say the common all-click probability $P$ vanishes on every boundary effect. If a shared occupancy model exists, select one positive-weight term in the product representation. Each boundary point lies on a zero hyperplane of at least one of its $k$ states, by scaling into the unit interval and using nonnegativity. The intersection of their $k$ nonnegative halfspaces is exactly $C$. Indeed a point in the intersection but outside $C$ would give a segment from $u$ meeting the boundary before the endpoint while all selected functionals were still positive. Thus $C$ must be polyhedral with at most $k$ facets. Conversely for any such cone, multiplying its normalized facet forms, repeating factors to reach $k$, gives a shared model with positive interior probability and zero boundary probability. This is an existence statement for some form, not every form.

**Theorem 2.** Suppose the probability all clicks lie in a window equals its normalized affine interval volume
$$
P(x)=\frac{|(0,x)|}{|(0,u)|},\qquad x=b-a,
$$
on every route. A shared occupancy model then exists if and only if $C$ is simplicial, meaning a linear copy of the positive orthant.

On scalar increments $tu$ this formula gives $t^k=t^d$, hence $k=d$. The volume tends to zero on the boundary. For instance a supporting functional annihilating a boundary increment confines nearby intervals to a shrinking slab in a bounded box. Therefore the preceding argument supplies at most $d$ supporting forms. Pointedness requires them to span the dual, so precisely $d$ independent forms give the orthant. Conversely, in orthant coordinates normalized so $u=(1,\ldots,1)$, the volume is the product of the coordinates. Apply Theorem 1.

The volume premise is conditional. Some cones do not have an interval volume polynomial admitting a positive polarization, and no such simultaneous-probe experiment exists there. In every case where it does exist, a single uniform point provides the joint **all-click** bits on each route. All intersections of route intervals are again intervals or empty, so probabilities of joint all-click events determine the complete Boolean law. This is why the **some-click** obstruction is more informative.

## 3. Finite witness with only occupancy bits

Here is a second proof that avoids infinite refinement for the volume case. More generally take a form of degree $k$ zero on the boundary. Suppose the dual state base has $k+1$ distinct exposed points. Select $v_1,\ldots,v_{k+1}\in\partial C$ with $0\le v_j\le u$, each vanishing at exactly its associated state. To construct one, subtract the minimal value times $u$ from a linear objective uniquely minimized there, then rescale. Every pair sum is interior. Such a choice is possible for every nonsimplicial cone when $k=d$. In fact the closed convex hull of the exposed points equals the compact base. In auxiliary Euclidean coordinates a farthest point from $-Rw$ is exposed by the tangent of the enclosing ball there, and its value against $w$ tends to the maximum as $R\to\infty$. Thus exposed points attain every support value in the limit. A $(d-1)$-dimensional base with at most $d$ such points is a simplex.

Choose $\alpha>0$ with $v_p+v_q\ge\alpha u$ for all $p<q$. Set $h=1/(4k)$, $t=h\alpha$, $a_i=(i-1+1/12)u/k$, and $w_j=v_j+\epsilon u$ with $0<\epsilon<1/2$. The $i$th anchor band contains the scalar window from $a_i$ to $a_i+tu$. For each $p<q$ take two successive windows
$$
a_i\ \prec\ a_i+h w_p\ \prec\ c_{ipq}=a_i+h(w_p+w_q).
$$
All lie strictly inside the band $((i-1)u/k,iu/k)$, and $a_i+tu\prec c_{ipq}$.

If the scalar window is occupied, at least one of the two successive windows must be occupied. This uses two test routes per pair, one for inclusion through $a_i+tu$ and one for union through $a_i+h w_p$, both sharing the outer interval $(a_i,c_{ipq}]$. Therefore among the $k+1$ directions at most one lacks any occupied window in this band. If all $k$ scalar windows are occupied, one common direction has an occupied window in every band.

The target probability of that scalar event is $k!t^k$. A fixed selection of one same-direction window per band has joint occupancy probability $k!h^k P(w_j)$, since there must be exactly one probe per selected window. Direction $j$ has at most $n_j=j-1+{\bf1}\{j\le k\}$ possible windows per band. Hence even a proposed shared bit table with total variation error at most $\eta$ on every tested route must satisfy
$$
k!t^k\le k!h^k\sum_{j=1}^{k+1}n_j^k P(w_j)
+\left(1+2k\binom{k+1}{2}+\sum_{j=1}^{k+1}n_j^k\right)\eta .
$$
The coefficient counts the scalar test, the inclusion and union tests, and all same-direction selections. Each violation of a logical relation has probability at most $\eta$ in the approximate model. A union bound gives the inequality. Its first term tends to zero with $\epsilon$. Thus some fixed finite collection of strict routes gives a positive gap. This bound is deliberately conservative.

## 4. Four qubits with noise

Write a qubit effect as $E=tI+x\cdot\sigma$ using the Pauli matrices. For a rotation-invariant four-probe law write
$$
P(E)=t^4+(S/3)t^2|x|^2+(M/15)|x|^4.
$$
The count and occupancy criterion is the quadrilateral
$$
S\ge-2,\qquad M\le3,\qquad M\ge S-3,\qquad 3M+5S+9\ge0.
$$
The symmetric Werner separability geometry has precedents [2–4]. The calculation here supplies a direct real-vector proof and applies it to the bit criterion.

By Theorem 1 it suffices to take convex mixtures of products, averaging each over common rotations. Each factor can be decomposed into pure ones, with values $t+s_i\cdot x$ for unit vectors $s_i$. The sphere second and fourth moments give
$$
S=\sum_{i<j}c_{ij},\qquad M=c_{12}c_{34}+c_{13}c_{24}+c_{14}c_{23},
\qquad c_{ij}=s_i\cdot s_j.
$$
These identities follow by expanding and using the uniform scalar projection on $[-1,1]$ and polarization. The first inequality follows from $|\sum s_i|^2\ge0$, the second from $|c_{ij}|\le1$, and the third from summing $(1-c_{ij})(1-c_{kl})\ge0$ over the three pairings.

For the last inequality transform the four vectors by the orthogonal matrix whose rows are $(++++),(++--),(+-+-),(+--+)$ divided by two, giving $y_0,y_1,y_2,y_3$. Set $a=|y_0|^2$, $r_i=|y_i|^2$ for $i>0$, $\bar r=(4-a)/3$, $R=\sum_{i>0}(r_i-\bar r)^2$, $F=\sum_{i>0}(y_0\cdot y_i)^2$. Direct expansion gives $S=2a-2$ and
$$
M=(a-1)^2/3+R/4-F.
$$
Indeed the two correlations in the $i$th pairing equal $(a+r_i-2)/2\pm y_0\cdot y_i$. If $a\ge1$, use $F\le a(4-a)$ to obtain $M\ge1/3-10a/3$ since the surplus is at least $4a(a-1)/3$. For $0\le a\le1$ let $G$ be the Gram matrix of $y_1,y_2,y_3$ with top eigenvalue $\lambda$. The equal norms of the four original vectors imply $y_i\cdot y_j=-y_0\cdot y_l$ when $\{i,j,l\}=\{1,2,3\}$. Hence
$$
R+2F=\|G-\bar r I\|_F^2\ge\tfrac32(\lambda-\bar r)^2,\qquad F\le a\lambda .
$$
The first bound uses the zero sum of the three centered eigenvalues. Substitution and minimizing the resulting quadratic in $\lambda$ gives
$$
M\ge (a-1)^2/3+\tfrac38(\lambda-\bar r)^2-\tfrac32 a\lambda
\ge (1-8a-2a^2)/3\ge(1-10a)/3.
$$
This proves the fourth inequality. All four vertices occur. The configurations are four parallel directions $(6,3)$, three against one $(0,-3)$, two against two $(-2,3)$, and a regular tetrahedron $(-2,1/3)$. Their convex hull is the stated region.

**White mixture.** Use the ideal two-singlet preparation with probability $w$ and four independent maximally mixed inputs otherwise. The polynomial is $w(t^2-|x|^2)^2+(1-w)t^4$. The criterion gives exactly $0\le w\le1/5$. At $w=1/5$ the shared model uses the parallel vertex with probability $1/10$ and two against two otherwise, both with random common orientation. At lower visibility mix this model with independent maximally mixed inputs. The threshold is for reproducing every route law. It is not the tolerance of one finite parity experiment. The labelled noisy state itself need not be separable.

**Two separately noisy pairs.** For $P(E)=(t^2-p|x|^2)(t^2-q|x|^2)$ with $0\le p,q\le1$, the necessary and sufficient conditions are $p+q\le2/3$ and $p+q-3pq\le3/5$. Equal pair visibilities require $p=q\le1/3$.

**Blind leakage.** Among all four-qubit laws admitting a shared occupancy model, the least possible worst probability of all four passing a test with a zero eigenvalue is $1/45$. Common rotation averaging preserves separability and cannot increase the worst probability. For rotationally invariant laws it suffices to test rank-one projectors, giving $(1+S/3+M/15)/16$. Minimizing this linear function over the four vertices gives $1/45$ at the tetrahedron. Thus a smaller uniform leakage excludes a shared occupancy table without requiring the particular white-mixture ansatz.

## 5. Scope and comparisons

A different table can be sampled for each single route. The obstruction demands the same interval bit across all alternative routes. These results say nothing by themselves about dynamics, temporal passage or elapsed computation. The approximation bound tests the joint bit distribution within each route. A visibility threshold in a specified noise family is distinct from a uniform error guarantee for arbitrary distributions.

The earlier matrix proof using parity and the earlier fixed-route record theorem were rechecked algebraically. The determinant Jacobian, scalar small-window argument, invariant-sector necessity, and parity signs agree. The main limits remain the fixed simultaneous preparation, access to all strict routes, and the difference between joint within-route laws and isolated hit rates. The binary-tree cost assumes known instruments and deterministic labels from binary outcomes. It gives no lower bound for a device that must expose a specified intermediate intervention.

1. G. Aubrun, L. Lami, C. Palazuelos and M. Plávala (2021). [Entangleability of cones](https://arxiv.org/abs/1911.09663). The minimum and maximum tensor cones and the classical simplex criterion are established background. The present argument concerns one specified tensor and a shared occupancy law.
2. W. Barrett, H. T. Hall and R. Loewy (1999). [The cone of class function inequalities for the 4-by-4 positive semidefinite matrices](https://doi.org/10.1112/S0024611599011909). Prior classification of the associated immanant inequalities.
3. H. Maassen. [Entanglement of symmetric Werner states](https://bjadres.nl/MathQuantWorkshop/Slides/SymmWernerHandout.pdf). The four-particle section gives the quantum translation of the Gram configurations. Four of the seven types have rank at most two. The others have positive weight outside the two-row sectors, which cannot cancel in a convex combination.
4. D. W. Lyons and S. N. Walck (2011). [Entanglement classes of symmetric Werner states](https://doi.org/10.1103/PhysRevA.84.042316). Background on polynomial structure.

The record equivalence and its applications are proposed for independent review. There is no claim of priority. See counts_check.py for finite exact checks.
