# Sharp giant-component threshold in the layers model on an Erdős–Rényi graph

**Status: two independent internal mathematical audits passed, plus exact numerical certificate independently reproduced. Priority provisional; no external peer review.** We answer the exact threshold question posed by Jonathan Hermon in *Infinite and Giant Components in the Layers Percolation Model*, ALEA 15 (2018), 121–149, Question 5.4, p.147, DOI 10.30757/ALEA.v15-06, https://alea.math.cnrs.fr/articles/v15/15-06.pdf; arXiv:1611.01693 §5.3. The source asks for the critical c for the existence of a giant component in T_3(G(n,c/n)), and explicitly notes that monotonicity in c is not obvious. This theorem resolves the existence threshold including equality, and extends to every fixed number of layers. It does not assert an exact giant fraction, uniqueness of the finite giant, critical-window scaling, or the separate lattice Question 1.2.

## 1. The theorem

Let G_n be the simple graph G(n,c/n), for fixed c>0 and n>c. Give all vertices independent uniform ages in [0,1]. Let T_k(G_n) be the induced graph on vertices with at most k−1 younger neighbors. Empty graph largest-component order is zero. Put F_j(x)=e^(−x) sum_{r=0}^j x^r/r! for integers j≥0, and F_j(x)=0 for j<0.

For k≥2 solve the initial-value problem
\[
 \begin{pmatrix}u'\\v'\end{pmatrix}
 =
 \begin{pmatrix}F_{k-2}(x)&F_{k-1}(x)\\
 -F_{k-3}(x)&-F_{k-2}(x)\end{pmatrix}
 \begin{pmatrix}u\\v\end{pmatrix},\qquad
 u(0)=0,\quad v(0)=1.                         \tag{1}
\]
The first positive zero of v is denoted c_k, with c_k=∞ if there is no zero.

**Theorem.** For each fixed k≥3, c_k∈(1,∞), and:

- If c≤c_k, the largest component of T_k(G_n) is o_P(n).
- If c>c_k, for some ε=ε(c,k)>0, the largest component has at least εn vertices with probability tending to one.

Moreover c_3≈1.5299147, with the certified bracket 1.528<c_3<1.532. The thresholds are strictly decreasing c_3>c_4>⋯ and converge to 1. For k=2 no giant occurs for any fixed finite c, and for k=1 the retained graph has no edges.

The approximate decimal beyond the certified bracket is an ordinary numerical illustration, not a certified digit claim. The exact definition is the first zero in (1). The statement is a sharp giant/non-giant classification, not a coupling asserting that the retained vertex sets are monotone in c.

## 2. The marked-tree attempt process

Consider a Poisson(c) Galton–Watson tree with independent uniform ages, scaled to [0,c]. Conditional on a vertex age x, its children's scaled ages form a Poisson point process of rate one on [0,c]. A nonroot vertex is approached from its parent; call the approach an attempt, of type (a,x), where a=1 if the parent's age is smaller than x, and a=0 otherwise. An attempted vertex produces no children if it fails the layer condition. If it satisfies the condition, it produces one attempt at every child, including children that will themselves fail. Thus the random reproduction is defined entirely by the attempted vertex type and its independent Poisson process. Its child's type is (0,y) for y<x, and (1,y) for y>x. Ancestor acceptance can have depended on the child age but not on that child's own offspring, so conditional on the types at a generation the subsequent reproduction variables are independent. The root is treated as an attempt with flag 0 and no parent. This process survives forever exactly when the root is in an infinite cluster of T_k on the tree: failed attempts have no descendants, and an infinite path of reproducing attempts is a path of acceptable vertices. Finite branching ensures that an infinite connected cluster has arbitrary levels.

For a bounded nonnegative pair f=(f_0,f_1) on [0,c], the expected total child weight per attempt is the positive linear operator
\[
 (K_{k,c} f)_a(x)
 =F_{k-2-a}(x)\int_0^x f_0(y)\,dy
  +F_{k-1-a}(x)\int_x^c f_1(y)\,dy.              \tag{2}
\]
Indeed, for an extra specified child y<x, the residual number of younger children is Poisson(x), and at most k−2−a are permitted; for y>x the limit is k−1−a. This elementary Poisson identity follows, for instance, by conditioning on the counts in [0,x) and (x,c] and using r P(Pois(t)=r)=t P(Pois(t)=r−1). The same formula covers x=0,c and artificial flag choices at endpoints, regardless of whether those types have probability zero.

If v in (1) remains positive on [0,b), then u'=F_{k-2}u+F_{k-1}v and u(0)=0 imply u(x)>0 for x>0 there. Also v'=−F_{k-3}u−F_{k-2}v<0 before the first zero. At any first finite zero r>0 for k≥3, u(r)>0 and v'(r)=−F_{k-3}(r)u(r)<0. The solution exists uniquely for all x≥0 by ordinary linear ODE theory.

If c=c_k<∞, define
\[
 f_0(x)=u'(x),\qquad f_1(x)=-v'(x),\quad 0\le x\le c_k .
\]
These functions are continuous and strictly positive on the closed interval, including both endpoints, by (1). They satisfy
\[
 \int_0^x f_0=u(x),\qquad \int_x^{c_k} f_1=v(x),
 \qquad K_{k,c_k}f=f.                            \tag{3}
\]
For any c<c_k the same definition using (1) on [0,c] yields continuous strictly positive functions. In this case the second integral is v(x)−v(c), and
\[
 (K_{k,c}f)_a(x)=f_a(x)-F_{k-1-a}(x)v(c).
\]
Since v(c)>0 and F_{k-1-a}>0 on this compact interval, there is δ>0 such that Kf≤(1−δ)f componentwise.

For any c>c_k with k≥3, extend the positive harmonic pair in (3) to [0,c] by assigning the same small positive constant m to both components for c_k<x≤c. For x≤c_k the additional interval contributes m(c−c_k)F_{k-1-a}(x), giving a strictly positive uniform margin over f. For x>c_k the first integral in (2) contains the positive integral of f_0 over [0,c_k]. Its coefficient F_{k-2-a}(x) is bounded below by a positive constant for k≥3 and x∈[c_k,c]. Choose m smaller than half that lower bound times the integral. This proves, for some δ>0,
\[
 0<\inf f_a(x)\le\sup f_a(x)<∞,\qquad K_{k,c}f\ge(1+\delta)f. \tag{4}
\]
The extended pair is piecewise continuous with only a possible jump at c_k.

We use a basic deterministic comparison repeatedly. A positive bounded pair with a uniform positive lower bound satisfying Kf≤(1−δ)f cannot coexist with a positive bounded pair g having a uniform positive lower bound and Kg≥g. To see this, there are finite constants A,B>0 with g≤Af and f≤Bg. Iterating positivity gives g≤K^t g≤A(1−δ)^t f, a contradiction as t→∞. Likewise Kf=f is incompatible with Kg≥(1+δ)g under the same bounds.

## 3. Location and hierarchy of critical values

For k=3 set w=u+(1+x)v. Equation (1) reduces exactly to
\[
 v'=-e^{-x}w,\qquad
 w'=[1-e^{-x}(x+x^2/2)]v,\qquad v(0)=w(0)=1.       \tag{5}
\]
The bracket is strictly positive for x≥0 because e^x>x+x²/2. If v had no zero, w would be strictly increasing from 1 and v(x)=1−∫_0^x e^{-t}w(t)dt. The integral over [0,∞) is strictly larger than 1, a contradiction. Thus c_3 is finite. Equation (5) also gives v'<0 through its first zero.

For every k≥3, K_{k,c}≥K_{3,c} on nonnegative inputs. If v in (1) for k had no zero up to any c>c_3, its strict subeigenfunction from §2 would contradict the positive super-eigenfunction (4) for k=3, by comparison. Hence c_k≤c_3 and is finite. In fact for adjacent k≥3, c_{k+1}<c_k. At c=c_k take the harmonic f in (3). Because the F_j strictly increase in j at every x>0, h:=K_{k+1,c_k}f satisfies h≥f with strict inequality in both coordinates for every x>0 (at least one of the two integrals is positive). Then K_{k+1,c_k}(h−f) is continuous and strictly positive everywhere, including x=0 and x=c_k, by (2); its minimum is positive. Thus K_{k+1,c_k}h≥(1+δ)h. For c'<c_k sufficiently close to c_k, restriction of h to [0,c'] retains a strict margin because only the integral over [c',c_k] is removed, with uniformly bounded integrand and coefficient. By the subcritical comparison, c' cannot be smaller than c_{k+1}; this proves strict decrease.

Next c_k>1. At c=1 the pair 1 satisfies K_{k,1}1≤1, strictly in both coordinates at each x>0, since F_j(x)<1 for every finite j and x>0 (and F_j=0 for negative j). At x=0 the integral formula gives (K_{k,1}²1)_a(0)<1 as well. For x>0, K²1≤K1<1. Continuity and compactness give K²1≤(1−δ)1. The existence of any c_k≤1 implies a harmonic or strict super-eigenfunction on [0,1] by (3)–(4), contradicting iteration of this inequality. Finally for any c>1, the functions F_{k-3},F_{k-2},F_{k-1} tend to 1 uniformly over [0,c] as k→∞. Hence K_{k,c}1≥(1+δ)1 for large k, forcing c>c_k by the strict or exact comparisons of §2. Thus c_k↓1.

For k=2 equation (1) has v'=-F_0 v, so v(x)=exp(e^{-x}−1)>0 for every finite x. Its u' and -v' are strictly positive, and the strict subcritical comparison of §2 applies for every c. For k=1, no two adjacent vertices can both be local age minima, so T_1 has no edges.

### A reproducible numerical bracket for k=3

For completeness use (5) on [0,2], write y=(v,w), A(x)=[[0,−e^-x],[1−e^-x(x+x²/2),0]]. Its induced infinity matrix norm is at most 1, and ||A'||_∞≤1 on this interval since the derivative of the lower-left entry is −e^-x(1−x²/2). Gronwall gives ||y||∞≤e² and consequently ||y''||∞≤2e². The forward Euler iterate at x=i h, h=10^-5, obeys the global error bound
\[
  \|y(x)-y_i\|_\infty
    \le h e^2((1+h)^i-1)
    \le h e^2(e^2-1)<0.000474.                  \tag{6}
\]
To certify the Euler iterates, use intervals with fixed-point denominator S=10^18. Addition and negation are exact; multiplication of intervals is enclosed by the outward-rounded minimum and maximum of the four endpoint products divided by S. The factor e^-h is enclosed by [1−h+h²/2−h³/6,1−h+h²/2] by the alternating Taylor series. Maintain e_i enclosing e^(-ih) by multiplying this factor each step. In the simultaneous Euler update use q_i=e_i(x_i+x_i²/2) and
\[
  v_{i+1}=v_i-h e_i w_i,\qquad
  w_{i+1}=w_i+h(1-q_i)v_i.
\]
All x_i and x_i+x_i²/2 are exact fixed-point numbers. The exact directed-rounded intervals for v_{152800} and v_{153200}, respectively, are:
\[
 [587206610528687,587206622091974]/10^{18},\quad
 [-649629439535038,-649629427934579]/10^{18}.
\]
Thus by (6) the exact v(1.528)>0 and v(1.532)<0. To ensure the first zero lies between these values, note that y never vanishes simultaneously by uniqueness for the linear ODE; let φ be its continuous angle chosen φ(0)=π/4 in the (v,w)-plane. Equation (5) gives
\[
  \phi'=\frac{(1-e^{-x}(x+x²/2))v²+e^{-x}w²}{v²+w²}
       \in (0,1].
\]
The second positive zero of v would require φ to reach 3π/2, impossible before elapsed time 5π/4>2. The bracket is therefore for the first zero, not a later one. See the standalone integer checker. The finer illustrative approximate value 1.5299147 is obtained by decreasing-step ordinary fourth-order Runge–Kutta integration, and is not needed anywhere in the proof.

## 4. No giant at or below the threshold

In the marked Galton–Watson attempt process let W_t be the total f-weight at generation t. For c<c_k, including all c for k=2, the strict subeigenfunction yields E[W_{t+1}|past]≤(1−δ)W_t. Since each surviving attempt has weight bounded below, survival probability to generation t tends to zero.

At c=c_k<∞, (3) shows W_t is a nonnegative martingale with finite expectation (initial weight bounded and the next generation expectation finite by (2)). It converges almost surely to a finite limit. Because f has a positive minimum, on this event the number of attempted vertices at every generation is bounded by some finite, possibly random, integer M. Every attempted vertex has conditional probability at least e^-c of zero children (its Poisson child count is zero). Conditional on a generation with at most M attempts, the probability that the whole next generation is empty is at least e^-cM. For any deterministic integer M, iterating this bound over t generations gives probability at most (1−e^-cM)^t of survival to time t with every previous generation size≤M. Therefore the event of surviving forever with bounded generation sizes has probability zero by countable union over M. This proves extinction also at equality.

To transfer to the finite graph, for any fixed integer M consider a uniform root and the event that its retained component has at least M vertices. It is determined by the marked original graph ball of radius M+1: a connected M-vertex witness can be taken within distance M−1 from the root, and each of its vertex acceptabilities is determined by its immediate neighbors. The rooted marked balls of G(n,c/n) converge in law for each fixed radius to those of the marked Poisson(c) Galton–Watson tree. One elementary proof exposes breadth-first neighborhoods up to the fixed radius, truncates their total size at L, uses independent binomial(c/n) offspring convergence to Poisson(c), and notes collision probability O(L²/n) on the truncation; the limiting ball is finite almost surely so L can then tend to infinity. Independent continuous ages attach without ambiguity at every fixed finite combinatorial ball. Thus the probability of the witness tends to the tree probability. Under extinction these limiting probabilities tend to zero with M.

If L_1 is the largest retained component order and ε>0, the event L_1≥εn (for εn≥M) forces at least fraction ε of vertices to have retained component size≥M. By Markov's inequality
\[
  P(L_1\ge\varepsilon n)
  \le \varepsilon^{-1}P(\text{uniform root component size}\ge M).
\]
Taking limsup in n and then M→∞ proves L_1=o_P(n). The simpler k=1 conclusion was already noted.

## 5. Supercriticality in the finite graph

A direct finite-graph proof is important because the retained vertices are not independent and ordinary site-percolation theorems do not directly apply.

### 5.1. Age quantization and conservative retention

Fix k≥3 and c>c_k. Choose f as in (4), with positive margin δ. Divide [0,c] into finitely many bins I_1,…,I_B, in age order, with positive lengths l_i and right endpoints x_i. Include c_k as a bin endpoint and later take the mesh small. A bin-i vertex will be retained conservatively only if its total number of incident edges to bins j≤i is at most k−1, and its total degree is at most a fixed large integer D. In particular both ends of a same-bin edge count the other as younger. For the simple graph this retention implies actual T_k membership, since every genuinely younger neighbor lies in a bin j≤i. The rule depends only on the vector d=(d_1,…,d_B) of counts of incident half-edges by destination bin. The cap D is imposed only for this lower graph. Define R_i(d)=1 if both conservative inequalities hold, and 0 otherwise.

On the scaled Poisson tree use independent Poisson(l_h) random variables P_h, h=1,…,B. The relevant type of a pending half-edge is (j,i), its source and target bins. Define its deterministic weight
\[
  z_{ji}=f_a(x_i),\qquad a=1\{j\le i\}.
\]
When it reaches a retained new vertex of bin i, other half-edges to bins h carry weights z_{ih}. The mean addition weight, before excluding previously discovered vertices, in the ideal size-biased distribution is
\[
 \sum_{h=1}^B z_{ih}
 \frac{E[P_j(P_h-1\{h=j\}) R_i(P)]}{l_j}.         \tag{7}
\]
This uses the usual size bias by the number P_j of compatible stubs. The Poisson two-fold factorial identity (for j=h it is the second factorial moment) gives
\[
  \frac{E[P_j(P_h-1\{h=j\}) R_i(P)]}{l_j}
     =l_h E R_i(P+e_j+e_h).
\]
Without degree cap D the last expectation is F_{k-1-a-b}(x_i), where b=1\{h≤i\}, since the sum of Poisson means over h≤i is x_i. Thus the uncapped sum is
\[
  F_{k-2-a}(x_i)\sum_{h<i} l_h f_0(x_h)
  +F_{k-2-a}(x_i) l_i f_1(x_i)
  +F_{k-1-a}(x_i)\sum_{h>i}l_h f_1(x_h).
\]
Here same-bin child h=i carries flag 1, not 0; the discrepancy from (2) at x_i is bounded by a constant times l_i in addition to Riemann-sum errors. Since each f component is continuous on either side of c_k with finite one-sided limits, and the bins align with that boundary, the Riemann-sum errors on all prefixes and suffixes tend uniformly to zero as the mesh decreases. (The possible exceptional endpoint value at c_k can be assigned to the left interval, and it changes no integral.) Hence (7) without the cap exceeds z_{ji} by a fixed uniform positive margin when the mesh is small, by (4) and the positive infimum of f.

Restoring the degree cap changes the expectation of R_i(P+e_j+e_h) by at most P(Pois(c)>D−2), uniformly in j,i,h. It changes the mean addition weight by at most c sup f × that probability. Fix the bins sufficiently fine and then D sufficiently large (at least 2), so there is a constant γ>0 with (7)≥z_{ji}+4γ for all pairs j,i. This establishes the desired strictly positive weight growth using only finitely many types. Write z_min>0 and z_max<∞ for their minimum and maximum.

### 5.2. Poissonized graph and exact conditional matchings

For large n set λ_n=c/(n−c). Construct a multigraph on labeled vertices with independent Poisson(λ_n) numbers of edges for each unordered distinct pair, and independent Poisson(λ_n/2) loops at each vertex. Use independent uniform scaled ages. Let S_n be the event that there are no loops and all ordinary multiplicities are at most one. Then
\[
 P(S_n)=e^{-n\lambda_n/2}[e^{-\lambda_n}(1+\lambda_n)]^{n(n-1)/2}
 \longrightarrow \exp(-c/2-c²/4)>0,
\]
and conditional on S_n the graph is exactly G(n,c/n) because λ_n/(1+λ_n)=c/n; ages remain independent. Therefore a with-high-probability property of the multigraph conservative retention transfers to the simple graph, where the conservative lower graph is an actual subgraph of T_k.

Conditional on the bin labels, one can sample this multigraph as follows. For each i<h take a Poisson(λ_n n_i n_h) number of edges and choose their two endpoints independently uniformly in their respective bins. Within each bin i take a Poisson(λ_n n_i²/2) number of edges and independently choose two ordered uniform endpoints within that bin. This gives exactly the pair intensities and loop intensities above by Poisson thinning. Conditional on the vector of degrees by destination bin of every vertex (intra-bin loops contribute two stubs), the edge endpoints match as independent uniform bijections of compatible stub pools for i<h, and independent uniform perfect matchings within each bin i. To prove this explicitly, give each stub a distinguishable index at its vertex. The independent uniform endpoint lists, conditional on their multiplicities, are uniform random permutations of these labeled stubs after independent within-vertex random indexing. Inter-bin lists on the two sides are independent. Intra-bin pairing of consecutive elements of a uniform list yields the uniform perfect matching. Different pools use independent endpoint lists, and the conditioning factorizes over pools. This also proves the deferred-decisions rule: after any already revealed compatible pairs, the remaining matching in each pool is uniform.

Let d_h(v) denote the stubs at vertex v destined for bin h. For each i,j put L_{ij}=sum_{v in bin i}d_j(v); for i≠j it equals L_{ji}. With probability tending to one:
\[
 n_i/n\to l_i/c,\qquad L_{ij}/n\to l_i l_j/c>0, \tag{8}
\]
and for all finitely many i,j,h
\[
 \frac1{n_i}\sum_{v\in i} d_j(v)(d_h(v)-1\{h=j\})R_i(d(v))
 \longrightarrow E[P_j(P_h-1\{h=j\})R_i(P)].     \tag{9}
\]
Also the number of conservatively retained vertices of any bin i with exactly one stub (say to its own bin) is asymptotically a positive fraction of n.

Here is a proof of the empirical statements. The bin sizes obey multinomial concentration by the law of large numbers. Given asymptotically typical bin sizes, at a fixed vertex of bin i, the counts to distinct other bins are independent Poisson(λ_n n_h). Its count to its own bin is Poisson(λ_n(n_i−1)) plus twice an independent Poisson(λ_n/2) loop count. Thus its vector converges to the independent Poisson(l_h) vector. Functions in (9) are bounded because R_i imposes D; the one-stub indicator is bounded too. For any two distinct vertices the vectors share only their single Poisson edge-multiplicity variable (all other underlying edge variables independent). Replacing that variable by an independent copy changes each bounded function with probability O(1/n), giving covariance O(1/n) with a constant depending only on the fixed function bound. Consequently variances of the empirical averages tend to zero. The total pool sizes L have direct Poisson concentration from the endpoint construction (within a bin L_{ii} is twice its Poisson edge count). The positive one-stub probabilities are l_i e^{-c}>0 under the limiting Poisson vector; they meet the retention criteria. This proves (8)–(9) jointly, with no independence assertion about vertex retention itself.

In particular, on an event of probability tending to one, the conditioned degree data satisfy deterministic bounds L_{ij}≥b n for one constant b>0, each bin has at least b' n retained one-stub vertices for a constant b'>0, and by (7)–(9)
\[
 \frac{\sum_{v\in i}d_j(v)R_i(d(v))
    \sum_h (d_h(v)-1\{h=j\})z_{ih}}{L_{ij}}
   \ \ge z_{ji}+3\gamma
 \quad\text{for every }j,i.                    \tag{10}
\]
In this expression the product with d_j is zero when d_j=0; if d_j>0 all other degree factors are nonnegative. From here on condition on any data meeting these deterministic inequalities and uniform-matchings law. All bounds below are uniform in those data.

### 5.3. Positive drift of the active-stub exploration

Explore components of retained vertices only. A trial starts at an as-yet undiscovered retained one-stub vertex; its incident unmatched stub goes into an active queue. Repeatedly choose any active stub of type (j,i) and reveal its uniformly random compatible partner. Remove the chosen stub. If the partner is at an undiscovered retained vertex of bin i, discover that vertex and activate all its other stubs. If the partner is at a discarded vertex, activate nothing. If the partner is another active stub, remove that other stub too. A retained vertex previously discovered in a completed trial has no free stubs, because every one of its stubs was processed before the trial's queue emptied. Every undiscovered retained vertex has all its stubs free: a revealed pair to such a vertex would have discovered it. This proves by induction that each trial explores precisely one retained connected component, unless it is stopped early by our global budget. Discarded vertices can be encountered repeatedly without activating any of their stubs, which is harmless.

Let W be the sum of active weights z, and let T be the total number of revealed pairs in all trials. Fix a small constant η>0 below; stop the entire procedure if T reaches floor(η n). Also allow at most J_n=ceil(log n / p_*) trials, where p_*>0 will be a fixed success-probability parameter. Prior to either cap, the number of discovered retained vertices is bounded by T+J_n, since each pair reveals at most one and each trial starts at one. Let A=T+J_n. The numerator in (10), when restricted to undiscovered retained vertices, loses at most A D² z_max. Indeed each removed vertex has total degree≤D, so contributes at most D² z_max. The remaining compatible pool size for matching the chosen stub is at most L_{ij}; for intra-bin matching exclude the chosen stub, still at most L_{ii}. All terms over undiscovered vertices are nonnegative, and their stubs are all free. Therefore the conditional expected total new active weight is at least
\[
 z_{ji}+3\gamma - \frac{A D² z_{\max}}{bn}.
\]
The probability of matching to a second active stub is at most AD/(bn−2T−1), since at most AD stubs belong to discovered retained vertices, at most 2T stubs in any pool have been consumed, and only intra-bin matching additionally excludes the selected stub. This contributes an extra loss of at most that probability times z_max. Removal of the first active stub is exactly z_{ji}. Choose η sufficiently small depending on fixed b,b',D,z_max,γ, and take n sufficiently large (J_n=o(n)), so uniformly before the caps, during a nonempty trial,
\[
 E[\Delta W\mid\mathcal F]\ge\gamma,\qquad
 |\Delta W|\le B_0=(D+2)z_{\max}.                 \tag{11}
\]
We also choose η<b'/4, ensuring that at every trial start at least one of the b'n retained one-stub vertices in a fixed bin is still undiscovered (since at most T+J_n have been discovered). Its stub is necessarily free. The initial W is at least z_min.

There is a fixed θ>0 such that E[e^{-θ ΔW} |F]≤1 throughout (11): Taylor's bound e^{-θ x}≤1−θx+θ²B_0²e^{θ B_0}/2 for |x|≤B_0, and choosing θ sufficiently small, give it. Thus e^{-θ W} is a supermartingale within each trial, stopped at empty queue or global pair budget. The stopping index is bounded by floor(η n), so optional stopping gives
\[
 P(\text{queue empties before the trial reaches global budget}
      \mid\text{trial past})
 \le e^{-\theta z_{\min}}.
\]
Even if a queue empties on exactly the budget-reaching pair, count that as reaching the budget. Hence each trial reaches the global pair budget with conditional probability at least p:=1−e^{-θz_min}>0. Choose p_*≤p fixed, for instance p_*=p. If a trial fails, a fresh undiscovered retained one-stub seed exists by the preceding bound. The probability that the global budget has not been reached by J_n trials is therefore at most (1−p)^{J_n}=o(1).

We must ensure that reaching the budget identifies a single large component, rather than accumulated lengthy failed trials. For any trial, condition on its entire preceding history. Denote its stopping index (relative to its own start) by τ, stopping at queue empty or global budget. Let M_t be the stopped martingale formed by subtracting the conditional drift from increments of W through τ and maintaining zero increments thereafter. Its increments are bounded by 2B_0. On the event of a failed trial with τ=t, W_t=0 and the cumulative drift through t is at least γt by (11), so M_t≤−γt−W_0≤−γt. Azuma–Hoeffding gives for t≥1
\[
  P(\tau=t,\ \text{trial fails}\mid\text{past})
  \le \exp(-\gamma² t/(8 B_0²)).
\]
Summing over t≥C log n with sufficiently large C bounds the probability of any long failed trial among J_n by o(1), uniformly in the conditioning. Thus with probability tending to one, a trial reaches the global budget and all prior failed trials have combined length O(log²n). That successful trial must itself reveal at least η n/2 pairs for large n.

Every revealed pair during a trial originates from an active stub of a retained vertex discovered in that trial. A retained vertex has at most D stubs. Consequently the successful trial has discovered at least η n/(2D) retained vertices, all in the same retained component. This establishes the supercritical giant with probability tending to one in the Poissonized multigraph uniformly over the good degree data. By §5.2 conditioning on S_n transfers it to G(n,c/n) and then conservative retention embeds the giant in T_k. This completes the theorem.

## 6. Significance and prior scope

This is a full answer to the threshold question as stated by Hermon, including the critical value's exact ODE definition and absence of a linear component at equality. The source ALEA 2018 p.146–147 already proves a giant for certain bounded-degree random graphs with minimum degree at least three and discusses why an ER angle is more difficult; it records that no giant exists for c−1 sufficiently small and leaves the transition and critical c open. It also proves that T_2 on locally finite graphs has only finite components almost surely; no originality is claimed for that result. The new candidate solves the whole fixed-c ER threshold, not merely a near-threshold estimate or a statement on a limiting tree. The attempt process is guided by ordinary Galton–Watson/Poisson factorial identities, and the conditional configuration pairings and Azuma inequality are classical; no novelty is claimed for these tools in isolation.

Conventional searches on 26 December 2026 used exact arXiv:1611.01693, 2018 article title and Question 5.4, Hermon and ER/layers/critical c/giant threshold and earlier FHR arXiv:1401.6681, author's UBC publication site https://personal.math.ubc.ca/~jhermon/, focused GitHub/aiXiv and WRS indexed site queries. These located the original papers and adjacent ordinary percolation results but no matching critical constant or whole ER threshold proof. Direct search of the current user's math repository for both exact original arXiv IDs returned no result. Specialist nonindexed archives have not been exhaustively checked; priority remains provisional and should be independently screened. No human peer review or Lean verification is claimed.

### References

- J. Hermon, *Infinite and Giant Components in the Layers Percolation Model*, ALEA 15 (2018), 121–149. DOI 10.30757/ALEA.v15-06; arXiv:1611.01693. https://alea.math.cnrs.fr/articles/v15/15-06.pdf
- U. Feige, J. Hermon, D. Reichman, *On giant components and treewidth in the layers model*, Random Structures & Algorithms 48 (2016), 524–545, DOI 10.1002/rsa.20597; arXiv:1401.6681.
- R. Lyons, Y. Peres, *Probability on Trees and Networks*, Cambridge University Press (2016), Section 13.3 for Azuma-style concentration and the source's standard branching-process background.

