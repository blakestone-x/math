# Typical-distance Gaussian limit for iid horizontal visibility graphs

Candidate companion to the exact Ponomarenko two-sided diameter/mean theorem frozen at 14440 bytes, SHA256 de39056b0b42ab9ddd2d774c9cb40eadf96fafb26bcd03d027b93208b16f6b6a. Independent audits pending. Same program, not a separate named conjecture.

Source A. Ponomarenko, arXiv:2604.19733v1, https://arxiv.org/pdf/2604.19733, Section 6 item 1, asks about graph properties including diameter of the two-sided sequential nearest-neighbor graph. The graph is exactly the iid continuous horizontal visibility graph (HVG), using negated insertion times. Luque–Lacasa–Ballesteros–Luque, PRE 80 046103 (2009), DOI10.1103/PhysRevE.80.046103, §IV.C Eq(26) gives a mean-length heuristic 2 log n and Fig8 numerical fit near 1.3 log n; Fano Yela et al PR Research 2 023069 (2020), DOI10.1103/PhysRevResearch.2.023069, gives the prior BST representation. The following exact Gaussian law is a further result, not a first claim on the logarithmic order or representation.

## Theorem

For the graph G_n on n linearly ordered positions inserted in uniform permutation, with each new vertex joined to the nearest earlier vertex on each existing side, let U,V be independent uniform vertices conditional on the graph. Then

[d(U,V)−(4/3)log n] / sqrt[(20/27)log n] → N(0,1)

in distribution. The convergence also holds conditionally in probability over G_n, in the following exact sense: for every bounded continuous function f, the integral of f against the conditional law (uniform ordered pair of vertices with replacement) converges in probability to its standard Gaussian integral. The empirical mean distance divided by log n tends to 4/3 in L^1. Sampling distinct pairs gives the same conclusions.

## 1. One-gap exact generating matrices

Start with an interval gap having either one boundary anchor (type C) or two adjacent boundary anchors (type A), both at height zero relative to the set of anchors. Insert j internal positions in uniform relative order. By rank insertion bijection, at this stage the j+1 active gaps are uniformly selected for the next insertion. Edges stay, and old distances to the anchors cannot decrease, because two existing gap endpoints are adjacent (a new length-two path merely duplicates an existing length-one edge). An active gap index h is its minimum anchor-distance endpoint height. The split rules are exactly

A_h → B_h+B_h,
B_h → B_h+A_{h+1},
C_h → C_{h+1}+B_h,

where B endpoint heights differ by one and C just has one endpoint.

For z near 1 in the complex plane define the column vector W_j(z) of active gap weight sums z^h by types (A,B,C), and the sum V_j(z) of z^d over the j inserted vertices, with d distance to anchor set. Initially W_0=e_i with i=A or C, V_0=0. Under a single insertion a vertex of distance h+1 is born. Therefore conditional expectations imply the exact deterministic identities

E W_{j+1}=[I+M(z)/(j+1)] E W_j,
E V_{j+1}−E V_j=z 1^T E W_j/(j+1),

where

M(z) =
[−1  z   0
  2  0   1
  0  0  z−1].

At z=1 its three eigenvalues are 1,−2,0. In a sufficiently small disk around 1 their distinct analytic continuations are

λ_±(z)=(-1±sqrt(1+8z))/2, λ_C(z)=z−1,

choosing the square root positive at z=1. Their spectral projectors P_r(z) are analytic by the finite spectral polynomial formula P_r=∏_{s≠r}(M−λ_s I)/(λ_r−λ_s).

Define Q_j(λ)=∏_{k=1}^j(1+λ/k), with Q_0=1. Summing the second recurrence and substituting the first gives

E V_N(z) = z ∑_r (1^T P_r(z)e_i) [Q_N(λ_r(z))−1]/λ_r(z),

where the quotient at λ=0 is analytic by Q_N(0)=1. This exact identity follows from telescoping Q_{j+1}−Q_j=λ Q_j/(j+1). Uniformly on compact complex neighborhoods of λ=1,

Q_N(λ)=N^λ/Γ(1+λ)(1+O(N^{-1})),

by the gamma-ratio expansion. For λ near −2, the whole product is O(N^{Re λ}) uniformly, using the same expression (1/Γ entire), or removing the first three factors and summing logarithms; the corresponding quotient is O(1). For λ near 0, write the quotient as Σ_{j<N}Q_j(λ)/(j+1), bounded uniformly by O(N^δ log N) when |λ|≤δ and δ>0 small. The analytic leading coefficient

c_i(z)= z 1^T P_+(z)e_i / [λ_+(z) Γ(1+λ_+(z))]

satisfies c_i(1)=1, since E V_N(1)=N and the other terms are o(N). It is therefore nonzero on a sufficiently small fixed neighborhood of 1. Taking δ small (e.g. <1/10, with Re λ_+>9/10 there), the nonleading contributions relative to N^{λ_+} are uniformly O(N^{-c}) for some c>0.

For D_N^{(i)}, distance to anchors of a uniform inserted vertex, the exact asymptotic PGF is therefore

E z^{D_N^{(i)}} = c_i(z) N^{λ_+(z)−1}(1+O(N^{-c}))

for both types, uniformly in that fixed complex neighborhood. This implies the one-gap CLT directly by substituting z=e^{it/sqrt(log N)} and expanding:

λ_+(e^u) = 1+(2/3)u+(5/27)u²+O(u³).

Thus (D_N^{(i)}−(2/3)log N)/sqrt(log N) converges to a Gaussian of variance 10/27. There is no growth restriction on sample N other than N→∞, and the same uniform expansion controls any finitely many N whose logarithms differ from log n by a bounded amount while N→∞.

## 2. Finite-sample separation into independent anchor gaps

The Cartesian priority tree splits each interval by its earliest pivot. All descendant priority orders in disjoint children are independent uniform, conditional on the pivot positions and the exposed ancestor splits. This follows directly from a uniform permutation restricted to disjoint subsets, conditional on the first element, and inductively. Uniform sample positions, drawn independently of the graph, remain conditionally independent uniform in their assigned interval gaps after conditioning on their membership in these gaps.

Fix an integer m≥2 independent of n and sample U_1,...,U_m independently uniformly. Expose the first K Cartesian levels (root pivot at depth 0); call the remaining strict interval gaps depth-K cells. Define good exposure as follows: all sample positions lie in distinct such cells; each of their cell sizes is at least η n, for some fixed η>0. We claim that for every ε>0 one can choose finite K and η>0 such that the good event has probability at least 1−ε for all sufficiently large n.

First for each pair sampled, its probability of both reaching the same depth-K cell is ≤(2/3)^K by the exact recursion in Section 4 of the diameter proof: at each common gap size M, uniform pivot gives same strict-child probability (M−1)(2M−1)/(3M²). Union bound handles all pairs. Next show all depth-K gaps have size at least η n except probability small: choose δ∈(0,1/2), and require each of the finitely many exposed splits to have both child sizes at least δ times parent size. Given parent size M, pivot uniform and failure probability at most 2δ+2/M. On all preceding successes, M≥δ^K n. A union bound over at most 2^K−1 splits gives failure probability ≤(2^K−1)(2δ+2/(δ^Kn)). On success all cells have size ≥δ^K n, thus η=δ^K. At most 2^K−1 pivots are exposed, so probability any sample hits one is ≤m 2^K/n. Choose K to suppress pair failures, then δ to suppress split failures, finally n large.

Condition on the exposed pivots and cell membership of all samples. On good exposure, each sample lives in its own cell with an independent uniform internal permutation and an independent uniform position; hence the distances D_j to its cell anchor set are conditionally independent, each with one of the one-gap laws in Section 1 of size N_j∈[η n,n]. A cell at an exterior endpoint of the whole graph has one anchor; all others two adjacent anchors. The anchor set does not include any internal vertex; for any depth-K cell the distance from a cell interior vertex to its anchor set computed within cell plus anchors equals its global distance to that set, since every path leaving a cell must meet an anchor (the visibility criterion).

For different cells, any route between their interiors must meet both anchor sets. The sets may intersect, but initial and final portions of any route up to first respective exits/entries have length at least D_i+D_j, with no double-counted edges because cell interiors are disjoint. Conversely one can connect chosen nearest anchors through the root by a path of length at most 2K: each exposed pivot at depth k<K has root distance at most k, as each level increases height by at most one (the root has height zero). Hence

D_i+D_j ≤ d(U_i,U_j) ≤ D_i+D_j+2K.

These are inequalities for actual graph shortest distances, including paths through other cells.

Put X_j=(D_j−(2/3)log n)/sqrt(log n) on good exposure. For fixed K,η the conditional joint characteristic function converges uniformly over good exposures to that of m independent variance-10/27 centered Gaussians, by the one-gap result and |log N_j−log n|≤|log η|. The bounded distance error 2K vanishes on the sqrt(log n) scale. Since ε was arbitrary, for any finite family of distinct-pair indices the joint graph-distance limit after centering (4/3)log n and dividing by sqrt(log n) is the corresponding family of sums Y_i+Y_j of independent N(0,10/27) variables. This joint conclusion allows shared sample labels, e.g. covariance 10/27 for pairs sharing one sample. It also proves the stated annealed one-pair law (m=2).

## 3. Conditional-in-probability law and mean

Write Z_n(u,v) for the normalized graph distance in the theorem and μ_n(f)=n^{-2}∑_{u,v}f(Z_n(u,v)). The annealed law yields E μ_n(f)→Ef(Z) for Z standard normal. The four-sample joint limit just proved gives independent standard Gaussian limits for the disjoint pairs (1,2) and (3,4). Sampling conditionally independently with replacement yields

E[μ_n(f)^2]= E[f(Z_n(U_1,U_2)) f(Z_n(U_3,U_4))]→(Ef(Z))²

for bounded continuous real f. Thus μ_n(f) converges in L², in particular in probability, to the claimed Gaussian integral. This is a conditional Gaussian weak limit in probability, not an almost-sure quenched statement.

By the annealed CLT, d(U,V)/log n→4/3 in probability (the Gaussian normalized variable is tight). The exact mean estimate from the diameter proof gives E[d(U,V)/log n]→4/3; nonnegativity then yields L¹ convergence, via E|X−c|=EX−c+2E[(c−X)_+] and bounded convergence in probability for the second term. Jensen gives L¹ convergence of the conditional mean distance. Conditioning on distinct pairs changes the conditional law by total variation at most 1/n and the empirical conditional mean by deterministic factor n/(n−1) because diagonal distances are zero.

## Priority and exclusions

The method uses the familiar analytic quasi-powers principle but derives the relevant generating matrix and exact exponential coefficient from the source graph. The proof of the resulting conditional Gaussian law is explicit and does not assume concentration of graph distances or tree depth. Initial direct searches returned prior HVG degree/mean heuristic and Cartesian tree encoding, as credited above. Current exact repo gate for source ID and name was empty; comprehensive external priority remains pending. No claim for fixed directionless K, tied or dependent input heights, second-order diameter, or a uniform-in-n algorithmic approximation beyond this limit.
