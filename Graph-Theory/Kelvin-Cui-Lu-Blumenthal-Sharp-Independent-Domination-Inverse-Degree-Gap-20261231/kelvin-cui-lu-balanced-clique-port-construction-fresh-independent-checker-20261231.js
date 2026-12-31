"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
let graphs=0,vertices=0,edges=0,choices=0,idsChecks=0;
for(let D=4;D<=42;D++){
 const s=Math.floor(D/2),b=s+1,odd=D%2,h=odd?(s%2?s+1:s):s,t=odd?h/2:0,N=2*b*D+h;
 const A=(i,k)=>2*i*D+k,B=(i,k)=>2*i*D+D+k,H=j=>2*b*D+j;
 const G=Array.from({length:N},()=>new Set()),ports=Array.from({length:b},()=>[]);
 function edge(u,v){assert(u!==v&&!G[u].has(v),"simple");G[u].add(v);G[v].add(u)}
 function port(i,j){let k=ports[i].length;ports[i].push(j);edge(B(i,k),H(j))}
 for(let i=0;i<b;i++)for(let j=i+1;j<b;j++)edge(A(i,0),A(j,0));
 for(let i=0;i<h;i++)for(let j=i+1;j<h;j++)edge(H(i),H(j));
 for(let i=0;i<t;i++)edge(A(i,0),H(i));
 if(h===s){for(let i=0;i<b;i++)for(let j=0;j<h;j++)port(i,j);for(let i=0;i<t;i++)port(i,t+i)}
 else {for(let i=0;i<b;i++){let omit=(i+t)%h;for(let j=0;j<h;j++)if(j!==omit)port(i,j);if(i<t)port(i,omit)}}
 for(let i=0;i<b;i++)for(let j=0;j<D;j++)for(let k=0;k<D;k++)if(j!==0||k>=ports[i].length)edge(A(i,j),B(i,k));
 for(const adj of G)assert(adj.size===D,"degree");
 const seen=new Set([0]),stack=[0];while(stack.length){for(const v of G[stack.pop()])if(!seen.has(v)){seen.add(v);stack.push(v)}}assert(seen.size===N,"connected");
 const target=b*(D-1)-(D-s-2)-(odd&&h===s?1:0);
 let low=Infinity;
 for(let i=-1;i<b;i++)for(let j=-1;j<h;j++){
  if(i>=0&&j>=0&&G[A(i,0)].has(H(j)))continue;choices++;
  let v=(j>=0?1:0);
  for(let a=0;a<b;a++){let p=ports[a].filter(z=>z===j).length;v+=a===i?Math.min(D,1+ports[a].length-p):Math.min(D-1,D-p)}
  low=Math.min(low,v);assert(v>=target,"lower bound");
 }
 assert(low===target,"relaxation sharp");
 let i=odd?t:0,j=-1,jBlock=-1;
 if(odd&&h===s+1)j=ports[i][0];
 if(odd&&h===s){j=t;jBlock=0;}
 const S=new Set([A(i,0)]);if(j>=0)S.add(H(j));
 for(let k=0;k<ports[i].length;k++)if(ports[i][k]!==j)S.add(B(i,k));
 for(let a=0;a<b;a++)if(a!==i){if(a===jBlock){for(let k=0;k<D;k++)if(ports[a][k]!==j)S.add(B(a,k))}else for(let k=1;k<D;k++)S.add(A(a,k))}
 assert(S.size===target,"witness size");
 for(let v=0;v<N;v++){let count=0;for(const w of G[v])if(S.has(w))count++;assert(S.has(v)?count===0:count>0,"IDS");idsChecks++}
 graphs++;vertices+=N;edges+=N*D/2;
}
console.log(JSON.stringify({graphs,vertices,edges,choices,idsChecks,status:"PASS"}));
