// Exact independent finite regression for the signed circulation and original dual vertices.
// Node >=16, no dependencies. 2027-01-02.
"use strict";
const assert=require("node:assert/strict");
function positiveCycle(n,edges){
  let d=Array(n).fill(0),prev=Array(n).fill(null),v=-1;
  for(let it=0;it<n;it++){
    v=-1;
    for(const e of edges)if(d[e.v]<d[e.u]+e.c){d[e.v]=d[e.u]+e.c;prev[e.v]=e;v=e.v;}
    if(v<0)return null;
  }
  for(let it=0;it<n;it++){assert(prev[v]);v=prev[v].u;}
  let start=v,cycle=[];
  do{const e=prev[v];assert(e);cycle.push(e);v=e.u;}while(v!==start);
  assert(cycle.reduce((a,e)=>a+e.c,0)>0);return cycle;
}
function directedCycle(n,edges){
  let state=Array(n).fill(0),prev=Array(n).fill(null),adj=Array.from({length:n},()=>[]);
  for(const e of edges)adj[e.u].push(e);
  function dfs(u){state[u]=1;for(const e of adj[u]){
    if(state[e.v]===1){let z=u,ans=[e];while(z!==e.v){ans.push(prev[z]);z=prev[z].u;}return ans;}
    if(!state[e.v]){prev[e.v]=e;let ans=dfs(e.v);if(ans)return ans;}
  }state[u]=2;return null;}
  for(let i=0;i<n;i++)if(!state[i]){const ans=dfs(i);if(ans)return ans;}return null;
}
function solve(n,hard,soft){
  if(positiveCycle(n,hard))return null;
  let M=1+soft.reduce((s,p)=>s+p.wp+p.wm,0),arc=hard.map(e=>({...e,cap:M,hard:true,x:0}));
  for(const p of soft){if(p.wm)arc.push({u:p.u,v:p.v,c:p.d,cap:p.wm,hard:false,x:0});
    if(p.wp)arc.push({u:p.v,v:p.u,c:-p.d,cap:p.wp,hard:false,x:0});}
  function residual(){let r=[];for(let i=0;i<arc.length;i++){let e=arc[i];
    if(e.x<e.cap)r.push({...e,i,sign:1,room:e.cap-e.x});
    if(e.x>0)r.push({u:e.v,v:e.u,c:-e.c,i,sign:-1,room:e.x});
  }return r;}
  for(let count=0;;count++){assert(count<10000);let C=positiveCycle(n,residual());if(!C)break;
    let a=Math.min(...C.map(e=>e.room));for(const e of C)arc[e.i].x+=e.sign*a;}
  for(;;){let C=directedCycle(n,arc.filter(e=>e.hard&&e.x));if(!C)break;
    assert.equal(C.reduce((s,e)=>s+e.c,0),0);let a=Math.min(...C.map(e=>e.x));for(const e of C)e.x-=a;}
  assert(arc.filter(e=>e.hard).every(e=>e.x<M));
  const r=residual();assert.equal(positiveCycle(n,r),null);
  let f=Array(n).fill(0);
  for(let i=0;i<n;i++)for(const e of r)f[e.v]=Math.max(f[e.v],f[e.u]+e.c);
  assert(r.every(e=>f[e.v]-f[e.u]>=e.c));
  const profit=arc.reduce((s,e)=>s+e.c*e.x,0);
  assert(hard.every(e=>f[e.v]-f[e.u]>=e.c));
  const val=soft.reduce((s,p)=>{let z=f[p.v]-f[p.u]-p.d;return s+p.wp*Math.max(z,0)+p.wm*Math.max(-z,0)},0);
  assert.equal(profit,val);
  return {f,profit,r};
}
function brute(n,H,S,anchored=false,max=n-1){
  let best=Infinity,count=0,opts=[];let f=Array(n).fill(0);
  function go(i){if(i===n){if(!H.every(e=>f[e.v]-f[e.u]>=e.c))return;
      let val=S.reduce((s,p)=>{let z=f[p.v]-f[p.u]-p.d;return s+p.wp*Math.max(z,0)+p.wm*Math.max(-z,0)},0);
      if(val<best){best=val;opts=[];}if(val===best)opts.push(f.slice());count++;return;}
    for(let a=0;a<=(anchored&&i===0?0:max);a++){f[i]=a;go(i+1);}}
  go(0);return {best,count,opts};
}
function det(A){let a=A.map(x=>x.slice()),n=a.length,b=1n,sign=1n;if(!n)return 1n;
 for(let k=0;k<n-1;k++){let p=k;while(p<n&&!a[p][k])p++;if(p===n)return 0n;
   if(p!==k){[a[p],a[k]]=[a[k],a[p]];sign=-sign;}
   for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let z=a[i][j]*a[k][k]-a[i][k]*a[k][j];assert.equal(z%b,0n);a[i][j]=z/b;}
   for(let i=k+1;i<n;i++)a[i][k]=0n;b=a[k][k];}
 return sign*a[n-1][n-1];}
function oldBases(n,H,S){if(n===1)return {count:1,max:0};
 let I=S.length,r=n-1+I,cols=[],rhs=Array.from({length:r},(_,i)=>i<n-1?0n:1n);
 function col(u,v,side){let a=Array(r).fill(0n);if(u<n-1)a[u]++;if(v<n-1)a[v]--;if(side>=0)a[n-1+side]=1n;return a;}
 for(let e of H)cols.push(col(e.u,e.v,-1));
 for(let i=0;i<I;i++){let p=S[i];cols.push(col(p.u,p.v,i));cols.push(col(p.v,p.u,i));}
 let count=0,max=0,basis=[];
 function go(start){if(basis.length===r){let A=Array.from({length:r},(_,i)=>basis.map(j=>cols[j][i]));let d=det(A);if(!d)return;
   let values=[];for(let j=0;j<r;j++){let B=A.map((x,i)=>x.map((v,k)=>k===j?rhs[i]:v));let z=det(B);if(d<0n)z=-z;values.push(z);}
   if(values.some(z=>z<0n))return;const D=d<0n?-d:d;count++;let score=0;
   for(let j=0;j<r;j++){let v=values[j],a=basis[j];if(a<H.length){assert.equal(v%D,0n);score+=Number(v/D);}else{assert.equal(2n*v%D,0n);assert(v<=D);}}
   max=Math.max(max,score);return;}
   for(let j=start;j<=cols.length-(r-basis.length);j++){basis.push(j);go(j+1);basis.pop();}}
 go(0);return {count,max};
}
let posets=0,instances=0,bases=0,optimalLabels=0;
for(let n=1;n<=5;n++){
 let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
 for(let mask=0;mask<2**pairs.length;mask++){
  const C=Array.from({length:n},()=>Array(n).fill(false));
  for(let k=0;k<pairs.length;k++)if(mask>>k&1){let [i,j]=pairs[k];C[i][j]=true;}
  let good=true;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++)if(C[i][j]&&C[j][k]&&!C[i][k])good=false;
  if(!good)continue;posets++;let H=[],S=[];
  for(const [u,v] of pairs)if(C[u][v])H.push({u,v,c:1});else S.push({u,v,d:0,wp:1,wm:1});
  const sol=solve(n,H,S),b=brute(n,H,S);assert(sol);assert.equal(sol.profit,b.best);
  if(n<=4){const q=oldBases(n,H,S);bases+=q.count;assert.equal(q.max,sol.profit);}
  let values=[];
  for(let k=0;k<n;k++){let K=H.concat(S.flatMap(p=>[{u:p.u,v:p.v,c:-k},{u:p.v,v:p.u,c:-k}]));
   let x=solve(n,K,S),y=brute(n,K,S);instances++;
   if(!x){assert.equal(y.best,Infinity);continue;}
   assert.equal(x.profit,y.best);for(let f of y.opts)assert(x.r.every(e=>f[e.v]-f[e.u]>=e.c));optimalLabels+=y.opts.length;
   values.push(x.profit);}
  for(let i=2;i<values.length;i++)assert(values[i]-values[i-1]>=values[i-1]-values[i-2]);assert.equal(values.at(-1),sol.profit);
 }
}
// Deterministic weighted/asymmetric/negative-lag/offset cases with anchored label range.
let z=20270102>>>0;function rand(n){z=(1664525*z+1013904223)>>>0;return z%n;}
let weighted=0,weightedInfeasible=0;
for(let trial=0;trial<300;trial++){
 const n=4,H=[],S=[];
 for(let i=1;i<n;i++){H.push({u:0,v:i,c:0},{u:i,v:0,c:-4});}
 for(let j=0;j<5;j++){let u=rand(n),v=rand(n-1);if(v>=u)v++;H.push({u,v,c:rand(7)-4});}
 for(let j=0;j<7;j++){let u=rand(n),v=rand(n-1);if(v>=u)v++;S.push({u,v,d:rand(5)-2,wp:rand(4),wm:rand(4)});}
 let x=solve(n,H,S),y=brute(n,H,S,true,4);
 if(!x){assert.equal(y.best,Infinity);weightedInfeasible++;continue;}
 assert.equal(x.profit,y.best);weighted++;for(let f of y.opts)assert(x.r.every(e=>f[e.v]-f[e.u]>=e.c));
}
console.log("PASS",JSON.stringify({posets,instances,bases,optimalLabels,weighted,weightedInfeasible}));
