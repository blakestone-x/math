"use strict";
// Exhaustive arithmetic on integer shore and feedback-block profiles only.
const assert = (p, m) => { if (!p) throw Error(m); };
const tokens = [[1,6,1],[2,6,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for (let r=7; r<=14; r++) tokens.push([r,2*r,Math.floor((2*r-2)/3)]);
const F = Array.from({length:29},()=>Array(15).fill(-Infinity));
for (let v=0; v<=28; v++) {
  F[v][0] = 0;
  for (let r=1; r<=14; r++) for (const [a,b,c] of tokens)
    if (v>=b && r>=a) F[v][r] = Math.max(F[v][r], c+F[v-b][r-a]);
}
const cases = [
  // d, t, discarded OO, ordinary cut, geometry, exact component-profile count
  [1,0,1,4,"connected",1],
  [3,0,2,8,"treefree",7], [3,0,2,6,"connected",1],
  [3,1,1,7,"treefree",6], [3,1,1,5,"connected",1],
  [3,2,0,6,"no-tiny-tree",4],
  [5,0,2,8,"treefree",2],
  [5,1,1,7,"treefree",4], [5,1,1,5,"connected",1],
  [5,2,0,6,"no-tiny-tree",6], [5,3,0,9,"all",24],
  [7,2,0,6,"no-tiny-tree",3], [7,3,0,9,"all",20], [7,4,0,12,"all",48],
  [9,4,0,12,"all",25], [9,5,0,15,"all",44]
];
const expectedBad={
  "1,0,4":[[7,[[26,4,1,11]]]],
  "3,0,6":[[5,[[24,6,3,7]]]],
  "5,0,8":[[4,[[24,8,5,4]]]],
  "5,1,5":[[5,[[25,5,4,7]]]]
};
const lowerReach = [0,9,12,13,15,16,17,19];
function test(d,t,k,B,kind){
  const N=28-t-2*k, z=d-t, target=(15-d)/2-k;
  const cand=[];
  for (let o=1;o<=N;o++) for (let b=2;b<=Math.min(B,o+2);b++) for(let l=0;l<=z;l++){
    const R=(o-b)/2+1, r=R-l;
    if(!Number.isInteger(r)||r<0||!Number.isFinite(F[o][r])) continue;
    if(l>0 && (r===0 || o<lowerReach[l])) continue;
    if(R>0 && (o<6 || (b<=5 && o<16-b))) continue;
    if(kind==="connected" && o!==N) continue;
    if(kind==="treefree" && R===0) continue;
    if(kind==="no-tiny-tree" && R===0 && o<=3) continue;
    if(o===6 && R===1 && t+2*k<6) continue;
    cand.push([o,b,l,r]);
  }
  let n=0,bad=[];
  function rec(o,b,l,i,cost,rows){
    if(o===0){
      if(b!==0||l!==0)return;
      n++;
      if(cost>target)bad.push([cost,rows]);
      return;
    }
    for(let j=i;j<cand.length;j++){
      const [v,w,u,r]=cand[j];
      if(v>o)break;
      if(w<=b&&u<=l)rec(o-v,b-w,l-u,j,cost+F[v][r],[...rows,cand[j]]);
    }
  }
  rec(N,B,z,0,0,[]);
  return {d,t,k,B,kind,n,target,bad};
}
for(const [d,t,k,B,kind,count] of cases){
  const row=test(d,t,k,B,kind);
  assert(row.n===count,"component profile count: "+JSON.stringify(row));
  assert(JSON.stringify(row.bad)===JSON.stringify(expectedBad[[d,t,B]]??[]),"component exceptions: "+JSON.stringify(row));
  console.log(JSON.stringify(row));
}
function excessTokens(o,r,k){
  const out=[];
  function rec(v,r,i,k,rows){
    if(r===0){if(k<0)out.push(rows);return;}
    for(let j=i;j<tokens.length;j++){
      const [a,b,c]=tokens[j];
      if(a<=r&&b<=v)rec(v-b,r-a,j,k-c,[...rows,a]);
    }
  }
  rec(o,r,0,k,[]);
  return out;
}
for (const [o,r,b,expect] of [[26,11,6,[[1,10]]],[24,7,4,[[1,1,5]]],[24,4,3,[[1,1,1,1]]],[25,7,4,[[1,1,5]]],[13,4,2,[]]]) {
  const out=excessTokens(o,r,b);
  assert(JSON.stringify(out)===JSON.stringify(expect),"feedback-block exceptions");
  console.log(JSON.stringify({o,r,b,out}));
}
