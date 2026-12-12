'use strict';
function run(){
 const ok=(a,msg)=>{if(!a)throw Error(msg)};
 const mat=n=>Array.from({length:n},()=>Array(n).fill(0));
 const vertices=n=>Array.from({length:n},(_,i)=>i);
 function forest(A,S){
   const P=vertices(A.length);const find=i=>P[i]===i?i:P[i]=find(P[i]);
   for(let i of S)for(let j of S)if(i<j&&A[i][j]){
     if(A[i][j]>1||find(i)===find(j))return false;P[find(i)]=find(j)
   }return true
 }
 function comps(A,S){let seen=new Set, n=0;function dfs(i){seen.add(i);for(let j of S)if(A[i][j]&&!seen.has(j))dfs(j)}
   for(let i of S)if(!seen.has(i)){n++;dfs(i)} return n
 }
 function maximum(A,allowed,accept,pick=false){
  let best=-1, edges=[], witness=[];
  function rec(S){
   if(edges.length+Math.floor(S.length/2)<=best)return;
   if(!S.length){if(accept(edges)){best=edges.length;witness=edges.slice()}return}
   let [i,...rest]=S;for(let j of rest)if(A[i][j]===1){edges.push([i,j]);rec(rest.filter(k=>k!==j));edges.pop()}rec(rest)
  }rec(allowed);return pick?witness:best
 }
 function compress(A){
   let n=A.length,m=0,unit=Array(n).fill(-1),old=[];
   for(let i=0;i<n;i++)if(unit[i]<0){
    let j=A[i].indexOf(2);unit[i]=m;if(j>=0)unit[j]=m;else old.push(m);m++
   }
   const U=mat(m),rep=mat(m);
   for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(A[i][j]===1){
     let a=unit[i],b=unit[j];U[a][b]=U[b][a]=1;rep[a][b]=[i,j];rep[b][a]=[j,i]
   }
   return {U,old,rep}
 }
 const counts={connected:0,forest:0,oneDeletionOnly:0,oneDeletionConnected:0};
 function check(A,large=false){
  let J=A.length, {U,old,rep}=compress(A), V=vertices(U.length);
  let weight=V.reduce((s,i)=>s+[0,1,2,1][U[i].reduce((a,b)=>a+b,0)],0);
  ok(weight===J,"weight");
  let direct=large?null:maximum(A,vertices(J),M=>forest(A,M.flat()));
  let projected=maximum(U,V,M=>{let T=new Set(M.flat());return forest(U,old.filter(i=>T.has(i)))},true);
  ok(forest(A,projected.flatMap(([i,j])=>rep[i][j])),"projected witness not acyclic");
  if(!large)ok(direct===projected.length,"projection mismatch");
  let f=forest(U,old);
  if(!large){counts.connected++;if(f)counts.forest++}
  if(f){ok(projected.length===maximum(U,V,()=>true),"not every matching qualifies");
       ok(projected.length>=Math.ceil((J-2)/4),"forest bound")}
  if(!f){
    const X=old.filter(x=>forest(U,old.filter(i=>i!==x)));
    if(X.length&&!large)counts.oneDeletionOnly++;
    if(X.some(x=>comps(U,V.filter(i=>i!==x))===1)&&!large)counts.oneDeletionConnected++;
    for(let x of X){
      let S=V.filter(i=>i!==x); // x must be on a cycle: B had one, B-x has none.
      let k=comps(U,S), v=maximum(U,S,()=>true);
      ok(k<=2&&v>=Math.ceil((J-2*k)/4),"one-vertex bound");
    }
  }
  return {c:J/2+1,matching:projected.length,signatureUpper:J/2-projected.length}
 }
 // Exhaust all connected labeled loopless cubic multigraphs of order six.
 const n=6,A=mat(n),P=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)P.push([i,j]);
 function gen(k,deg){
  if(k===P.length){if(deg.every(x=>x===3)&&comps(A,vertices(n))===1)check(A);return}
  let [i,j]=P[k];for(let z=0;z<=Math.min(2,3-deg[i],3-deg[j]);z++){
    A[i][j]=A[j][i]=z;deg[i]+=z;deg[j]+=z;
    if(j!==n-1||deg[i]===3)gen(k+1,deg);
    deg[i]-=z;deg[j]-=z;
  }A[i][j]=A[j][i]=0
 }
 gen(0,Array(n).fill(0));
 function expandedK33(d){
    const A=mat(6+2*d);let next=6, eid=0;
    function add(i,j,k=1){A[i][j]+=k;A[j][i]+=k}
    for(let i=0;i<3;i++)for(let j=3;j<6;j++){
      let x=i;const t=1+(eid++===0?d-9:0);
      for(let k=0;k<t;k++){let a=next++, b=next++;add(x,a);add(a,b,2);x=b}add(x,j)
    }return A
 }
 const examples=[10,11].map(d=>check(expandedK33(d),true));
 return {exhaustiveLabeledOrder6:counts,expandedK33:examples}
}
console.log(JSON.stringify(run(), null, 2));
