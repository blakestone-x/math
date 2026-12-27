# Generalized Sierpiński isolation: exact connected linear-gap counterexamples to Problem 6.4

Candidate mathematical result, 27 December 2026; independent proof and priority review required. No public edits, no Lean claim.

## Primary source and exact question

Boštjan Brešar, Tanja Dravec, Daniel P. Johnston, Kirsti Kuenzel, Douglas F. Rall, Aleksandra Tepeh, *Isolation number: Cartesian and lexicographic products and generalized Sierpiński graphs*, arXiv:2508.16338v1, https://arxiv.org/html/2508.16338v1 §5 and §6, Problem 6.4; published journal article, direct https://www.sciencedirect.com/science/article/pii/S0012365X26004322 (published body repeats Problem 6.4). Problem 6.4 asks whether a universal constant bounds the difference between the two base-level parameters used in Theorems 5.1 and 5.3 for all graphs. We establish an exact family with unbounded difference already for connected graphs, and prove the optimal universal order of gap is linear in base graph order. This is not a claim about the distinct Cartesian product Problems 6.1–6.3.

Pre-investment direct search found no exact match in conventional primary results, including targeted searches on the title, source identifier and Problem 6.4, and the authors' follow-up arXiv:2608.25752 ("On the isolation numbers in graph products"), which is on graph products rather than this Sierpiński question. Direct specialist aiXiv and Left to Solve search URLs inaccessible to the hosted tool; targeted site search no exact match. Latest repo code search 2508.16338 returned no files, broader "Sierpinski isolation" at current snapshot 7862f4667fdb4a9ac4bdc26ecf341f821f48e9cc yielded only unrelated topology and other manuscripts, and "Brešar isolation" returned none. This is provisional prior screening, not a priority guarantee. Independent direct registry and current repo recheck required before public claim.

## Definitions and theorem

Fix a finite simple base graph G=(V,E), with n=|V|. The level-2 generalized Sierpiński graph S=S_G² has vertices (a,b) in V×V. For each fixed a it contains the row copy of G, i.e. edges (a,b)(a,c) if bc is an edge of G. It also contains cross edges (a,b)(b,a) if ab is an edge of G. Extreme set X consists of (a,a). A set D isolates S if each edge has at least one endpoint in N_S[D]. Define L(G)=ι(S|X), where X is treated as pre-dominated, i.e. each edge has at least one endpoint in N_S[D] union X. Define R(G)=ξ(S) as in the source: an isolating set of S whose undominated extremes have independent labels in G, minimized among isolating sets of size at most the domination number of S. Equivalently minimize without that size restriction, since any minimum dominating set of S is feasible.

Thus R requires hitting (dominating at least one endpoint of) every ordinary edge of S and every artificial constraint {(a,a),(b,b)} for ab in E. Artificial constraints are not edges of S and do not alter its closed neighborhoods. For every G,
  0 <= R(G)-L(G) <= n.                                            (1)
Indeed any R-set is L-feasible, and adding all X to an L-set makes it R-feasible with size at most L+n in the unrestricted equivalent minimization.

**Theorem.** Let H have vertex labels 0,...,5 and edge set
  E_H = {02,03,05,14,24,35}.                                       (2)
This is a triangle 0,3,5 with a 3-edge pendant path 0,2,4,1. For every integer m>=2 let G_m be m vertex-disjoint copies H_j of H, augmented by one hub vertex h adjacent precisely to the local vertex 0_j of each copy. Then G_m is connected, has 6m+1 vertices, and
  L(G_m)=12m²-m,   R(G_m)=12m²,   R(G_m)-L(G_m)=m.                  (3)
In particular the connected family has gap (n-1)/6; together with (1), the maximal gap over n-vertex graphs has linear order. If exact every n (not only subsequence) is desired, disjointly adjoin at most 5 isolated vertices to the disjoint-copy construction below; additivity makes the gap unchanged. The connected-family claim is along n=6m+1 only. Neither (3) nor the source sandwich yields the exact isolation number of S_G^t for t>=3; no such assertion is made.

## Local robust certificate (hand-checkable)

Encode each vertex (a,b) of S_H² by integer 6a+b from 0 to 35. For every ordinary edge e={u,v} define its mandatory set C(e)=N_S[u] union N_S[v]. Selecting an isolating set demands at least one selected vertex in C(e) whenever e has neither endpoint freely pre-dominated. All C(e) below use ordinary S_H² neighborhoods.

Let Z={0,6,12,18,24,30} be the entire local column 0, and X={0,7,14,21,28,35} the extremes. We first prove the robust lower bound 9 even if both Z and X are freely dominated. The following nine ordinary edges avoid Z union X. Their mandatory sets are explicitly:

| edge | C(edge) |
|---|---|
| 1,4 | 1,2,4 |
| 3,5 | 0,3,5,18,30 |
| 9,11 | 6,9,11 |
| 13,16 | 13,14,16,26 |
| 15,17 | 12,15,17 |
| 19,22 | 19,20,22 |
| 27,29 | 24,27,29 |
| 31,34 | 31,32,34 |
| 10,25 | 7,8,10,25,28 |

The sets are pairwise disjoint, giving at least nine selected vertices. An ordinary X-pre-dominated isolating set of size exactly nine is
  D_L={2,6,7,12,18,19,24,26,32}.
Its undominated vertices after treating X as dominated are {1,5,13,25,31,33}, an independent set in S_H² by direct check using (2). Thus its cardinality is valid without any extra column freedom, and the robust lower bound is exact.

Next prove the robust lower bound 10 for ordinary isolation even if the entire Z is freely dominated (no free X except Z intersection). Use the following nine mandatory sets from ordinary edges, now avoiding Z only:
| edge | C(edge) |
|---|---|
| 1,4 | 1,2,4 |
| 3,5 | 0,3,5,18,30 |
| 7,10 | 7,8,10,25 |
| 9,11 | 6,9,11 |
| 13,16 | 13,14,16,26 |
| 15,17 | 12,15,17 |
| 19,22 | 19,20,22 |
| 27,29 | 24,27,29 |
| 31,34 | 31,32,34 |

Again all sets are disjoint. If exactly nine vertices are selected, one lies in each of these nine sets and no other vertex is selected. Let U be their union. Two further ordinary edges avoiding Z are {21,23} and {33,35}. Their mandatory sets are respectively {18,21,23,33}, {23,30,33,35}; their intersections with U are {18} and {30}. Both 18 and 30 would then be selected, but they belong to the same mandatory set C({3,5}), which may contain only one selected vertex. Contradiction. This argument lower bounds ordinary isolation itself, without invoking the artificial extreme-edge constraints.

For the matching upper bound, the set
  D_R={2,6,8,12,18,19,24,26,30,31}
leaves exactly {1,7,13,25} undominated in ordinary S_H². It is an independent set, and among those vertices only 7 is an extreme. Hence D_R is feasible for R(H) and has cardinality 10. The witnesses and two lower certificates prove exactly L(H)=9 and R(H)=10, indeed ι(S_H²)=10, with the stated robustness when column 0 is freely dominated. Every table entry can be checked solely from the six edges (2) and the row/cross definition; no solver or exhaustive computation is required. We provide an optional exact checker below.

Finally for H itself, even if local vertex 0 is freely dominated, isolation needs at least two selected vertices. Edges 14 and 35 avoid 0, and their ordinary H closed-neighborhood unions {1,2,4} and {0,3,5} are disjoint. The pair {0,4} dominates all of H, as N_H[0]={0,2,3,5}, N_H[4]={1,2,4}. This supplies exact two-vertex robust lower and upper bounds in each row-only block.

## Connected construction: lower bounds

Partition S_{G_m}² into diagonal blocks H_j×H_j, row-only blocks {a}×H_j for every a not in H_j, and remaining vertices (a,h) for all base labels a. Each diagonal block is an induced copy S_H². Each row-only block is an induced copy H. There are m diagonal blocks and (6m+1-6)m=(6m-5)m row-only blocks.

We verify their interface precisely. If (a,b) belongs to a diagonal block, an outside ordinary neighbor in its row can occur only when b=0_j (the only local label adjacent to h). A cross neighbor (b,a) remains inside the block. Hence a selected vertex outside the block may dominate local vertices only in its column 0. Artificial constraints never affect ordinary neighborhoods. For a row-only block {a}×H_j, outside neighbors within row again only arise for b=0_j. If a belongs to another H_i there is no cross neighbor at all because there are no edges between different copies. If a=h the only cross possibility is b=0_j, whose cross neighbor is (0_j,h). Thus each row-only block receives outside domination only at its vertex of local column 0.

An L-feasible set must inside each diagonal block hit all ordinary edges not incident to its local extremes or column 0. The local robust certificate gives at least nine selected vertices from that block. In an R-feasible set ordinary isolation suffices to require at least ten there, even if its entire column 0 is pre-dominated. For every row-only block neither endpoint is an extreme, because a is not in H_j. The two robust H clauses therefore force at least two selected vertices inside that block for either type of feasible set. All selected-vertex counts are over disjoint blocks, and the remaining hub column can only add nonnegative count. Consequently
  L(G_m) >= 9m + 2(6m-5)m = 12m²-m;
  R(G_m) >=10m + 2(6m-5)m = 12m².
This lower bound does not assume any equality concerning the external domination effect; it gives it maximum possible freedom independently in every block.

## Connected construction: matching upper bounds and hub-column coverage

For L use a copy of D_L in each diagonal block; for R use D_R. In each row-only block {a}×H_j select exactly (a,0_j),(a,4_j), which dominate its whole induced H. Select no vertex from the hub column {(a,h):a in V}.

Every edge internal to a diagonal block is hit under the intended extreme convention, and every vertex of each row-only block is dominated. Crucially the entire remaining hub column is dominated: for any a belonging to H_i, since m>=2 choose j not equal to i and the row-only selection includes (a,0_j), adjacent to (a,h); when a=h any j works. Thus all ordinary edges crossing blocks are hit. To see there are no other cross-block edges: row edges either stay within the same local copy H_j, or connect a local attachment label to h, hence meet the dominated hub column. Cross edges either stay in a diagonal block (within H_j) or have endpoints (0_j,h) and (h,0_j), again hit. This exhausts S² edges.

For the R-set, the artificial extreme constraint for each base edge within a copy H_j is already hit by D_R inside its diagonal block. For each hub-to-copy edge h0_j, the extreme (h,h) is dominated, so its artificial constraint also is hit. Hence the R-condition holds. The selected counts are exactly the lower bounds, and the size restriction in ξ causes no problem by the unrestricted-equivalence argument preceding (1): the global feasible minimum is bounded by the domination number, and we have proved a feasible set achieves that minimum. This proves (3).

## Disjoint amplification and order for all n

For a disjoint union of base components G_i, the graph S_G² separates into diagonal components S_{G_i}² and row-only copies G_j, one per first label in each G_i, i!=j. There are no cross edges between them, and none of their row-only vertices are extremes. Artificial constraints also occur only inside diagonal components. Therefore
  L(G)=sum_i L(G_i)+sum_{i!=j} n(G_i)ι(G_j);
  R(G)=sum_i R(G_i)+sum_{i!=j} n(G_i)ι(G_j).
The difference is additive. All isolated base vertices (K1 components) have difference zero; every H has difference one. Thus for m disjoint copies of H the gap is m and the order 6m, and adjoining r in {0,...,5} isolated vertices keeps gap m. This proves floor(n/6)<=maximum_n gap<=n for every n>=6, independent of connected construction. The connected family is stronger than merely using disconnected component additivity and has maximum degree m at the hub; bounded-degree connected amplification is not asserted.

## Exact finite certificate replay

The following dependency-free JavaScript checks the hand certificates, both witnesses and their connected extensions for m=2,...,12. It does not claim a numerical exhaustive proof beyond the analytic packing and interface arguments. Its actual local and connected witness checks returned PASS.

```javascript
const assert = (x,m="failed")=>{if(!x)throw Error(m)};
const E=[[0,2],[0,3],[0,5],[1,4],[2,4],[3,5]];
function S2(n,E){
 const adj=Array.from({length:n*n},(_,i)=>new Set([i])), es=[];
 function add(i,j){es.push([i,j]);adj[i].add(j);adj[j].add(i)}
 for(let a=0;a<n;a++)for(let [b,c] of E)add(a*n+b,a*n+c);
 for(let [a,b] of E)add(a*n+b,b*n+a);
 return {adj,es};
}
function cover(D,adj){let T=new Set();for(let i of D)for(let j of adj[i])T.add(j);return T}
function union(A,B){return new Set([...A,...B])}
function hit(es,T){return es.every(([a,b])=>T.has(a)||T.has(b))}
function packing(P,adj,edges,free){
 let U=new Set(), Cs=[];
 for(let [a,b] of P){
   assert(edges.some(([i,j])=>(a===i&&b===j)||(a===j&&b===i)));
   assert(!free.has(a)&&!free.has(b));
   let C=union(adj[a],adj[b]); assert([...C].every(i=>!U.has(i)));
   U=union(U,C);Cs.push(C);
 }
 return {U,Cs};
}
const L=[2,18,6,26,12,19,24,32,7], R=[2,18,8,6,26,12,19,24,30,31];
const PL=[[1,4],[3,5],[9,11],[13,16],[15,17],[19,22],[27,29],[31,34],[10,25]];
const PR=[[1,4],[3,5],[7,10],[9,11],[13,16],[15,17],[19,22],[27,29],[31,34]];
const {adj,es}=S2(6,E), ex=new Set(Array.from({length:6},(_,i)=>7*i));
const col=new Set(Array.from({length:6},(_,i)=>6*i));
assert(hit(es,union(cover(L,adj),ex)));
assert(hit(es,cover(R,adj)));
assert(hit(E.map(([a,b])=>[7*a,7*b]),cover(R,adj)));
packing(PL,adj,es,union(ex,col));
const {U,Cs}=packing(PR,adj,es,col);
let x=[21,23], y=[33,35];
for(let z of [x,y]){
 assert(es.some(([a,b])=>a===z[0]&&b===z[1]));
 assert(z.every(i=>!col.has(i)));
}
let A=[...union(adj[x[0]],adj[x[1]])].filter(i=>U.has(i));
let B=[...union(adj[y[0]],adj[y[1]])].filter(i=>U.has(i));
assert(A.length===1&&A[0]===18&&B.length===1&&B[0]===30);
assert(Cs.some(C=>C.has(18)&&C.has(30)));
for(let m=2;m<=12;m++){
 const n=6*m+1,h=n-1, G=[];
 for(let j=0;j<m;j++){
  for(let [a,b] of E)G.push([6*j+a,6*j+b]);
  G.push([6*j,h]);
 }
 const {adj,es}=S2(n,G);
 for(let [T,ext,upper] of [[L,true,false],[R,false,true]]){
  let D=new Set();
  for(let j=0;j<m;j++)for(let i of T)D.add((6*j+Math.floor(i/6))*n+6*j+i%6);
  for(let a=0;a<n;a++)for(let j=0;j<m;j++){
   if(a<h&&Math.floor(a/6)===j)continue;
   D.add(a*n+6*j);D.add(a*n+6*j+4);
  }
  assert(D.size===12*m*m-(ext?m:0));
  let C=cover(D,adj);
  if(ext)C=union(C,new Set(Array.from({length:n},(_,i)=>i*(n+1))));
  assert(hit(es,C));
  if(upper)assert(hit(G.map(([a,b])=>[a*(n+1),b*(n+1)]),C));
 }
}
console.log("PASS local robust packings and exact upper witnesses, connected m=2..12");
```

Source scope: negative answer to Problem 6.4 as printed both preprint and journal, with connected examples and optimal order. No claims for Cartesian product Problems 6.1–6.3, higher recursion exact isolation, best linear constant, all-order connected classification, or first priority before independent search. The certificate consists of ordinary edge-neighborhood packings, a two-clause obstruction and an exact connected amplification. Independent audit should verify source's "already dominated" convention, exact two-vertex mandatory set calculations, no external diagonal domination beyond column 0, and hub coverage for m>=2.
