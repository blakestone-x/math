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
