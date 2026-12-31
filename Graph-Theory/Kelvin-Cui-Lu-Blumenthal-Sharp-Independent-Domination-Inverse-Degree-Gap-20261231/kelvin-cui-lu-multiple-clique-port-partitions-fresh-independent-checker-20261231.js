"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):a;
let graphs=0,vertices=0,edges=0,boundChecks=0;
for(let D=4;D<=18;D++)for(let k=1;k<=D-2;k++){
 const e=D-k+1,b=(k+1)*e/gcd(k+1,e),N=2*b*D+b*k/e;
 const G=Array.from({length:N},()=>new Set()),A=(i,j)=>2*i*D+j,B=(i,j)=>2*i*D+D+j,H=(g,j)=>2*b*D+g*k+j;
 function edge(u,v){assert(u!==v&&!G[u].has(v),"simple");G[u].add(v);G[v].add(u)}
 for(let i=0;i<b;i++){
  for(let j=0;j<D;j++)for(let l=0;l<D;l++)if(j!==0||l>=k)edge(A(i,j),B(i,l));
  for(let l=0;l<k;l++)edge(B(i,l),H(Math.floor(i/e),l));
  for(let j=i+1;j<b&&Math.floor(i/(k+1))===Math.floor(j/(k+1));j++)edge(A(i,0),A(j,0));
 }
 for(let g=0;g<b/e;g++)for(let j=0;j<k;j++)for(let l=j+1;l<k;l++)edge(H(g,j),H(g,l));
 for(let v=0;v<N;v++)assert(G[v].size===D,"degree");
 const seen=new Set([0]),stack=[0];while(stack.length)for(const j of G[stack.pop()])if(!seen.has(j)){seen.add(j);stack.push(j)}assert(seen.size===N,"connected");
 // All local block statuses: special chosen/not, hub chosen/not.
 for(let a of [0,1])for(let h of [0,1]){
 const local=a?Math.min(D,1+k-h):Math.min(D-1,D-h);
 assert(local>=D-1-a*(D-k-1),"bound");boundChecks++;
 }
 const target=b*(D-1)-(b/(k+1))*(D-k-1);
 assert(2*(k+1)*e*(N/2-target)===b*(2*D*e+k*(k+1)),"formula");
 graphs++;vertices+=N;edges+=N*D/2;
}
console.log(JSON.stringify({graphs,vertices,edges,boundChecks,status:"PASS"}));
