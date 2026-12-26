# Hexagonal grid cut complex: negative answer to Question 5.1 by an isolated-edge link

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical/source checks, [formal-audit.md](formal-audit.md) and [energy-audit.md](energy-audit.md). Frozen pre-status proof SHA-256 9dff822b80ae9d8ca807428b890888dafe056377d96dee4a340863eb7a9b4dba. Historical candidate wording is pre-audit; internal mathematical audit now complete. No external peer review or first-priority claim. See [priority review](priority-screen.md) for explicit prior theorem credits.

Candidate, Dec 26 2026. Chandrakar, *On Shellability of 3-Cut Complexes of Hexagonal Grid Graphs*, arXiv:2512.21755v3 (Dec 9 2026), https://arxiv.org/pdf/2512.21755 Definition 2.1, Definition 2.5, Question 5.1 (physical p16, printed p17). The latter asks whether ordinary k-cut complexes of H_{1×m×n} are shellable for all m,n≥1 and k≥4. We give a finite explicit counterexample m=n=3,k=27, with stronger non-Cohen–Macaulayness over every field. This also gives a negative answer to the adjacent broad hexagonal-grid family question. No claim about k=4 or total cut complexes. The known positive 3-cut result in this source and recent TrueTuring k=4 work are not affected. This is the same hereditary induced-link mechanism as our rectangular-grid candidate and expressly credits Bayer et al., *Topology of cut complexes of graphs*, arXiv:2304.13675v2 Lemma4.5/Proposition4.6, which already prove induced link and hereditary shellability. No new general hereditary theorem. Author/title/ID internal live repository search and conventional indexed prior search found no exact counterexample; specialist prior coverage remains incomplete. No first-priority or external acceptance claim.

## 1. Exact source graph

Write G=H_{1×3×3}. Its 30 vertices are 1,...,30. Substitution of m=n=3 into Definition2.1 gives four edge sets:
E1={(i,i+15):i=1,2,3,13,14,15};
E2={(i,i+12):4≤i≤15};
E3={(i,i+16):1≤i≤14};
E4={(i,i+17):i=4,5,6,8,9,10}.
Each is undirected and all are distinct; total 38 edges. Let H=G−{5}. In particular vertex22 has only neighbors6,10 in H, while 17 has only neighbors1,2.

For any graph J on h vertices the facets of Δ_{h−2}(J) are exactly unordered pairs whose deletion disconnects J. It is a pure graph complex whenever it has any facets. We show Δ_{27}(H) has isolated edge {6,10} and another edge {1,2}, and hence is disconnected.

## 2. Certificate by cycles, no computer needed

The crucial fact is that H−6 has 10 as its only cut vertex, and H−10 has 6 as its only cut vertex. To verify the first assertion, remove the leaf22 from H−6. What remains is G−{5,6,22}. It is 2-vertex-connected by the following cycles:
C1=(4,20,8,25,9,21);
C2=(1,16,4,20,8,24,12,28,13,29,14,26,10,27,11,23,7,19,3,18,2,17);
C3=(10,26,14,30,15,27).
All cycles are closed by the final-to-first edge. Every successive pair, including closing pair, lies in the four edge sets of §1. Their union covers exactly the 27 vertices remaining after deletion of {5,6,22}. C1 and C2 have at least two common vertices; their union and C3 have at least two common vertices. A cycle stays connected after deletion of any one vertex, and the union of two such graphs with at least two common vertices also stays connected after deletion of any one vertex, since at least one common vertex survives. Induction proves 2-connectivity of the union, hence of the graph containing it. Adding leaf22 joined only to10 gives H−6, whose only cut vertex is therefore10 (deleting the leaf itself leaves connected core; deleting any core vertex other than10 preserves connected core and leaf attachment).

For the second assertion, remove leaf22 from H−10. The 27 remaining vertices of G−{5,10,22} are covered by cycles
D1=(3,18,6,23,7,19);
D2=(1,16,4,20,8,24,12,28,13,25,9,26,14,30,15,27,11,23,6,18,2,17);
D3=(4,20,8,25,13,29,14,26,9,21).
Again every edge is prescribed by §1; D1 and D2 share at least two vertices and D3 shares at least two with their union. The identical connected-after-one-deletion argument applies. Adding leaf22 now attached only to6 makes 6 the sole cut vertex of H−10.

Deleting {6,10} from H isolates22 while other vertices remain, so {6,10} is a facet of Δ27(H). For every v≠6,10, the graph H−{6,v} is connected by the first assertion and H−{10,v} is connected by the second. Thus {6,10} is an isolated edge of Δ27(H). Deleting {1,2} isolates17, so {1,2} is another facet. Hence Δ27(H) is disconnected.

## 3. Link obstruction

The face {5} belongs to Δ27(G) because {5,6,10} is a facet (G−{5,6,10}=H−{6,10} is disconnected). Its link is exactly Δ27(G−5)=Δ27(H), directly by complements, or by the credited Bayer et al. link formula. That link is pure 1-dimensional and disconnected by §2. A pure shellable graph complex is connected (each edge added after the first must meet the preceding complex in vertices), and links in pure shellable complexes are shellable. Therefore Δ27(G) cannot be shellable. Equivalently, its vertex link has nonzero reduced H_0 over every field and dimension1, violating the link condition in Reisner's criterion for Cohen–Macaulayness. This yields the claimed stronger counterexample. No assertion of minimality of k,m,n.

The proof consists solely of the two explicit cycle covers and previously known link identity, not a numerical shellability search. A short exact finite replay is optional:
```js
const sets = [
  [1,2,3,13,14,15].map(i=>[i,i+15]),
  Array.from({length:12},(_,i)=>[i+4,i+16]),
  Array.from({length:14},(_,i)=>[i+1,i+17]),
  [4,5,6,8,9,10].map(i=>[i,i+17])
];
const A=Array.from({length:31},()=>[]);
for(const [a,b] of sets.flat()){A[a].push(b); A[b].push(a)}
function disconnected(a,b){
 const ban=new Set([5,a,b]), q=[Array.from({length:30},(_,i)=>i+1).find(i=>!ban.has(i))], seen=new Set(q);
 for(let i=0;i<q.length;i++)for(const v of A[q[i]])if(!ban.has(v)&&!seen.has(v)){seen.add(v);q.push(v)}
 return seen.size!==27;
}
const edges=[];
for(let a=1;a<=30;a++)for(let b=a+1;b<=30;b++)if(a!==5&&b!==5&&disconnected(a,b))edges.push([a,b]);
if(edges.length!==30 || JSON.stringify(edges.filter(e=>e.includes(6)||e.includes(10)))!=="[[6,10]]" || !edges.some(([a,b])=>a===1&&b===2))throw Error("certificate");
console.log("PASS",edges.length);
```
The exact graph has 38 edges, and the pair replay checks all 406 unordered pairs of H's vertices. The proof does not need the numerical count 30.