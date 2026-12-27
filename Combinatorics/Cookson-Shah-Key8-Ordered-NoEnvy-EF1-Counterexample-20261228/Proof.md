# Ordered no-envy plus EF1 fails for the four-agent size-8 laminar key matroid

Independently internally audited exact finite counterexample and reproducible verification. This answers the open stronger condition in Cookson–Shah Appendix B negatively, not their general ordinary EF1 conjecture.

## Source and priority

Benjamin Cookson and Nisarg Shah, *Constrained Fair Allocations via Partition Matroid Reductions*, ACM EAAMO 2026, arXiv:2608.31121v1 dated August 31, 2026. Current direct https://arxiv.org/abs/2608.31121 and https://arxiv.org/html/2608.31121v1. The abstract leaves four agents unresolved. Section 3.4, Lemma 8 (lines 416–438), defines the ordered no-envy property as no agent i envying any agent j appearing later in a prescribed order. Section 5 (lines 572–577) explicitly asks whether this condition and EF1 can simultaneously be met in the two small key matroids; the authors' computational search did not resolve the question. Appendix B Definition 13 (lines 622–640) gives the size-8 key matroid: eight goods split into classes of sizes 3,3,2, each bundle may use at most one good from each class and at most two in total. Definition 14 gives a different size-12 key of rank3. Lemma11 reduces all four-agent laminar matroid instances to uniform components and those two keys; text after Lemma11 explains why proving the stronger ordered property in each key would complete their algorithmic existence proof. Lemma12 demonstrates their specific sufficient ordinal separation criterion fails for size8, but final line708 explicitly leaves open whether the desired allocation itself always exists. This note disproves that latter larger property for size8.

Current direct author publication list https://bcookson.github.io/publications/ lists EAAMO-26 and repeats the unresolved four-agent/two-key question. Current live repo searches for exact ID 2608.31121, Cookson Shah, laminar EF1 four returned zero. Indexed exact-title/ID, recent arXiv, certXiv, AIProofWatch, LeftToSolve, trureturing/WRS searches did not reveal a matching answer. This is not exhaustive novelty certification. Source's earlier three-agent result and Lemma12 are credited, not claimed as new. No external action or public edit.

## 1. Counterexample

Take agents 1,2,3,4 in the prescribed order 1<2<3<4. Identify eight goods with integers 0,...,7 and partition classes
$$C_0=\{0,1,2\},\qquad C_1=\{3,4,5\},\qquad C_2=\{6,7\}.$$
Each agent may receive at most two goods total and at most one good per class. Since complete allocation of eight goods to four agents is required, every agent receives exactly two, from distinct classes. Thus feasible allocations are the labeled perfect matchings of the corresponding complete tripartite graph.

Use the following nonnegative additive valuations (rows agents, columns goods 0,...,7):

|agent|0|1|2|3|4|5|6|7|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|4|4|0|0|0|0|5|2|
|2|4|4|5|0|2|0|0|2|
|3|2|2|0|0|2|0|1|1|
|4|0|0|3|0|3|0|2|1|

We show no complete feasible allocation is simultaneously EF1 and ordered no-envy. Write p_i for agent i's two-good bundle and w_i(g) for its row values. Set $s_i(p)=\sum_{g\in p}w_i(g)$, $b_i(p)=\min_{g\in p}w_i(g)$. Because valuations are additive nonnegative and every bundle has two goods, EF1 is equivalent to
$$s_i(p_i)\ge b_i(p_j)\quad\text{for all }j\ne i.$$
Ordered no-envy is
$$s_i(p_i)\ge s_i(p_j)\quad\text{for all }j>i.$$
Since pair sum≥pair minimum, the combined conditions for row i are exactly the first inequality for j<i and the second for j>i.

All witnesses use integer arithmetic only; in particular no epsilon tolerance or numerical optimization is involved in verification.

## 2. Compact complete certificate

Every unlabeled feasible perfect matching has precisely two edges between classes C0,C1, one between C0,C2 and one between C1,C2 (solve the three degree-count equations). To count them, choose which C0 and C1 items are paired to C2 (3×3), assign the two C2 goods to them (2), then biject the remaining two C0 goods to the remaining two C1 goods (2). Total 36 unlabeled matchings, each yielding 4!=24 labeled allocations, total 864.

There are two independent global symmetries of the valuations and matroid: swap goods 0 and1, and swap goods 3 and5. They preserve every row exactly, hence preserve every comparison above. Canonicalize each matching by sorting digits in each two-good pair, sorting the resulting four pair strings, and choosing lexicographically least representation among the four symmetry maps. This yields exactly the following 10 representatives. For each representative, start with all 24 assignments of its distinct bundles to agents, retain precisely those satisfying all comparisons for row1, then row2, then row3, then row4. The exact counts are:

|canonical matching|after row 1|after row 2|after row 3|after row 4|
|---|---:|---:|---:|---:|
|03,14,26,57|6|2|1|0|
|03,14,27,56|6|2|1|0|
|03,15,26,47|6|6|4|0|
|03,15,27,46|6|2|2|0|
|03,16,24,57|6|2|1|0|
|03,16,25,47|6|2|1|0|
|03,17,24,56|6|2|1|0|
|03,17,25,46|6|2|1|0|
|04,16,23,57|6|2|0|0|
|04,17,23,56|6|2|0|0|

This finite table is a self-contained certificate: each row is just 24 explicit owner permutations and four integer comparison filters. To facilitate independent replay, a small JS checker follows, with no dependencies. It first independently enumerates all 864 ordered feasible allocations directly (not relying on the orbit table), verifies the impossibility and counts ordinary EF1 vs ordered no-envy separately, then verifies the exact ten representatives and filters.

~~~javascript
const V=[
  [4,4,0,0,0,0,5,2],
  [4,4,5,0,2,0,0,2],
  [2,2,0,0,2,0,1,1],
  [0,0,3,0,3,0,2,1]
];
const group=[0,0,0,1,1,1,2,2];
const A=[];
function go(left,bundles){
  if(left.length===0){A.push(bundles);return;}
  for(let i=0;i<left.length;i++)for(let j=i+1;j<left.length;j++){
    const a=left[i],b=left[j];
    if(group[a]===group[b])continue;
    go(left.filter(k=>k!==a&&k!==b),[...bundles,[a,b]]);
  }
}
go([0,1,2,3,4,5,6,7],[]);
function sum(i,P){return V[i][P[0]]+V[i][P[1]];}
function min(i,P){return Math.min(V[i][P[0]],V[i][P[1]]);}
function row(B,i){return B.every((P,j)=>i===j||
  sum(i,B[i])>=(i<j?sum(i,P):min(i,P)));}
function ef(B){return B.every((P,i)=>B.every((Q,j)=>
  i===j||sum(i,P)>=min(i,Q)));}
function ordered(B){return B.every((P,i)=>B.every((Q,j)=>
  i>=j||sum(i,P)>=sum(i,Q)));}
function assert(ok,msg){if(!ok)throw Error(msg);}
assert(A.length===864,"allocation count");
assert(A.filter(ef).length===232,"ordinary EF1 count");
assert(A.filter(ordered).length===44,"ordered no-envy count");
assert(A.filter(B=>V.every((_,i)=>row(B,i))).length===0,"counterexample");
const maps=[
  [0,1,2,3,4,5,6,7],[1,0,2,3,4,5,6,7],
  [0,1,2,5,4,3,6,7],[1,0,2,5,4,3,6,7]
];
const repr=B=>B.map(P=>[...P].sort((x,y)=>x-y).join(""))
  .sort().join(",");
const canonical=B=>maps.map(m=>repr(B.map(P=>P.map(g=>m[g]))))
  .sort()[0];
const classes=[...new Set(A.map(canonical))].sort();
const expected=[
["03,14,26,57",6,2,1,0],["03,14,27,56",6,2,1,0],
["03,15,26,47",6,6,4,0],["03,15,27,46",6,2,2,0],
["03,16,24,57",6,2,1,0],["03,16,25,47",6,2,1,0],
["03,17,24,56",6,2,1,0],["03,17,25,46",6,2,1,0],
["04,16,23,57",6,2,0,0],["04,17,23,56",6,2,0,0]
];
const table=classes.map(key=>{
  let R=A.filter(B=>repr(B)===key),counts=[];
  assert(R.length===24,"owner permutations");
  for(let i=0;i<4;i++){R=R.filter(B=>row(B,i));counts.push(R.length);}
  return [key,...counts];
});
assert(JSON.stringify(table)===JSON.stringify(expected),"orbit table");
console.log({allocations:A.length,ordinaryEF1:232,orderedNoEnvy:44,both:0,
             orbitClasses:classes.length,table});
~~~

Independent discovery/validation history: a QF_LRA instance using exact rational arithmetic via system libZ3 first found another strict witness; integer scaling, coordinate minimization, and a small integer pattern search led to the displayed simpler witness. The final certificate does not depend on trusting Z3 or those discovery steps. Direct exhaustive JS verified the 864 allocations, 232 ordinary EF1, 44 ordered no-envy, 0 both, and every orbit table number. Exact source condition and direction independently read.

## 3. Robustness, and what remains open

The example can have **strictly positive integer** valuations: replace each entry x by 2x+1. An original failed ordered inequality has integer margin at least 1 and equal bundle sizes; it remains a strict failure after transformation (difference doubles). An original failed EF1 inequality is a pair sum less than a single value with integer margin at least1; transformed difference (single−pair) becomes 2(old margin)−1≥1. Hence every allocation still violates at least one condition. Thus positivity or small perturbations do not repair the obstruction. One may also scale each valuation row by a positive factor to normalize total value (all row totals positive) without changing comparisons.

This result does not refute ordinary complete feasible EF1 for four agents under laminar matroids. Indeed this very instance admits 232 ordinary EF1 allocations, e.g. bundles (03),(15),(26),(47) for agents 1,2,3,4 respectively. The failure specifically rules out the prescribed-order component subroutine demanded by their Appendix B extension of the three-agent algorithm. It also improves their Lemma12 obstruction, since the actual additive property fails, not just their sufficient ordinal construction. The size-12 key and the unrestricted ordinary EF1 question are not resolved here. No claim of a general impossibility of four-agent algorithms using other component-combination mechanisms.