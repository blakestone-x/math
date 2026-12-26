# Lin–Lin exact independent cold audit: mathematics PASS, counting reduction label correction required

Manuscript exact 16662 B SHA e914be87d84bc24dec626b5760b3e7c4cb93d3de59b56087defbca4455046860. Mathematical proof and explicit reduction PASS subject to precise source complexity convention. The phrase "#P-complete under polynomial-time metric reductions" is not established by cited prior. Replace by "#P-complete under polynomial-time Turing reductions, via an explicit multiplicative metric reduction from counting proper regular edge-colorings." This distinction is material and correction needed before publishing. Primary Cai–Govorov PDF arXiv2010.04910v1 §2 printed p3 explicitly defines ≤T and ≡T as polynomial-time Turing reduction/equivalence; Theorems1.1/1.2 p2 use prior multigraph Holant hardness. Their starting #P-completeness is therefore in Turing sense. The new two exact multiplicative gadgets are one-query metric reductions but do not themselves strengthen the starting #P hardness type. Correct citation title The Complexity of Counting Edge Colorings for Simple Graphs (DOI10.1016/j.tcs.2021.07.033). The decision NP and counting Turing hardness results otherwise stand.

Source: direct arXiv:2509.17069v2, p1 semistrong matching definition; p4 Theorem3.1 and p5 Fig3 B_k (for k=3 exactly u-u1-w1-v1-v); p17 §5 asks bipartite/C4-free complexity and partial k-tree extension. Figure directly inspected. For odd k≥5 the prior B_k contains 4-cycles. Thus exact s3 restricted hardness clearly prior and credited; genuine all-palette branching gadget distinct.

Proof cold reconstruction. Every old/dummy terminal has degree exactly s and therefore every color incident. Central b has s−1 distinct inner colors. For the color of b-a_i, a_i has two active neighbors b and t_i (terminal saturated), hence unprotected. b must be protected, all other a_j cannot be active in that color; own a_i outer edge differs by properness. For every inner color this excludes it on every outer edge. Thus all outer edges use unique omitted color. Conversely central b sees exactly one active neighbor per inner color because each other a_j only active in its own inner color and omitted color; a_i protected on outer edge since b inactive in omitted color; pendant leaves always protected. This checks private gadget independence despite shared old terminals and shows counts: permutation of s−1 inner labels plus s−3 independent dummy pendant permutations, factor ((s−1)!)^(s−2) per original edge. Bipartite sides and fourfold subdivision of every underlying cycle correct; dummy branches are trees, planarity preserved. A simple regular planar graph has girth≥3, hence planar generated H≥12. No planar decision hardness claim.

High-girth preprocessing: take fixed s-regular simple Erdős–Sachs large-girth graph, bipartite double cover preserves girth since nonbacktracking closed walk projects (unique lift of next neighbor, a projected reversal would immediately repeat vertex). Equal side cardinalities in each s-regular component. Hall yields perfect matching then iterative matching decomposition into s colors. Open one edge xy, attach original endpoints u,v. For a prescribed color, count incidences at left vs right side; both sides saturated and all internal edges cancel, forcing attachment color indicators identical. Conversely restored xy with matching color gives one complete F coloring; number fixed-color choices h=C(F;s)/s positive integer via palette symmetry. F−xy may be disconnected but does not harm count or cycle proof; any cycle entering via attachment must leave other, and traversal internal length≥g−1 else reinsert xy to violate girth. G' stays simple s-regular, girth≥g, then H≥4g. Factor h^|E| and integer power computation polynomial. NP/#P membership fixed labelled palette.

DP: nice graph decomposition processed edges unique; forgetting vertex after all incident edges. Status 0/P/U uniquely final per color, not an arbitrary protected endpoint choice. Matching counts I≤1; active induced degree counts all introduced graph edges (not just selected color), capped2; P never capped2; final active iff I=1; D=1 for P, D=2 for U. Thus no double counting by guessed statuses. Bag profile ≤11^(t+1). Introduce-vertex splitting by status and factor multinomial counts all new labelled assignments. Introduce-edge selected profile multiplicity h, I increment only selected, D for all colors; reject P2 consistently. Forget validates then projects and sums. At join disjoint processed edges and subtree vertices outside bag, common statuses must agree; I add and D cap-add. For fixed labelled left object, row-multinomial # assignments of right profiles at prescribed contingency matrix; symmetry gives exact number right objects per labelled profile assignment A_R/(q!/∏hR!). Product integer and displayed factor correct. Each full gluing unique child restrictions; no missing orbit due unseen interior histories. Counts ≤q^M3^(qn) for q≥1; fixed-width polynomial in q and graph size. Falling-factorial C(q)=∑ c_j(q)_j, c_j=Δ^jC(0)/j!, standard exact forward difference and empty graph cases. For binary q huge evaluate polynomial after q≤M preprocessing, output bit length ≤M log q; fixed-width not claimed FPT in t.

Independent exact finite verification: 38 test instances all n2 graphs q1..3, all n3 graphs q1..2, 8 n4 graphs q1..2. Direct brute colorings compared against independently enumerated labelled status child tables on arbitrary two-edge-set split, anonymous histogram and all distinct right-profile permutations, orbit division, final forget constraints. All agree; code below. Not an exhaustive graph theorem proof, just join sanity. Priority theoretical source claims limited and provisional.

```python
from itertools import product,combinations
from collections import Counter
from fractions import Fraction
from math import factorial

def check(n,E,q):
    # independently count full labeled coloring via active sets
    brute=0
    for edgecols in product(range(q),repeat=len(E)):
        ok=True
        for c in range(q):
            chosen=[e for i,e in enumerate(E) if edgecols[i]==c]
            A=[v for e in chosen for v in e]
            if len(set(A))!=len(A):ok=False;break
            A=set(A)
            d={v:sum((u==v and w in A)or(w==v and u in A) for u,w in E) for v in A}
            if any(d[u]!=1 and d[w]!=1 for u,w in chosen):ok=False;break
        brute+=ok
    def child(edges):
        # labeled partial statuses on all n vertices, direct constraints
        h=Counter()
        for cols in product(range(q),repeat=len(edges)):
            I=[[0]*n for c in range(q)]
            for (u,v),c in zip(edges,cols):I[c][u]+=1;I[c][v]+=1
            if any(x>1 for row in I for x in row):continue
            domains=[(1,2) if I[c][v] else (0,1,2) for c in range(q) for v in range(n)]
            for sig in product(*domains):
                P=[sig[c*n:(c+1)*n] for c in range(q)]
                if any(P[c][u]!=1 and P[c][v]!=1 for (u,v),c in zip(edges,cols)):continue
                DD=[[0]*n for c in range(q)]
                for u,v in edges:
                    for c in range(q):
                        if P[c][u] and P[c][v]:
                            DD[c][u]+=1;DD[c][v]+=1
                if any(P[c][v]==1 and DD[c][v]>1 for c in range(q) for v in range(n)):continue
                h[tuple(sorted(tuple((P[c][v],I[c][v],min(DD[c][v],2)) for v in range(n)) for c in range(q)))]+=1
        return h
    L,R=child(E[::2]),child(E[1::2])
    # Enumerate right assignments via independent permutations. Divide by profile orbit size.
    from itertools import permutations
    ans=Fraction(0)
    from collections import defaultdict
    def signs(x):return tuple(sorted(tuple(v[0] for v in p) for p in x))
    groups=defaultdict(list)
    for r,b in R.items():groups[signs(r)].append((r,b))
    for left,a in L.items():
        for right,b in groups[signs(left)]:
            perms=set(permutations(right))
            for r in perms:
                ok=True
                for lp,rp in zip(left,r):
                    for (s,i,d),(t,j,e) in zip(lp,rp):
                        if s!=t or i+j>1 or (s==0 and (i+j or d+e)) or (s!=0 and i+j!=1) or (s==1 and d+e!=1) or (s==2 and d+e<2):
                            ok=False;break
                    if not ok:break
                if ok:ans+=Fraction(a*b,len(perms))
    assert ans==brute,(n,E,q,ans,brute)
    return brute
# all 8 3-vertex graphs for q1,2,3; and representative small joins at n4 q1,2
count=0
for n in [2,3,4]:
    pool=list(combinations(range(n),2))
    masks=range(1<<len(pool)) if n<4 else [0,3,7,11,15,21,31,63]
    for m in masks:
        E=[e for i,e in enumerate(pool) if m>>i&1]
        for q in range(1,4 if n==2 else 3):
            check(n,E,q);count+=1
print("PASS exact joined partial-profile counts",count,"cases")

```
Output: PASS exact joined partial-profile counts 38 cases.
