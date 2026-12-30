// Exhaustive diagnostic for the adaptive biclique deletion kernel.
// Run: node verify.js
// No dependencies. This tests finite cases only; the manuscript proves all sizes.
"use strict";
let counts={graphs:0,classes:0,mincut_checks:0,caps:0,bounds:0,restoreTies:0};
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function components(adj,S){let c=[];while(S){let x=S&-S,T=x;while(x){let y=x&-x;x-=y;let a=adj[31-Math.clz32(y)]&S&~T;T|=a;x|=a;}c.push(T);S&=~T;}return c}
// Exact vertex-partition DP: each retained nontrivial component has two nonempty parts.
function opt(adj,S){
 let n=adj.length,dp=new Int16Array(1<<n),bc=new Int16Array(1<<n);bc.fill(-1);
 for(let T=S;T;T=(T-1)&S){if(!(T&(T-1)))bc[T]=0;else{
  let z=T&-T;for(let A=(T-1)&T;A;A=(A-1)&T){if(!(A&z))continue;let B=T^A;if(!B)continue;let x=A,ok=true;while(x){let b=x&-x;x-=b;if((adj[31-Math.clz32(b)]&B)!==B){ok=false;break}}
  if(ok)bc[T]=Math.max(bc[T],pop(A)*pop(B));
 }}}
 for(let T=1;T<=S;T++){if(T&~S)continue;let z=T&-T;for(let A=T;A;A=(A-1)&T)if((A&z)&&bc[A]>=0)dp[T]=Math.max(dp[T],bc[A]+dp[T^A])}
 let e=0;for(let i=0;i<n;i++)if(S>>i&1)e+=pop(adj[i]&S);return e/2-dp[S]
}
function eligible(adj,S,N){let T=0;for(let i=0;i<adj.length;i++)if((S>>i&1)&&!(N>>i&1)&&((adj[i]&N)===N))T|=1<<i;return T}
// Independently compute the boundary costs by brute force over all eligible sets.
function capCost(adj,S,U,N){
 let n=adj.length,T=eligible(adj,S,N),best=1e9,R=T&~U;
 for(let A=R;;A=(A-1)&R){let C=A|U,D=C|N,cost=0;
 for(let i=0;i<n;i++)if(S>>i&1)for(let j=i+1;j<n;j++)if((S>>j&1)&&(adj[i]>>j&1)&&((D>>i&1)||(D>>j&1))&&!(((C>>i&1)&&(N>>j&1))||((N>>i&1)&&(C>>j&1))))cost++;
 best=Math.min(best,cost);if(!A)break}
 return best;
}
// A separate integral Edmonds-Karp implementation of the manuscript's min-cut network.
function cutCost(adj,S,N){
 let n=adj.length,T=eligible(adj,S,N),edges=[],constant=0,m=0;
 for(let i=0;i<n;i++)if(S>>i&1)for(let j=i+1;j<n;j++)if((S>>j&1)&&(adj[i]>>j&1)){
  m++;let ni=(N>>i)&1,nj=(N>>j)&1,ti=(T>>i)&1,tj=(T>>j)&1;
  if((ni&&nj)||(ni&&!nj&&!tj)||(nj&&!ni&&!ti))constant++;
  else if(!ni&&!nj&&(ti||tj))edges.push([i,j]);
 }
 let s=n+edges.length,t=s+1,q=t+1,c=Array.from({length:q},()=>Array(q).fill(0));
 for(let i=0;i<n;i++)if(T>>i&1)c[s][i]=pop(N);
 for(let e=0;e<edges.length;e++){let [i,j]=edges[e],node=n+e;c[node][t]=1;if(T>>i&1)c[i][node]=m+1;if(T>>j&1)c[j][node]=m+1;}
 let flow=0;
 for(;;){let par=Array(q).fill(-1),queue=[s];par[s]=s;
  for(let h=0;h<queue.length&&par[t]<0;h++){let u=queue[h];for(let v=0;v<q;v++)if(c[u][v]>0&&par[v]<0){par[v]=u;queue.push(v);}}
  if(par[t]<0)break;let f=Infinity;for(let v=t;v!==s;v=par[v])f=Math.min(f,c[par[v]][v]);for(let v=t;v!==s;v=par[v]){c[par[v]][v]-=f;c[v][par[v]]+=f;}flow+=f;
 }return constant+flow
}
for(let n=1;n<=6;n++){
 let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
 for(let g=0;g<(1<<pairs.length);g++){
 counts.graphs++;let adj=Array(n).fill(0);for(let z=0;z<pairs.length;z++)if(g>>z&1){let [i,j]=pairs[z];adj[i]|=1<<j;adj[j]|=1<<i}
 let S=(1<<n)-1,k0=opt(adj,S);
 for(;;){
  for(let C of components(adj,S))if(opt(adj,C)==0)S^=C;
  let classes=new Map;for(let i=0;i<n;i++)if(S>>i&1){let N=adj[i]&S;classes.set(N,(classes.get(N)||0)|(1<<i));}
  let removed=false;
  for(let [N,U] of classes){counts.classes++;let L=capCost(adj,S,U,N);
   if(L<1)throw Error("zero");
   if(cutCost(adj,S,N)!==L)throw Error("incorrect mincut");counts.mincut_checks++;
   if(pop(U)>L){counts.caps++;if(pop(U)==L+1)counts.restoreTies++;let S2=S^(U&-U);if(opt(adj,S2)!=opt(adj,S))throw Error("unsafe");S=S2;removed=true;break}
  }if(!removed)break;
 }
 if(opt(adj,S)!=k0)throw Error("bad optimum");
 counts.bounds++;if(pop(S)>6*k0)throw Error("bound");
 }
}
console.log(JSON.stringify(counts,null,2));
console.log("All checks passed (finite exhaustive diagnostic; not the general proof).");

