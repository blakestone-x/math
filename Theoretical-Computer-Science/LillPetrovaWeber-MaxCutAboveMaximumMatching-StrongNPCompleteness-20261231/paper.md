# MaxCut above the maximum-matching lower bound is strongly NP-complete at excess one

Blake Stone — 31 December 2026

## 1. Exact result

For a finite undirected simple graph G=(V,E) with positive integer edge weights w, write w(E) for total edge weight, ν_w(G) for maximum matching weight, and mc(G,w) for maximum cut weight. The Gutin–Yeo matching lower bound is

    B(G,w) = (w(E)+ν_w(G))/2 ≤ mc(G,w).

This follows by crossing every edge of a maximum matching, orienting the two ends of each matched pair independently and uniformly, and giving each unmatched vertex an independent uniform side. Every unmatched edge has probability 1/2 of crossing.

**Theorem.** Deciding whether mc(G,w)≥B(G,w)+1 is strongly NP-complete, even for connected simple graphs having a unique maximum-weight perfect matching (which may be supplied explicitly) and polynomially bounded positive integer weights. Consequently the problem of MaxCut parameterized by additive excess above the matching lower bound is para-NP-hard, and thus is not in XP or FPT unless P=NP.

More precisely, given an arbitrary n-vertex simple graph H and integer 2≤K≤n, a deterministic polynomial-time construction below produces a connected simple weighted graph G on 4(n+1) vertices, edge weights O(n³), unique maximum-weight perfect matching N, and integer B(G,w), such that

    mc(G,w)−B(G,w) = 2 max{0, ω(H)−K+1}.           (1)

Here ω(H) denotes the clique number of H. Thus yes-instances beat the bound by at least two; no-instances attain it exactly. The reduction also shows strong NP-hardness of recognizing whether the bound is strictly improvable, and coNP-completeness of deciding equality to the bound.

**Source question.** Jonas Lill, Kalina Petrova and Simon Weber, *Linear-Time MaxCut in Multigraphs Parameterized Above the Poljak–Turzík Bound*, Algorithmica 87 (2025), 983–1007, DOI 10.1007/s00453-025-01306-y, actual §5.1.3 pp. 996–997 (also IPEC 2024 §5, DOI 10.4230/LIPIcs.IPEC.2024.2; arXiv:2407.01071), identify the maximum-matching lower bound as a candidate for a fixed-parameter algorithm because maximum matching is efficiently computable. Theorem 1 gives a negative complexity resolution of that specific candidate. Their positive algorithm for the Poljak–Turzík minimum-spanning-forest guarantee is not contradicted. Their separate kernel question and real-weight question are not addressed.

## 2. An exact ternary representation by matched twins

Let J be a finite index set of physical blocks. For each i∈J introduce two vertices i₁,i₂ and the internal edge {i₁,i₂} of integer weight W_i>0. For certain distinct i,j introduce all four edges between their two-vertex blocks, each of the same positive integer weight c_ij. For absent block pairs set c_ij=0 and introduce no edge. This defines a simple graph, with the internal edges as a perfect matching N.

Suppose W_i>c_ij and W_j>c_ij on every actual cross-block edge. Give each vertex of block i charge W_i/2. An internal edge weight equals its two endpoint charges; a cross-block edge weight is strictly less than the sum of its endpoint charges. In any matching each vertex is used at most once. Hence the weight of any matching is at most the total charge Σ_i W_i=w(N), with strict inequality if it contains any cross-block edge or leaves any vertex unmatched. If it contains no cross-block edge and is perfect, it is exactly N. Thus N is the unique maximum-weight matching, without any hypothesis about absolute sums of incident cross weights.

For an arbitrary cut choose spins x_{i,1},x_{i,2}∈{-1,1} and define its ternary label

    q_i = (x_{i,1}+x_{i,2})/2 ∈ {-1,0,1}.

All ternary label vectors are realizable by cuts: choose both spins equal to a nonzero label or opposite for label zero. Because N is maximum, the lower bound is

    B = Σ_i W_i + 2 Σ_{i<j} c_ij,

an integer. In the internal edge of block i the cut weight equals W_i(1−q_i²). On the four cross edges of common weight c_ij it equals

    Σ_{a,b∈{1,2}} c_ij(1−x_{i,a}x_{j,b})/2
      = 2c_ij−2c_ij q_i q_j.

Thus the surplus above the *actual* matching guarantee is exactly

    S(q) = −Σ_i W_i q_i² −2 Σ_{i<j} c_ij q_i q_j,  (2)

and its maximum over ternary labels equals mc(G,w)−B. In particular the all-zero label vector attains the guarantee.

The common-weight four-edge pattern eliminates the independent signs inside opposite-spin matched pairs. It leaves a signed ternary interaction between active same-spin pairs, which is the mechanism of the reduction. No edge of negative weight will be used.

## 3. Reduction from CLIQUE

Let the vertices of H be 1,...,n, let Ebar contain its unordered distinct nonedges, and assume 2≤K≤n. Restricting CLIQUE to this range loses no hardness (the excluded thresholds are trivial). Put

    D=n+1, C=Dn+1,
    U=n(C+1)+D binom(n,2),
    M=2U+1.

All are positive integers, M=O(n³) and M>max(C+1,D). For each variable i=0,1,...,n use two physical blocks A_i and B_i, each with two vertices. Define d_0=K−1 and d_i=C for i≥1. Give each internal matched edge in A_i and B_i the same weight M+d_i.

Introduce precisely the following block pairs and weights (each means all four cross edges):
- A_i,B_i for all i=0,...,n with weight M;
- A_0,B_i for all i=1,...,n with weight C+1;
- A_i,A_j for all {i,j}∈Ebar with weight D.

These block pairs are distinct, so no edge multiplicity or overlap arises. All weights positive, and each cross-block weight is at most M, strictly below both incident internal weights since d_i≥1. The charge proof in §2 establishes the claimed unique maximum matching. The graph is connected: each pair A_i,B_i is fully linked, and for every i≥1 there are all four edges from A_0 to B_i; A_0 is linked to B_0 as well. All vertices number 4(n+1), edges O(n²), weights O(n³) independently of the binary representation of the threshold k=1. In fact unary weight encoding is polynomial in n.

Let a_i,b_i denote the ternary labels of A_i,B_i, respectively. Substituting into (2), the exact surplus becomes

    S(a,b)=−M Σ_{i=0}^n (a_i+b_i)²
           −Σ_{i=0}^n d_i(a_i²+b_i²)
           −2(C+1) a_0 Σ_{i=1}^n b_i
           −2D Σ_{{i,j}∈Ebar} a_i a_j .          (3)

In particular the penalty −M(a_i+b_i)² was realized using only positive edges: the two diagonal contributions −M a_i²−M b_i² are the internal weights, and the cross weight M provides −2M a_i b_i.

If a_i+b_i≠0 for any i, then Σ(a_i+b_i)²≥1 because the labels are integers. The second term of (3) is nonpositive and the sum of the absolute values of the two final terms is at most 2U. Therefore S≤−M+2U=−1. Since the all-zero label cut has S=0, every maximizing cut must satisfy b_i=−a_i at all i. Every such consistent assignment is realizable independently by cuts on the individual blocks, so optimization over this restricted family is exact.

Write t=a_0 and z_i=a_i for i=1,...,n. Under consistency, (3) equals twice the following integer-valued quadratic function on ternary labels:

    Q(t,z)=−(K−1)t² −C Σ_i z_i²
            +(C+1)t Σ_i z_i −D Σ_{{i,j}∈Ebar} z_i z_j.     (4)

In particular no rescaling of the matching lower bound has been hidden: the equality (3) already uses the actual maximum matching, and (4) follows by exact substitution.

## 4. Exact optimum of the ternary function

When t=0, put s=# {i:z_i≠0}. The absolute value of the last term in (4) is at most D binom(s,2), so Q≤−Cs+D binom(s,2). This is strictly negative for s≥1 because C>Dn, and is zero for z=0.

When t≠0, simultaneous negation of t,z leaves Q unchanged; take t=1. If z_i=−1, then replacing z_i by zero raises the diagonal plus anchor contribution by 2C+1. The possible adverse change from the nonedge term is at most D(n−1) in magnitude (each other label has absolute value ≤1). Thus the change is strictly positive. Repeating removes all negative entries. Consequently any maximum amongst t=1 assignments has z_i∈{0,1}.

Let S={i:z_i=1}, s=|S|, and let q be the number of unordered nonedges in H[S]. For these assignments (4) simplifies to

    Q(1,z)=s−(K−1)−Dq.                             (5)

If S is not a clique, q≥1. Delete an endpoint i of a nonedge in H[S]; s decreases by 1 and q decreases by at least 1, so Q increases by at least D−1=n>0. After finitely many such deletions the set is a clique (the empty set is allowed), and the value is no smaller. Conversely every clique gives exactly its size minus K−1. The maximum when t=1 is therefore ω(H)−K+1. Including the t=0 case and symmetry gives max Q=max{0,ω(H)−K+1}. Combining this with (3) and the inconsistency bound proves (1).

The resulting instance has mc≥B+1 exactly when ω(H)≥K. If ω(H)<K, all cuts have value at most B, and the all-zero ternary assignment crosses the matching and attains B. If ω(H)≥K, a maximum clique gives a cut of weight B+2(ω(H)−K+1)≥B+2. Thus the fixed excess is exactly one and there is no ambiguity with fractional thresholds.

CLIQUE is NP-complete (Karp 1972); the reduction uses numbers bounded polynomially in the number of H vertices, hence proves strong NP-hardness. The target problem is in NP since a cut is a certificate and the integer maximum-weight matching value can be computed in polynomial bit complexity by weighted matching algorithms; in our restricted instances it is explicitly the sum of the internal weights. Equality mc=B is the complement of strict improvability and is in coNP; the same reduction gives coNP-hardness by complementing CLIQUE. For the unrestricted weighted integer problem B may be half-integral, but all constructed B are integers, so strong NP-hardness at excess 1 and at strict improvability separately holds without requiring their equivalence in all instances. Therefore the parameterization by integer additive excess is para-NP-hard even on this connected weighted simple family.

No unweighted-simple-graph hardness claim is made. For positive real weights there is an additional scaling issue and the source asks a different question. The polynomial integer weights can of course be expanded into parallel edges if multigraph input is preferred, but the simple graph formulation above is already enough.

## 5. Finite diagnostic (not a premise)

The following exact Python diagnostic checks every graph on n=2,3,4 labeled vertices and every K in 2,...,n. It directly evaluates the consistent form of (3) over all ternary vectors, checks (1) against exhaustive clique enumeration, and includes all negative/zero label combinations in that exhaustive optimization. Inconsistent vectors are excluded by the universal algebraic M bound, not by experimental assumption. Run with Python 3; output PASS 210 all graph/threshold instances n<=4.

```python
from itertools import combinations, product
cnt=0
for n in range(2,5):
    Eall=list(combinations(range(1,n+1),2))
    D=n+1; C=D*n+1
    U=n*(C+1)+D*len(Eall); M=2*U+1
    for mask in range(1<<len(Eall)):
        non=[e for j,e in enumerate(Eall) if not mask>>j&1]
        om=max(sum(z) for z in product((0,1),repeat=n)
               if all(not(z[i-1] and z[j-1]) for i,j in non))
        for k in range(2,n+1):
            ds=[k-1]+[C]*n
            best=-10**20
            for a in product((-1,0,1),repeat=n+1):
                b=tuple(-v for v in a)
                surplus=-sum(M*(a[i]+b[i])**2
                             +ds[i]*(a[i]**2+b[i]**2)
                             for i in range(n+1))
                surplus-=2*(C+1)*sum(a[0]*b[i] for i in range(1,n+1))
                surplus-=2*D*sum(a[i]*a[j] for i,j in non)
                best=max(best,surplus)
            assert (best>=1)==(om>=k)
            assert best==2*max(0,om-k+1)
            cnt+=1
print('PASS',cnt,'all graph/threshold instances n<=4')
```

## 6. Source credit and priority

The source of the above-guarantee candidate is Lill–Petrova–Weber, Algorithmica 87 (2025), 983–1007, DOI [10.1007/s00453-025-01306-y](https://doi.org/10.1007/s00453-025-01306-y), actual publisher full text §5.1.3, which explicitly states the maximum matching bound and distinguishes it from the NP-hard maximum-weight DFS-tree bound. See also their conference version IPEC2024.2 §5. The matching lower bound itself is from Gregory Gutin and Anders Yeo, *Lower Bounds for Maximum Weighted Cut*, SIAM J. Discrete Math. (2023), DOI [10.1137/21M1411913](https://doi.org/10.1137/21M1411913), not a new bound. Gutin–Mnich survey arXiv:2207.12278 §5 Open Problem2 asks for the complexity above computable weighted lower bounds; the minimum-spanning-forest case was already positively answered by LPW. Classical weighted matching (Edmonds), CLIQUE (Karp 1972), and the standard ±1 expression for cuts are used as antecedents.

Own repository search exact 2407.01071 returned zero; DOI query found only the existing distinct Khargeliia–Sagunov weighted MaxCut above maximum spanning tree packet (Dec28). Own query for MaxCut above maximum matching found no same guarantee theorem (distinct maximum spanning tree, planar, and token variants reviewed from search metadata). Raw WRS 14,045 and AIRR 5,021 entries had no 2407.01071/DOI exact match and no relevant classical maxcut-plus-matching title or abstract (AIRR matches were quantum Hamiltonians or triangle-free sparse halves). Targeted current/historical source and exact theorem searches returned LPW's open candidate and different Poljak–Turzík/Edwards–Erdős and spanning-tree parameterizations; no same guarantee hardness theorem surfaced. Targeted aiXiv, certxiv, Hexagon, WRS query did not return an exact result. Separate independent priority and cold mathematical gates requested. Neither generic MaxCut hardness nor weighted matching algorithm is being claimed as novel. The specific result is hardness at fixed excess above the efficiently computed Gutin–Yeo maximum matching guarantee, with an exact objective-preserving clique formula.
