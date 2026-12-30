// Exact finite obstruction screen only, not actual labeling search.
function signatures(mod){
 const by=new Map;
 for(let mask=0;mask<mod**8;mask++){
  let n=mask,a=Array.from({length:3},()=>Array(5).fill(0));
  for(let i=0;i<2;i++){for(let j=0;j<4;j++){a[i][j]=n%mod;n=Math.floor(n/mod)}a[i][4]=(-a[i].slice(0,4).reduce((x,y)=>x+y,0)+4*mod)%mod}
  for(let j=0;j<5;j++)a[2][j]=(-a[0][j]-a[1][j]+2*mod)%mod;
  const b=a.map(r=>r.map((x,j)=>(x+r[(j+1)%5])%mod));
  function value(arr){let o=[0,0,0,0];for(let row of arr)for(let x of row)o[x]++;return mod===2?[o[0]-o[1],0,0]:[o[0]+o[2]-o[1]-o[3],o[0]-o[2],o[1]-o[3]]}
  let A=value(a),B=value(b),key=[A[0],B[0]].join(",");
  if(!by.has(key))by.set(key,new Map);
  by.get(key).set([...A.slice(1),...B.slice(1)].join(","),[A.slice(1),B.slice(1)]);
 }
 return by;
}
const parity=signatures(2), mod4=signatures(4);
let parityTriples=0,combined=0;
const mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]];
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]];
for(const k1 of parity.keys())for(const k2 of parity.keys())for(const k3 of parity.keys()){
 const [a,b]=k1.split(",").map(Number),[c,d]=k2.split(",").map(Number),[e,f]=k3.split(",").map(Number);
 if(b*c*e+a*d*e+a*c*f!==1)continue;
 parityTriples++;
 for(const [A,B] of mod4.get(k1).values())for(const [C,D] of mod4.get(k2).values()){
  const EF=add(mul(B,C),mul(A,D)),FF=mul(A,C);
  for(const [E,F] of mod4.get(k3).values()){
   const R=add(mul(EF,E),mul(FF,F));
   if(R[0]===-1&&R[1]===0)combined++;
  }
 }
}
const tuples=[...mod4.values()].reduce((sum,m)=>sum+m.size,0);
if(parity.size!==11||parityTriples!==27||tuples!==896||combined!==11523)throw Error("unexpected signature counts");
console.log({parityBlocks:2**8,parityPairs:parity.size,parityTriples,mod4Blocks:4**8,mod4EvaluationTuples:tuples,combined});
