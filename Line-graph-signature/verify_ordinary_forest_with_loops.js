"use strict";
// Run: node verify_ordinary_forest_with_loops.js
const requireTrue=(ok,msg)=>{if(!ok)throw new Error(msg)};
function classify(A) {
  const n=A.length, ordinary=[], types=[], unit=Array(n).fill(-1);
  let loops=0, bad=0;
  for(let i=0;i<n;i++)if(A[i][i])loops++;
  for(let i=0;i<n;i++)if(!A[i][i]&&unit[i]<0){
    const j=A[i].findIndex((v,j)=>j!==i&&v===2);
    const q=types.length;
    unit[i]=q;
    if(j>=0){unit[j]=q;types.push([i,j]);}
    else{ordinary.push(i);types.push([i]);}
  }
  for(const group of types){
    const k=group.reduce((z,i)=>z+A[i].reduce((w,a,j)=>w+(A[j][j]?a:0),0),0);
    requireTrue(k<=(group.length===1?2:1),"isolated gadget in graph");
    if(group.length===1?k===2:k===1)bad++;
  }
  const U=types.map(()=>new Set()), B=Array.from({length:n},()=>[]);
  const O=new Set(ordinary);
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(A[i][j]&&unit[i]>=0&&unit[j]>=0&&unit[i]!==unit[j]){
    U[unit[i]].add(unit[j]);U[unit[j]].add(unit[i]);
    if(O.has(i)&&O.has(j)){B[i].push(j);B[j].push(i);}
  }
  function forest(V,F){
    const visited=new Set();
    function visit(v,p){
      if(visited.has(v))return false;
      visited.add(v);
      return F[v].every(u=>u===p||!V.has(u)||visit(u,v));
    }
    for(const v of V)if(!visited.has(v)&&!visit(v,-1))return false;
    return true;
  }
  const weight=U.reduce((w,Q)=>w+[0,1,2,1][Q.size],0);
  requireTrue(weight===n-2*bad,"degree count");
  function projected(mask) {
    if(!mask)return 0;
    const bit=mask&-mask, i=31-Math.clz32(bit), rest=mask^bit;
    let ans=projected(rest);
    for(const j of U[i])if(rest&(1<<j))ans=Math.max(ans,1+projected(rest^(1<<j)));
    return ans;
  }
  // Enumerate original qualified matchings independently, and check the induced
  // multigraph on the endpoints is a forest, including no doubled edges.
  function literal(mask, selected){
    if(!mask)return 0;
    const bit=mask&-mask, i=31-Math.clz32(bit), rest=mask^bit;
    let ans=literal(rest,selected);
    for(let j=i+1;j<n;j++)if((rest&(1<<j))&&A[i][j]===1){
      const picked=selected|bit|(1<<j);
      const vs=new Set(Array.from({length:n},(_,i)=>i).filter(i=>picked&(1<<i)));
      if([...vs].some(x=>[...vs].some(y=>x!==y&&A[x][y]>1)))continue;
      const graph=A.map((row,i)=>row.flatMap((x,j)=>i!==j&&x?[j]:[]));
      if(forest(vs,graph))ans=Math.max(ans,1+literal(rest^(1<<j),picked));
    }
    return ans;
  }
  if(!forest(O,B))return {loops,bad,forest:false};
  const h=projected((1<<U.length)-1);
  let allowed=0;
  for(let i=0;i<n;i++)if(!A[i][i])allowed|=1<<i;
  requireTrue(h===literal(allowed,0),"projection disagrees with direct matching");
  requireTrue(h>=Math.ceil((weight-2)/4),"weighted matching bound");
  return {loops,bad,forest:true};
}
function connected(A) {
  const seen=new Set([0]), q=[0];
  for(const i of q)for(let j=0;j<A.length;j++)if(A[i][j]&&!seen.has(j)){seen.add(j);q.push(j);}
  return seen.size===A.length;
}
let counts={labeledConnected6:0,forest:0,forestWithLoops:0,goodLoopsOnly:0,badOnce:0};
function check(A,exact=false){
  if(!connected(A))return;
  if(exact)counts.labeledConnected6++;
  const ans=classify(A);
  if(ans.forest){
    counts.forest++;
    if(ans.loops)counts.forestWithLoops++;
    if(ans.loops&&ans.bad===0)counts.goodLoopsOnly++;
    if(ans.bad===1)counts.badOnce++;
  }
}
{
  const n=6,A=Array.from({length:n},()=>Array(n).fill(0)), rem=Array(n).fill(3);
  function go(i,j){
    if(i===n){check(A,true);return;}
    if(j===n){if(rem[i]===0)go(i+1,i+1);return;}
    const max=i===j?Math.floor(rem[i]/2):Math.min(rem[i],rem[j]);
    for(let e=0;e<=max;e++){
      A[i][j]=A[j][i]=e;
      rem[i]-=e;rem[j]-=e;
      go(i,j+1);
      rem[i]+=e;rem[j]+=e;
    }
    A[i][j]=A[j][i]=0;
  }
  go(0,0);
  requireTrue(counts.labeledConnected6>=640,"six-vertex generator failed");
}
let seed=418671091;
function rng(k){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed%k;}
for(let n=8;n<=16;n+=2)for(let trial=0;trial<125;trial++){
  const A=Array.from({length:n},()=>Array(n).fill(0)), stubs=Array.from({length:3*n},(_,i)=>Math.floor(i/3));
  while(stubs.length){const a=stubs.pop(), j=rng(stubs.length), b=stubs[j];stubs[j]=stubs.at(-1);stubs.pop();A[a][b]++;if(a!==b)A[b][a]++;}
  check(A);
}
requireTrue(counts.forestWithLoops>0&&counts.goodLoopsOnly>0&&counts.badOnce>0,"missing loop cases");
console.log(counts);
