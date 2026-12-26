# Generic large-sample local stability criterion for translation-rank stationary mappings

Research companion to the four-point counterexample to Aldous–Cruz–Feng Conjecture 5. This is a structural theorem, not another conjecture resolution. The exact original model and comparison are in Aldous, Cruz and Feng, arXiv:2403.18153v1, §§4–5.1 (https://arxiv.org/abs/2403.18153). Independent internal mathematical audit passed; scholarly priority not established.

## Theorem

Let V be the elementary abelian group (Z/2)^m, m≥1, n=2^m, with an ordering g_0=0,g_1,…,g_{n−1} of its elements. Use any finite metric whose distances from x appear in strict increasing order at x+g_0,…,x+g_{n−1} for every x∈V. Such distances can all be made distinct over unordered pairs of distinct vertices, and the metric can be realized in Euclidean R^{n−1}.

For a positive probability distribution θ on V, draw k independent samples from θ with replacement and jump from x to the j-th closest sample, counting repetitions. Write Γ_{j,k}(θ) for the unique stationary distribution. The uniform distribution U is fixed for every j,k.

Suppose 1≤j_k≤k and j_k/k→q∈(0,1), with q not an integer multiple of 1/n. Let r be the unique index satisfying r/n<q<(r+1)/n. For each nontrivial character χ:V→{−1,+1}, write χ_a=χ(g_a), and S_b=Σ_{a=0}^{b−1}χ_a for b=1,…,n−1. If χ_r=+1, define the nonempty set
 B_χ={b∈{1,…,n−1}:χ_{b−1}≠χ_b}.
Assume that among these indices the quantity
 I(q||b/n)=q log(qn/b)+(1−q)log((1−q)/(1−b/n))
has a unique minimizer b_χ. Then the following dichotomy holds.

* If for each χ with χ_r=+1 one has S_{b_χ}=0, then, for every sufficiently large k, U is a locally strictly attracting fixed point. Its entire tangent derivative tends to zero as k→∞, and its basin contains a relatively open set in the full simplex.
* Otherwise U is a hyperbolic unstable fixed point for every sufficiently large k. More precisely, its real tangent eigenvalues corresponding to χ with χ_r=−1 or S_{b_χ}=0 tend to zero; every other tangent eigenvalue has absolute value of order k and is eventually larger than one in modulus.

The excluded q are a finite set for any fixed n and rank order: in addition to rank endpoints, a tie between distinct b,c occurs at at most one q because I(q||b/n)−I(q||c/n) is affine in q with nonzero slope. No assertion is made at those excluded values, where competing terms can alter the outcome. Instability is a local Lyapunov statement, not a global claim about the measure of the basin.

## Realization of the rank metric

For a nonzero displacement g, the pairs {x,x+g} are a perfect matching of V, because every element is its own inverse. These matchings partition all unordered pairs, and each vertex meets exactly one pair per matching. Order the matchings by the prescribed rank g_a and arbitrarily order pairs within each matching. Give them distinct lengths in [1,1+ε], with the prescribed strict global order. For ε<1 all triangles satisfy the triangle inequality. To realize these distances in Euclidean R^{n−1}, choose a base vertex 0. The Gram matrix on the remaining n−1 vertices has entries (d(0,x)^2+d(0,y)^2−d(x,y)^2)/2, interpreting d(x,x)=0. At all distances equal to 1 it is (I+J)/2 and strictly positive definite. By continuity it remains positive definite for sufficiently small ε. A Gram factorization realizes the vertices. The theorem needs only ranks, hence any such realization has the same stationary map.

## Exact stationary derivative

Set F(t)=P(Bin(k,t)≥j) and f(t)=F'(t)=k C(k−1,j−1)t^{j−1}(1−t)^{k−j}. Write F_b=F(b/n), f_b=f(b/n), including F_0=0,F_n=1. At general θ, define C_b(x)=Σ_{a=0}^{b−1}θ(x+g_a), so C_0=0 and C_n=1. The transition probability from x to x+g_a is F(C_{a+1}(x))−F(C_a(x)). This formula incorporates repeated samples and hence exactly matches the source's rule. When all θ coordinates are positive, every transition is at least θ(y)^k>0 (event all samples equal y). Therefore the chain has a unique stationary distribution; Cramer's rule applied to the stationary linear system with mass constraint shows that Γ is analytic locally at U, since the stationary eigenvalue 1 is simple.

At U, each row translates the displacement law p_a=F_{a+1}−F_a. The matrix is doubly stochastic, so Γ(U)=U. It is diagonal on the orthogonal character basis, with eigenvalue e_χ=Σ_a p_a χ_a. All p_a are strictly positive, so 1−e_χ>0 for nontrivial χ. Its value is
 D_χ=1−e_χ=2 Σ_{a:χ_a=−1} p_a.
Differentiate the stationarity identity at U in tangent direction h:
 DΓ_U[h](I−P)=U DP_U[h].
Take h(x)=χ(x). Then dC_b(x)=χ(x)S_b, with S_0=S_n=0. For y=x+g_a, χ(x)=χ(y)χ_a. Consequently (U DP_U[h])(y) equals χ(y) times
 B_χ^*= (1/n)Σ_{a=0}^{n−1}χ_a (f_{a+1}S_{a+1}−f_a S_a)
       = (1/n)Σ_{b=1}^{n−1}(χ_{b−1}−χ_b) S_b f_b.
The endpoint derivatives are immaterial because C_0 and C_n are constant. Thus all tangent eigenvalues are exactly
 v_χ=B_χ^*/D_χ.
This derivation is valid for arbitrary j,k and unchanged under choice of Euclidean realization.

## Large-sample estimates and proof of dichotomy

Write q_k=j_k/k. For each fixed interior t=b/n≠q, Stirling's formula applied uniformly with q_k in a compact subset of (0,1) gives
 P(Bin(k,t)=j_k)=Θ(k^{-1/2} exp(−k I(q_k||t))).
The same holds with j_k−1 instead of j_k, since their adjacent mass ratio is bounded above and below by constants for fixed t and q_k near q. Constants below can depend on n,q and the rank order.

If t<q, the upper tail F(t) has the order of the mass at j_k: successive binomial mass ratios above that index are at most a fixed c<1 for large k. If t>q, the lower tail 1−F(t) analogously has the order of the mass at j_k−1. Combining with the exact derivative identities
 f(t)=(j_k/t)P(Bin(k,t)=j_k)
     =((k−j_k+1)/(1−t))P(Bin(k,t)=j_k−1)
gives f(t)=Θ(k) times the relevant rare tail and f(t)→0 exponentially. The strict rank hypothesis ensures that every f_b has this decay.

The displacement law p_a converges to the point mass on a=r, by the binomial law and the strict inequalities defining r. If χ_r=−1, D_χ→2 while B_χ^*→0, proving that v_χ→0.

Consider now χ_r=+1. Partition the negative rank indices into maximal consecutive blocks [a,c]. Each contributes F_{c+1}−F_a to D_χ/2. The block lies strictly left or strictly right of r. For a block left of r, its contribution is asymptotic to F_{c+1}, since F_a is zero if a=0 and otherwise exponentially smaller: t↦I(q||t) is strictly decreasing on t<q. For a block right of r, contribution is asymptotic to 1−F_a; the farther right tail at c+1 is exponentially smaller or zero at n. These dominant endpoints are all sign-change boundaries. The minimum relative entropy over all sign-change boundaries is necessarily one of these facing endpoints, because the other endpoint of a block lies farther away on the same side and has strictly greater entropy. There is at least one negative index since χ is nontrivial and half its values are negative.

Under the unique minimum assumption, b_χ has strictly smaller relative entropy than every other transition boundary. By continuity this difference remains bounded below by a positive constant for q_k sufficiently close to q. Therefore the sum defining D_χ is asymptotic to twice the single relevant rare tail at t=b_χ/n. The numerator B_χ^* is a finite sum supported only at sign-change boundaries. If S_{b_χ}=0, its term at the unique minimum vanishes, and all others are exponentially smaller than D_χ (the polynomial k factor is harmless). Thus v_χ→0. If S_{b_χ}≠0, the coefficient (χ_{b_χ−1}−χ_{b_χ})S_{b_χ}/n is nonzero, so the numerator is asymptotic to that coefficient times f(b_χ/n). The derivative-to-tail ratio above now gives |v_χ|=Θ(k). This also proves that cancellation by subdominant terms cannot change the result.

The character basis is orthogonal in the Euclidean tangent norm (relative to the probability simplex). The real diagonal eigenvalues above therefore give the exact operator norm max|v_χ|. If they all tend to zero then, for sufficiently large k, the derivative at U has norm less than one. Differentiability on an interior neighborhood gives a small closed relative ball on which Γ is Lipschitz with constant less than one, and the ball maps into itself because U is fixed. All points in that ball converge to U. If at least one modulus grows linearly, and the others tend to zero or grow linearly, the derivative has no eigenvalues on the unit circle and has an unstable eigenspace. The finite-dimensional discrete-time linearized-instability theorem gives local Lyapunov instability for a C¹ map. This standard implication does not require Γ to be globally invertible. Alternatively, using the orthogonal splitting, take a cone where the stable component's norm is at most the unstable component's norm. The linear part expands the unstable component by a factor greater than one and contracts the stable component. By making the neighborhood small so the nonlinear remainder is bounded by ε times total displacement, the cone is invariant while its points remain in the neighborhood and its unstable norm grows by a fixed factor greater than one. Arbitrarily close nonzero initial points in the cone eventually leave, giving Lyapunov instability. This proves the asserted dichotomy.

## Example and scope

For V=(Z/2)^2 and order (0,1,2,3) in XOR notation, choose q in (1/2,log 2/log 3); this lies inside rank r=2. Of the three characters, two have χ_r=−1. The remaining character is χ=(1,−1,1,−1), with signs (+,−,+,−). Its negative blocks are singleton ranks 1 and 3. The facing boundaries are b=2 and b=3. I(q||3/4)−I(q||1/2)=log2−qlog3>0, so b=2 uniquely wins; b=1 is farther left and worse. S_2=1−1=0. Therefore U is locally attracting, recovering the asymptotic family of four-point counterexamples from the main paper without computing three eigenvalues explicitly. The finite (j,k)=(40,66) certificate is supplied separately by the main paper and is not a consequence of this asymptotic theorem alone.

This is an exact generic asymptotic criterion in elementary-abelian translation-rank metrics. It does not classify nongeneric entropy ties, arbitrary finite metric stationary maps, nonuniform fixed points, or possible global basin behavior. No source-priority claim is attached to the companion.
