# Bounded-degree connected exact linear gap, same Problem 6.4

Candidate companion, 27 December 2026. Depends on exact frozen 15,444-byte SHA ac738d8a9eb7fec30e0045c1b575fd01d5ea545c37f9676620d95f51f8f90a85
`paper.md`.
Same source Problem 6.4, arXiv:2508.16338v1 §6 and published Discrete Mathematics article. This is a same-program strengthening, not separately counted. No claim for subcubic or higher recursion. 

Use the parent notation: base H has vertices 0,...,5 and edges 02,03,05,14,24,35. L(G)=iota(S_G²|Ex), R(G)=xi(S_G²). The parent hand packing proves robust diagonal-block lower 9 (even when the entire column0 and all extreme vertices are treated as dominated) for L, robust ordinary-isolation lower 10 (even when column0 treated as dominated) for R, and witnesses D_L and D_R achieving 9,10 without free column0. In a row-only H block, robust lower 2 even when root 0 is already dominated, via edges 14 and 35 with disjoint expanded neighborhoods. The pair {0,4} dominates H. We do not repeat these exact local certificates.

Let J be ANY nonempty connected finite simple graph on r vertices. At each vertex z of J attach m_z>=2 distinct copies of H by a single edge from z to local root 0 in each copy. Each copy has no other connection to outside. Let m=sum_z m_z and n=6m+r. Call the resulting connected base graph G. Then exactly
  L(G) = 9m + 2(n-6)m = (2n-3)m,
  R(G) =10m + 2(n-6)m = (2n-2)m,
  R(G)-L(G)=m.                                                     (1)

**Lower.** Partition S_G² into m diagonal blocks H_i×H_i, the (n-6)m row-only blocks {a}×H_i with first label a not in H_i, and the remaining columns { (a,z): a in V(G), z in V(J)}. The first blocks induce S_H², the second H. External selected neighbors of a diagonal block can dominate only its column 0 because the only edge of base G leaving H_i is its root-to-host edge, while cross edges between two labels of H_i stay inside. In a row-only block external domination again enters only at local 0: row neighbor external only at root, and cross neighbor external only when a is its host z, in which case the cross endpoint (0_i,z) is a host-column vertex touching (z,0_i). No other cross edge possible. A row-only block has no extreme vertices. Thus independent block lower bounds 9,10 and 2 yield (1), disregarding nonnegative contribution of all host-column selections.

**Upper.** In every diagonal block choose copy D_L or D_R respectively. In every row-only block choose local pair {0,4}. Choose no vertices in host columns. For every row a and every host label z, at least one of the >=2 copies attached to z does not contain a. Its row-only selection includes (a,0_i), which dominates (a,z). Hence every host column is fully dominated, without any selected host-column vertex. All remaining row-only block vertices dominated; ordinary internal diagonal edges hit by the local witnesses under appropriate extreme convention. Ordinary edges crossing blocks involve a host-column endpoint (row root-to-host edges, row J-edges, and cross edges involving a host label); consequently all hit. For R artificial extreme constraints within H_i are handled by D_R; every other base edge has a host label so its artificial constraint involves dominated extreme (z,z). This proves matching upper. The source restriction to isolating sets of size at most domination number does not affect the unrestricted feasible minimum, as already proved in parent.

Take J=P_r, path on r>=1 vertices, with exactly two copies attached to every host. Then n=13r, m=2r. Path internal hosts have degree at most 4, endpoints degree at most 3 (singleton host degree2), H_i root has degree 4 after attachment, all other copy vertices degree at most 2. Thus G is connected of maximum degree 4 for every r, and
  L(G)=52r²-6r,
  R(G)=52r²-4r,
  difference=2r=2n/13.
This is a sharp-order linear gap even among bounded-degree connected base graphs. Both J=P_r and the original common-hub singleton J with m attachments are cases of the same proof. If desired J can also be any connected family of bounded degree with bounded m_z, and no further structural hypothesis is needed.

The exact parent JavaScript checker can be extended by the following loop, reusing its S2, E, L, R, cover, union, hit, assert definitions. Actual execution returned PASS for r=1,...,12. This checks explicit finite witness sizes and ordinary/artificial coverage; lower bounds remain the analytic robust packing.

```javascript
for(let r=1;r<=12;r++){
 const m=2*r,n=13*r,G=[];
 for(let j=0;j<m;j++){
  for(let [a,b] of E)G.push([6*j+a,6*j+b]);
  G.push([6*j,6*m+Math.floor(j/2)]);
 }
 for(let k=1;k<r;k++)G.push([6*m+k-1,6*m+k]);
 const {adj,es}=S2(n,G);
 for(let [T,ext,upper] of [[L,true,false],[R,false,true]]){
  let D=new Set();
  for(let j=0;j<m;j++)for(let i of T)
   D.add((6*j+Math.floor(i/6))*n+6*j+i%6);
  for(let a=0;a<n;a++)for(let j=0;j<m;j++){
   if(a<6*m&&Math.floor(a/6)===j)continue;
   D.add(a*n+6*j);D.add(a*n+6*j+4);
  }
  assert(D.size===52*r*r-(ext?6*r:4*r));
  let C=cover(D,adj);
  if(ext)C=union(C,new Set(Array.from({length:n},(_,i)=>i*(n+1))));
  assert(hit(es,C));
  if(upper)assert(hit(G.map(([a,b])=>[a*(n+1),b*(n+1)]),C));
 }
}
console.log("PASS bounded-degree path-hub family r=1..12");
```

No extra source solve count, no priority claim beyond parent provisional source gate. Independent proof audit required.