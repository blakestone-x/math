# Chan–Pak Conjecture 6.1: bicircular basis counts are concise, already for forests of looped paths
AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional; no external acceptance claim.

## Exact source and prior
Swee Hong Chan and Igor Pak, Computational complexity of counting coincidences, arXiv:2308.10214v2, https://arxiv.org/pdf/2308.10214, published Theor. Comput. Sci. 1015 (2024), direct §6.3 printed p16, Conjecture 6.1 asserts that the basis-count function restricted to bicircular matroids is concise. Definition 5.7 printed p10 requires a polynomial in log k bound on the size of an input with value k, for each k in its range. We prove every positive integer occurs, with an O(log k (1+log log k)) bound on graph vertices plus edges, even on highly restricted graphs whose underlying nonloop graph is a disjoint union of paths. The precise class is bicircular matroids represented by finite multigraphs with loops (the standard convention), not simple-graph-only bicircular presentations. The source does not impose simplicity or connectedness on bicircular representations. Small k can be covered by using 1+log k and log(2+log k).

Direct primary convention: J. Matthews characterization as cited in Bicircular signed-graphic matroids, https://arxiv.org/pdf/1306.6409, p1: a bicircular independent set is an edge subset whose connected components each contain at most one cycle, with loops admissible. The source credits Giménez–Noy [GN06] #P-completeness of counting bases. Counting bicircular bases in looped trees is adjacent prior, e.g. *On the number of bases of bicircular matroids*, https://web.mat.upc.edu/anna.de.mier/paperots/bases-bicircular.pdf. No novelty is claimed for the bicircular definition or the obvious dynamic programming for bases on a fixed tree.

Main arithmetic input is **prior** Kravitz–Sah, *Linear extension numbers of n-element posets*, Order 38 (2021)49–66, https://arxiv.org/pdf/1906.06036, Theorem1.2 printed p2, which bounds the sum of Euclidean quotients of a coprime pair with first coordinate n by C(n/φ(n))log n log log n; printed p9 explicitly applies it to prime n. Chan–Pak itself uses this in Prop5.20 printed p12 to prove matching counts concise even on forests; this proof is by analogous two-state recurrence, but for a different counting function. Neither this Stern–Brocot method nor its number-theoretic ingredients are new. The contribution is an exact realization of the needed pair recurrence by bicircular bases on looped paths, hence a proof of the source's named Conjecture6.1 and recognizability consequence. 
Priority screen: direct source exact Conj6.1, same-author 2024 related counting/continued fraction papers, standard bicircular graph counting references and searches for bicircular bases concise/coprime pair/Stern–Brocot did not locate an exact proof. MathDB direct current listing https://mathdb.com/p/359585/the-bicircular-matroid-basis-conciseness-conjecture marks open (not independently refreshed). Indexed WRS/AIProofWatch/Hexagon/LeftToSolve/itsdavis queries yielded no matching record. Live GitHub main c43ccdf026e6f176929c63175dd9bdb894883487, broad repository code search "bicircular" zero. These are provisional negative searches, not a guarantee of novelty.

## 1. Two rooted counts
Take a finite connected graph G whose ordinary nonloop edges form a path and mark an end vertex r (single-vertex path allowed). Multiple graph loops at each vertex are allowed and are distinguishable edges of the matroid ground set. Throughout, edge subsets are viewed as spanning subgraphs on all vertices, including isolated vertices. Let
- R(G,r) count subsets whose root component is a tree (acyclic, includes isolated root), and every other component contains exactly one cycle;
- B(G,r) count subsets whose every component contains exactly one cycle (thus independent of marking).
Every component here is connected by definition; exactly one cycle means its edge count equals vertex count, loops count one cycle, and tree means edge count one less than vertex count.

For a connected G with at least one graph cycle, the bicircular matroid rank is |V(G)|: upper bound from componentwise edges≤vertices; lower by taking a spanning tree plus an additional edge, a spanning unicycle. Hence every basis is an independent edge subset of size |V(G)| and exactly meets every component's edges≤vertices inequality, i.e. its spanning subgraph has all components unicyclic. Conversely any such subset is an independent subset of full rank and therefore a basis. Thus B is the bicircular basis count for each constructed graph after the first loop is present. The initial one-vertex graph without loop is used only to initialize the auxiliary state R=1,B=0 (its actual rank-zero basis count is 1; no assertion B equals it).

For full path graph with exactly one initial loop, R=B=1: either exclude loop giving singleton root tree, or include it giving root unicycle.

## 2. Elementary exact transitions
There are two operations, each adds exactly one edge, preserves the looped-path class, and leaves an end marked.
(A) Add a new vertex s by a bridge rs and mark s instead of r. New root-tree subsets either omit the bridge, so the old graph must have every component unicyclic and new root is isolated (B options), or include bridge, so the old root component must be a tree and all others unicyclic (R options). New all-unicycle subsets must include the bridge (otherwise new root singleton tree), and the old graph must have every component unicyclic (B options). Therefore (R,B)→(R+B,B).
(B) Add one graph loop at the existing marked root. A root-tree subset must omit it, giving R old options. An all-unicycle subset either omits it giving B old options or includes it, in which case old root component was a tree giving R options. Thus (R,B)→(R,R+B).
These equalities remain valid for arbitrary repeated loops and isolated root; graph loops are actual edges, not necessarily loops in the matroid sense. We use labeled edges and count subsets, not isomorphism types or oriented pseudoforests. No multiplicity factor for cycle orientation appears.

## 3. Every positive coprime pair
For any coprime positive (R*,B*) reverse-subtract the smaller from larger at every stage. Both coordinates positive until equality, gcd invariant, sum strictly decreasing, so final equal pair (1,1); reverse the recorded steps and use operation A to grow R, B to grow B. The number of operations required is the sum of ordinary Euclidean quotients for (max,min) minus one. Indeed each quotient counts repeated subtractions until remainder appears, except final quotient stops one step early at equality. For (1,1) the count zero equals quotient sum1 minus1; this is also covered by the base single loop.
Starting graph has one vertex and one loop and at most one new vertex per operation, so after Q−1 operations (Q quotient sum), at most Q vertices and exactly Q edges. In particular for p≥2 prime choose 1≤r<p by KS Theorem1.2, so quotient sum of (p,r) ≤C(p/(p−1))log p log log p =O(log p(1+log log(p+2))). Use (R*,B*)=(r,p). We obtain connected looped-path graph G_p with p bicircular bases and size O(log p log(2+log p)). Handle tiny primes by fixed constructions, thus universal constant.

For general positive integer k≥2 factor k=p_1...p_m with multiplicity (existential, not assuming polynomial-time factorization). Form disjoint union of G_{p_j}. Bicircular independent sets split across graph components, hence matroid direct sum and basis counts multiply; alternatively each component rank equals its vertices and all-unicycle subsets factor. Count exactly k. Total edges plus vertices ≤C Σ log p_j log(2+log p_j) ≤C log k log(2+log k). For k=1 a singleton graph vertex with one graph loop gives unique basis. Thus every positive integer has such a graph and basis count, fully proving source Conj6.1 in its standard input class. The size lower bound m≥log_2 k for any matroid on m elements, since at most 2^m subsets; upper is within a loglog factor. No claim to remove it. Graph explicit as list of O(log k loglog k) edge endpoints with bit length O(log k loglog k loglog k), still polynomial in log k.

Optional connected bound: apply KS Theorem1.2 to k directly, not factoring. For k≥2, if distinct prime divisors q_1<...<q_h then q_i≥i+1 and k/φ(k)=∏q_i/(q_i−1)≤∏(i+1)/i=h+1≤1+log_2 k. Thus one connected looped path already has basis count k and O((log k)^2 log(2+log k)) graph size. The sharper familiar k/φ(k)=O(loglog k) would give log k (loglog k)^2; not needed here. This is connected as a graph, no claim about connectedness of its matroid.

## 4. Recognizability consequence
Counting bases on these restricted graphs is polynomial-time given the graph, or the constructive A/B sequence: maintain (R,B), arbitrary-precision additions per edge, multiply at graph-component boundaries. The ordered path and loop counts reconstruct a sequence by traversing each path from opposite its final marked root; at each vertex add its loops then the next bridge. For components with at least one loop the initial isolated auxiliary R=1,B=0 and transitions cover even if the first vertex lacks loops. To avoid tree-only rank exception, restrict verification family to looped-path components containing ≥1 loop, exactly the constructed witnesses. Every intermediate count is ≤2^m for m processed edges (counts of edge subsets), so bit lengths O(m); arithmetic and graph structural recognition polynomial. Therefore the source's Definition5.32 recognizability holds with this polynomial-time restricted verification family. With prior #P-completeness of general bicircular basis count (the source's [GN06]), source Prop5.33 yields: if the general bicircular basis-count coincidence problem lies in PH, then PH collapses. This is a direct consequence of the source black box, not a new complexity technique or unconditional separation. The result is about succinct existence and easy checking, not deterministic polynomial time construction from integer k.

## 5. Exact finite cross-check of transition proof
Independent enumerator on every binary A/B sequence of length 0..9 from one graph loop, 1023 sequences and 699050 total edge subsets. For each subset union-find on all graph vertices, including isolated, count edge and vertex totals in every component. Root component edges=vertices−1 and all others equal gives R; all equal gives B. Parallel loops separately indexed. All comparisons with recurrences passed. Reproducible JavaScript:
```javascript
let tests=0,subsets=0;
for(let len=0;len<=9;len++)for(let mask=0;mask<(1<<len);mask++){
  let n=1,edges=[[0,0]],R=1,B=1;
  for(let j=0;j<len;j++){
    if(mask>>j&1){edges.push([n-1,n-1]); B+=R}
    else{edges.push([n-1,n]); n++; R+=B}
  }
  let br=0,bb=0;
  for(let s=0;s<(1<<edges.length);s++){
    let par=Array.from({length:n},(_,i)=>i);
    const find=x=>{while(par[x]!==x)x=par[x];return x};
    for(let k=0;k<edges.length;k++)if(s>>k&1){
      let [u,v]=edges[k];par[find(u)]=find(v)
    }
    let cs=Array(n).fill(0),es=Array(n).fill(0);
    for(let i=0;i<n;i++)cs[find(i)]++;
    for(let k=0;k<edges.length;k++)if(s>>k&1)es[find(edges[k][0])]++;
    let root=find(n-1),ok=true;
    for(let i=0;i<n;i++)if(cs[i]&&i!==root&&cs[i]!==es[i])ok=false;
    if(ok){
      if(cs[root]===es[root])bb++;
      if(cs[root]===es[root]+1)br++
    }
    subsets++;
  }
  if(br!==R||bb!==B)throw Error("transition mismatch");
  tests++;
}
console.log({tests,subsets}); // 1023, 699050
```
No finite diagnostic used in proof of all k.

## Scope
This is actual named complete proof candidate for standard bicircular presentations, with arithmetic and previous matching construction explicitly credited. Multiple graph loops are allowed by the ordinary bicircular convention. No assertion for simple graph-only representations or log-optimal connected/loopless realization. No accepted proof, Lean verification, outside contact, or publication yet. Independent review and renewed prior screen required.