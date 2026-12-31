# Replica compatibility forces deterministic step structure

Blake Stone — 31 December 2026

Let $(\Omega,\mu)$ be a standard Borel probability space, let $r\ge2$, and let $C$ be a finite color alphabet. A symmetric measurable vertex-latent kernel is a family $W_c:\Omega^r\to[0,1]$, $c\in C$, with $\sum_cW_c=1$ almost everywhere. Given independent vertex labels from $\mu$, the colors of the distinct $r$-sets of labels are conditionally independent with these probabilities. The ordinary graphon is the case $r=2$, $C=\{0,1\}$.

The integer-replica compatibility kernel, on $(\Omega^k)^r$ for integer $k\ge2$, is
$$
U_k(y^1,\ldots,y^r)=\sum_{c\in C}\prod_{i=1}^kW_c(y^1_i,\ldots,y^r_i).
$$
It is the conditional probability that the $k$ replicas all give the same color to one edge. Define
$$
\gamma_k=\sup\{\mu^k(B):B\subseteq\Omega^k\text{ measurable},\ U_k=1\ \ (\mu^k|_B)^{\otimes r}\text{-a.e.}\}.
$$
The empty set is allowed. A previous companion establishes that the normalized integer Rényi rate is $-\log\gamma_k/(k-1)$ and that the positive supremum is attained; its graphon clique-density root ingredient is classical (Cooley–Kang–Pikhurko, Theorem 6, as credited there). This note identifies the replica clique mass without optimizing over subsets of the product space, and identifies every positive maximizing replica set. Its structural result also supplies the entropy inequality used for arbitrary real orders.

Call a finite or countable family $(A_t)_{t\in T}$ admissible if its members are pairwise disjoint measurable sets of positive $\mu$-mass, and if for every ordered $r$-tuple $(t_1,\ldots,t_r)\in T^r$ there is a color $c(t_1,\ldots,t_r)$ such that
$$
W_{c(t_1,\ldots,t_r)}=1\quad \mu^r\text{-a.e. on }A_{t_1}\times\cdots\times A_{t_r}.
$$
This is a deterministic step region, not an assumption of step structure on the entire kernel. The color template is symmetric up to the corresponding permutation of labels. For every real $\alpha>1$, put
$$
\Gamma_\alpha=\sup_{(A_t)\ {\rm admissible}}\sum_t\mu(A_t)^\alpha.
$$
The empty family is permitted. The same supremum is obtained with finite families: truncation of a countable admissible family preserves admissibility and its partial mass sums increase to the countable sum.

## 1. Statement

For every integer $k\ge2$,
$$
\boxed{\gamma_k=\Gamma_k.}
$$

More precisely, every positive-mass replica clique $B$ has the following decomposition, modulo $\mu^k$ null sets. There are common countably many labels $T$ and for each coordinate $i=1,\ldots,k$ an admissible family $(A_{i,t})_{t\in T}$, each member of positive mass, such that all $k$ families have the same color template on $T^r$, and
$$
B\subseteq\bigcup_{t\in T}A_{1,t}\times\cdots\times A_{k,t}.
\tag{1}
$$
In particular, a positive-mass compatible replica set exists if and only if the kernel has a positive-mass deterministic monochromatic region: one direction follows by choosing any member of a coordinate family, and the other by its $k$th power.

If $B$ is a maximizing replica set of positive mass, the inclusion (1) is equality modulo null sets; each coordinate family attains $\Gamma_k$; and the corresponding class masses agree,
$$
\mu(A_{1,t})=\cdots=\mu(A_{k,t})\quad(t\in T).
\tag{2}
$$
Conversely, any common-template families with these mass and optimality properties give a maximizing set by the union of matching products in (1). Distinct coordinate regions need not be the same subsets of $\Omega$.

Finally, if $R$ is *any* probability on $\Omega^k$ with $R\ll\mu^k$ and $U_k=1$ $R^r$-a.e., the same decomposition holds $R$-a.s. In that case, whenever $D(R\|\mu^k)<\infty$, for any real $1<\alpha\le k$,
$$
-\log\Gamma_\alpha
\le {k-\alpha\over k-1}\,{1\over k}\sum_{i=1}^kD(R_i\|\mu)
+{\alpha-1\over k-1}D(R\|\mu^k).
\tag{3}
$$
Here $R_i$ denotes the $i$th marginal and $D$ is relative entropy, with natural logarithms. This inequality, rather than the integer identity alone, permits a real-order entropy theorem.

## 2. Compatible probability and an atomic common row type

Let $R$ be as in the final assertion. The special case of the normalized restriction of $\mu^k$ to a positive clique gives the original set problem. Write $\nu_i=R_i$, $h_i=d\nu_i/d\mu$, and $A_i=\{h_i>0\}$. Then $\nu_i$ is equivalent to $\mu$ restricted to $A_i$, and $R$ is concentrated on $\prod_i A_i$. On this product the reference product $\bigotimes_i\nu_i$ is equivalent to the restricted $\mu^k$ (its density is the product of the positive marginal densities). Thus
$$
R\ll\bigotimes_i\nu_i.
\tag{4}
$$

For independent $Y^1,\ldots,Y^r$ of law $R$, compatibility implies that the $k$ categorical probability vectors
$$
(W_c(Y_i^1,\ldots,Y_i^r))_{c\in C},\qquad i=1,\ldots,k
$$
are the same point mass almost surely. Indeed, independent categorical draws with probability one of agreement must each be deterministic and have the same color; already any two of the $k\ge2$ draws satisfy this. Hence each coordinate kernel is deterministic $\nu_i^r$-almost everywhere, equivalently on $A_i^r$ for the restricted reference measures.

For each coordinate define the row map
$$
T_i(x)=\left[(y^2,\ldots,y^r)\mapsto
   (W_c(x,y_i^2,\ldots,y_i^r))_{c\in C}\right]
$$
with values in the *common* metric space
$$
\mathcal H=L^1(R^{\otimes(r-1)};\mathbb R^{|C|}).
$$
The brackets mean equivalence classes modulo equality almost everywhere. This $L^1$ is separable because the underlying space is standard Borel with a probability measure. Each map is strongly measurable after modifying it on a $\nu_i$-null set. For clarity, approximate the bounded measurable function of $(x,y^2,\ldots,y^r)$ by finite linear combinations of rectangle indicators in $L^1(\nu_i\times R^{\otimes(r-1)})$. Pass to a subsequence whose row distances converge to zero for $\nu_i$-a.e. $x$ (choose summable integrated errors). The simple row maps are measurable with values in $\mathcal H$, giving the claimed measurable version. Null sets throughout can be completed or replaced by measurable representatives.

The preceding compatibility and Fubini show
$$
T_1(Y_1^1)=\cdots=T_k(Y_k^1)\quad R\text{-a.s.}
\tag{5}
$$
The common law of these row types is a probability $\rho$ on the separable metric space $\mathcal H$. Under the product reference $\bigotimes_i\nu_i$, the $k$ row types are independent with law $\rho$. The event that the first row type is not an atom of $\rho$ but equals the second has reference probability zero:
$$
\int_{\{z:\rho(\{z\})=0\}}\rho(\{z\})\,d\rho(z)=0.
$$
The diagonal is measurable in a metric space, as is the countable set of positive-mass atoms. By (4) the same event is $R$-null. In view of (5), $\rho$ is purely atomic. Let $T$ index its countably many positive-mass atoms $z_t$, and put
$$
A_{i,t}=\{x\in A_i:T_i(x)=z_t\},\qquad
q_t=\rho(\{z_t\})>0.
$$
The sets are measurable, pairwise disjoint, satisfy $\nu_i(A_{i,t})=q_t$, have positive $\mu$-mass, and partition the marginal support $A_i$ up to null sets. Equation (5) now gives (1) with $R$-a.s. inclusion. For normalized restricted measure $R$, this is exactly the clique-set inclusion modulo $\mu^k$.

## 3. The type classes are deterministic step regions

Fix $i$. The mapping that pulls a row of $W$ back along the projection of the other $r-1$ replica vertices to their $i$th coordinates is an isometry from $L^1(\nu_i^{r-1};\mathbb R^{|C|})$ to $\mathcal H$: the projected law of those vertices is precisely $\nu_i^{r-1}$. Thus equality of $T_i(x)$ on $A_{i,t}$ says that the original rows are equal in $L^1(\nu_i^{r-1})$, not just on an arbitrary correlated restriction. Pick a representative row for each positive atom; by countability and Fubini this means that the kernel, in the first coordinate, depends only on its type label, up to $\nu_i^r$ null sets.

Let $P_j$ be conditional expectation in coordinate $j$ onto the type-label sigma-field, leaving other coordinates unrestricted, in the product probability space $(\Omega^r,\nu_i^r)$. Each $P_j$ fixes every $W_c$: for $j=1$ this is the row equality just proved, and for all other $j$ it follows by symmetry. The operators commute since they act on separate coordinates: this is immediate on products of bounded one-coordinate functions and extends by $L^1$ approximation and contraction to all integrable functions. Their composition is conditional expectation onto all the type labels, by the same product-function argument. Consequently every $W_c$ is constant almost everywhere on each product $A_{i,t_1}\times\cdots\times A_{i,t_r}$. Since the color vector was already deterministic almost everywhere, these constants form a point mass. Equivalence of $\nu_i$ and the restricted $\mu$ establishes admissibility in the reference measure.

For any $r$-tuple of type labels, the event that $r$ independent $R$ vertices have precisely those common labels has probability $\prod_{j=1}^rq_{t_j}>0$. Compatibility on that event implies that the deterministic colors of the $k$ coordinate families coincide. Thus the families have the same color template, as claimed.

## 4. Exact mass and equality

Let $B$ be a positive-mass clique and apply the preceding decomposition to $R=\mu^k|_B/\mu^k(B)$. Denote $a_{i,t}=\mu(A_{i,t})$. Inclusion (1), disjointness and Hölder's inequality give
$$
\mu^k(B)
\le\sum_t\prod_{i=1}^k a_{i,t}
\le\prod_{i=1}^k\left(\sum_ta_{i,t}^k\right)^{1/k}
\le\Gamma_k.
\tag{6}
$$
Every admissible family $(A_t)$ conversely gives the replica clique $B=\bigcup_t A_t^k$: for almost every $r$-tuple of matching-type vertices, the coordinate colors are deterministic and all equal. This follows for each fixed type tuple from the admissibility condition and the product reference, then by countable union. Its mass is exactly $\sum_t\mu(A_t)^k$. Taking suprema proves $\gamma_k=\Gamma_k$, including the zero case.

If $B$ realizes positive $\gamma_k$, all inequalities in (6) are equalities. The first forces equality with the full union of matching products modulo null sets. The last forces all factors $\sum_ta_{i,t}^k$ equal to $\Gamma_k$, since each is positive and at most $\Gamma_k$. Equality in Hölder forces the nonnegative sequences $(a_{i,t})_t$ proportional with the same proportionality across all entries; equivalently, their $k$th power sequences after normalization by their sums agree. Since the sums themselves are equal, the sequences agree, giving (2). The converse follows from the same mass calculation. In particular, whenever the replica supremum is attained and positive, a maximizing step family exists. Any duplicate row-type classes within such a maximizing family could be merged if all their template rows coincide; this would strictly increase the sum of $k$th powers, so no such duplicates occur at optimality. No uniqueness of the maximizing family as a subset of the original space is asserted.

## 5. A relative-entropy inequality for real orders

Now return to the general compatible probability $R$ of finite relative entropy. Its marginal entropies are finite by data processing. In the preceding common-type construction, $q=(q_t)$ is a probability and each $a_i=(a_{i,t})$ is a positive subprobability sequence. Complete each $a_i$ to a probability by adding a cemetery class of mass $1-\sum_ta_{i,t}$, to which $q$ assigns zero. Write $d_i=D(q\|a_i)\ge0$ for this discrete relative entropy. Data processing gives $d_i\le D(R_i\|\mu)$.

The joint type map sends $R$ to the diagonal distribution $q$, and the reference $\mu^k$ to the product of the completed $a_i$ distributions. Hence
$$
D(R\|\mu^k)\ge
D\left(q_{\rm diag}\middle\|\bigotimes_{i=1}^k a_i\right)
=(k-1)H(q)+\sum_{i=1}^k d_i.
\tag{7}
$$
For the identity even on countably infinite classes, use the chain rule for relative entropy with intermediary $q^{\otimes k}$: the diagonal law has all marginals $q$, so the reference change from $q^{\otimes k}$ to $\otimes_i a_i$ contributes $\sum_i d_i$, while its divergence from $q^{\otimes k}$ is $(k-1)H(q)$ (the likelihood ratio on a diagonal atom is $q_t^{1-k}$). This identity also follows by integrating the log ratios: the negative part of each marginal log likelihood is integrable because $-\sum_{q_t<a_{i,t}}q_t\log(q_t/a_{i,t})\le 1/e$ for subprobability reference. Thus no infinity-minus-infinity subtraction is involved. Finite joint entropy forces finite $H(q)=-\sum_tq_t\log q_t$. It follows that $L_i=-\sum_tq_t\log a_{i,t}=H(q)+d_i$ is finite. Put $L=k^{-1}\sum_iL_i$. Equations (7) and the marginal bounds say
$$
L-H(q)\le k^{-1}\sum_iD(R_i\|\mu),
\qquad
kL-H(q)\le D(R\|\mu^k).
$$

For each $i$ its admissible family's mass sum satisfies $\sum_ta_{i,t}^\alpha\le\Gamma_\alpha$, and the Gibbs inequality against the probability proportional to $a_{i,t}^\alpha$ gives
$$
-\log\Gamma_\alpha
\le-\log\sum_ta_{i,t}^\alpha
\le \alpha L_i-H(q).
$$
Average over $i$. Since $1<\alpha\le k$, both coefficients in the identity
$$
\alpha L-H(q)
={k-\alpha\over k-1}(L-H(q))
+{\alpha-1\over k-1}(kL-H(q))
$$
are nonnegative. The previous inequalities establish (3).

For completeness there is also an elementary entropy upper bound for every real $\alpha>1$, independent of the real-order bridge. With any deterministic step family, every ordered type word $(t_1,\ldots,t_n)$ has probability $\prod_j\mu(A_{t_j})$ and a deterministic labeled hypergraph, since its finitely many distinct-label edges lie in deterministic class products almost surely. Group words by their labeled graph. If $p_G$ denotes the actual law of the graph, convexity of the power (or superadditivity of $x^\alpha$) yields
$$
\sum_G p_G^\alpha\ge
\sum_{\text{type words}}\prod_j\mu(A_{t_j})^\alpha
=\left(\sum_t\mu(A_t)^\alpha\right)^n.
$$
The countable case follows by monotone convergence. Taking the supremum gives
$$
{H_\alpha(G_n)\over n}\le {-\log\Gamma_\alpha\over\alpha-1}
$$
when $\Gamma_\alpha>0$; the zero case is vacuous. Integer equality in the limit follows from the known replica clique-mass entropy rate and our structural theorem. The companion real-order bridge proves the matching general lower bound by applying (3) to a finite number of tilted replicas.

## Scope and antecedents

Classical measurable row/twin descriptions and equality in Hölder are not new ingredients. For ordinary graphons, the clique-density root theorem is the known Cooley–Kang–Pikhurko theorem (and it is also discussed by Hladky–Rocha, arXiv:1712.07367, concerning independent-set and clique mass). The structural result here evaluates the *replica* maximal clique mass through deterministic step regions of the original kernel, classifies its maximizing sets, and establishes the entropy inequality (3). The companion extends the original vertex-latent entropy formula to arbitrary arity and finite colors. Yuan, arXiv:2612.29593v1, treats hard random geometric graph collision and min entropy in specific settings; the present statement is a measurable kernel characterization, not a claim to the first graphon clique-density theorem or a new geometric packing bound. No claim is made for general Aldous–Hoover representations with latent variables shared by several edges but attached to tuples of size between one and $r$. Conditional independence of distinct edges given vertex labels is used both in the definition of the replica compatibility kernel and in the entropy application.
