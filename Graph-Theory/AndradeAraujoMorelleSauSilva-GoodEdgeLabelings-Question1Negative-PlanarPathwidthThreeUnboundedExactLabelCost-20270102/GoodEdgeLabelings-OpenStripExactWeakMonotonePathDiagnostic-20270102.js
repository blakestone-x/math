// Exact finite diagnostics for the weakly increasing path labeling of J_k.
"use strict";
function graph(k) {
 const u=0,v=1,x=2,y=3,a=i=>2*i+2,b=i=>2*i+3;
 const E=[];
 function edge(s,t,l){E.push([s,t,l]);}
 for(let i=1;i<=k;i++){edge(u,a(i),i);edge(v,b(i),k+1-i);edge(a(i),b(i),k+1);if(i<k)edge(b(i),a(i+1),1);}
 edge(u,x,1);edge(v,x,k+1);edge(v,y,1);edge(u,y,k+1);
 return {n:2*k+4,E};
}
function test(n,E) {
 const adj=Array.from({length:n},()=>[]);
 for(const [s,t,l] of E){adj[s].push([t,l]);adj[t].push([s,l]);}
 let count=0;
 for(let s=0;s<n;s++){
  const visited=new Uint8Array(n),found=new Uint8Array(n);visited[s]=1;
  function dfs(z,min) {
   for(const [w,l] of adj[z]) if(l>=min&&!visited[w]){
    if(found[w])return false;
    found[w]=1;visited[w]=1;count++;
    if(!dfs(w,l))return false;
    visited[w]=0;
   }
   return true;
  }
  if(!dfs(s,-Infinity))return {good:false,count};
 }
 return {good:true,count};
}
let total=0;
for(let k=2;k<=100;k++){
 const {n,E}=graph(k);
 if(E.length!==4*k+3)throw Error("edge count");
 const r=test(n,E);if(!r.good)throw Error("counterexample k="+k);
 if(new Set(E.map(e=>e[2])).size!==k+1)throw Error("label count");
 total+=r.count;
}
// Independent exhaustive two-label impossibility for k=2.
const {n,E}=graph(2);let tried=0;
for(let m=0;m<(1<<E.length);m++){
 const assigned=E.map(([s,t],i)=>[s,t,1+((m>>i)&1)]);
 if(test(n,assigned).good)throw Error("unexpected 2-label k=2");
 tried++;
}
const result={good_all_k_2_through_100:true,monotone_path_states:total,two_label_k2_exhaustive_assignments:tried};
if(typeof console!=="undefined")console.log(JSON.stringify(result));
