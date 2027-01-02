// Exact direct DFS for weakly increasing simple paths in antipodal-cube union.
"use strict";
function graph(k) {
 const u=0,v=1,a=i=>2*i,b=i=>2*i+1;
 const E=[];
 const add=(s,t,l)=>E.push([s,t,l]);
 for(let i=1;i<=k;i++){add(u,a(i),i);add(v,b(i),k+1-i);add(a(i),b(i),k+1);if(i<k)add(b(i),a(i+1),1);}
 const cube=x=>x===0?u:x===7?v:2*k+1+x;
 for(let x=0;x<8;x++)for(let j=0;j<3;j++)if(!(x>>j&1))add(cube(x),cube(x|(1<<j)),[1,2,k+1][j]);
 return {n:2*k+8,E};
}
function diagnostic(n,E) {
 const adj=Array.from({length:n},()=>[]);
 for(const [s,t,l] of E){adj[s].push([t,l]);adj[t].push([s,l]);}
 let count=0;
 for(let s=0;s<n;s++){
  const vis=new Uint8Array(n),seen=new Uint8Array(n);vis[s]=1;
  function dfs(z,m){
   for(const [w,l] of adj[z])if(l>=m&&!vis[w]){
    if(seen[w])throw Error("duplicate endpoint "+s+" "+w);
    seen[w]=1;vis[w]=1;count++;dfs(w,l);vis[w]=0;
   }
  }
  dfs(s,-Infinity);
 }
 return count;
}
let total=0;
for(let k=2;k<=100;k++){
 const {n,E}=graph(k);
 if(E.length!==4*k+11||new Set(E.map(e=>e[2])).size!==k+1)throw Error("count");
 total+=diagnostic(n,E);
}
console.log(JSON.stringify({PASS:true,cases:99,monotone_path_states:total}));
