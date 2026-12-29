"use strict";
const A=(x,m)=>{if(!x)throw Error(m)};let seed=37171;const rnd=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
const stats={regularCases:0,nonregularCases:0,balls:0,projectionChecks:0,quotientEdges:0,oneStepJumps:0,multiStepJumps:0};
function setsEqual(a,b){return a.size===b.size&&[...a].every(x=>b.has(x))}
function verify(adj,proj,q,h,starts){let N=adj.length;A(N===q*h,"size");let count=Array(q).fill(0);for(let v of proj)count[v]++;A(count.every(x=>x===h),"fiber sizes");
let bAdj=Array.from({length:q},()=>new Set());for(let u=0;u<N;u++)for(let v of adj[u])bAdj[proj[u]].add(proj[v]);
for(let u=0;u<N;u++){A(setsEqual(new Set([...adj[u]].map(v=>proj[v])),bAdj[proj[u]]),"path lifting");stats.quotientEdges+=adj[u].size}
const L=Math.floor(Math.log2(q))+1;
for(const x of starts){let b=new Set([x]),a=new Set([proj[x]]),bs=[],as=[];while(true){let image=new Set([...b].map(v=>proj[v]));A(setsEqual(image,a),"projected ball");A(a.size<=b.size&&b.size<=h*a.size,"fiber comparison");stats.balls++;stats.projectionChecks+=b.size;bs.push(b.size);as.push(a.size);if(b.size===N)break;b=new Set([...b].flatMap(v=>[v,...adj[v]]));a=new Set([...a].flatMap(v=>[v,...bAdj[v]]));}
for(let t=1;t<bs.length-1;t++)if(bs[t+1]>=3*h*bs[t]){A(as[t+1]>=3*as[t],"large step projection");A(t<=Math.floor(Math.log2(q)),"large step time");stats.oneStepJumps++}
for(let R=0;R<bs.length;R++)for(let s=1;R+s<bs.length;s++)if(bs[R+s]>=9*h*bs[R]){A(as[R+s]>=9*as[R],"large multistep projection");A(R<s*L,"large multistep time");stats.multiStepJumps++}}}
for(let p of [2,3,5])for(let k of [2,3,5])for(let j=0;j<12;j++){const N=p*p*p*k,enc=(x,y,z,c)=>(((x*p+y)*p+z)*k+c),dec=g=>{let c=g%k;g=(g-c)/k;let z=g%p;g=(g-z)/p;return [Math.floor(g/p),g%p,z,c]},mul=(a,b)=>{let[x,y,z,c]=dec(a),[u,v,w,d]=dec(b);return enc((x+u)%p,(y+v)%p,(z+w+x*v)%p,(c+d)%k)},inv=a=>{let[x,y,z,c]=dec(a);return enc((p-x)%p,(p-y)%p,(p*p-z+x*y)%p,(k-c)%k)};
let S=new Set([enc(1,0,0,0),enc(0,1,0,0),enc(0,0,0,1)]);for(let i=0;i<j%8;i++)S.add(rnd(N));for(let a of [...S])S.add(inv(a));S.delete(0);let adj=Array.from({length:N},(_,u)=>new Set([...S].map(v=>mul(u,v)))),proj=Array.from({length:N},(_,u)=>{let[x,y,z,c]=dec(u);return (x*p+y)*k+c});verify(adj,proj,p*p*k,p,[0,rnd(N)]);stats.regularCases++}
for(let m=4;m<=15;m++)for(let k of [2,3,5])for(let j=0;j<5;j++){let N=m*k,enc=(x,c)=>x*k+c,dec=a=>[Math.floor(a/k),a%k],A1=Array.from({length:N},()=>new Set()),seeds=[[enc(0,0),enc(1,0)],[enc(0,0),enc(0,1)]];
for(let i=0;i<j;i++)seeds.push([rnd(N),rnd(N)]);for(let [u,v] of seeds){let[x,c]=dec(u),[y,d]=dec(v);for(let r=0;r<m;r++)for(let f of [-1,1])for(let s=0;s<k;s++){let a=enc((m+r+f*x)%m,(c+s)%k),b=enc((m+r+f*y)%m,(d+s)%k);if(a!==b){A1[a].add(b);A1[b].add(a)}}}
let g=m%2?1:2,proj=Array.from({length:N},(_,a)=>{let[x,c]=dec(a);return (x%g)*k+c});verify(A1,proj,g*k,m/g,[0,rnd(N)]);stats.nonregularCases++}
stats.sparseCases=0;for(let m=8;m<=18;m++){let h=2,q=4*(1<<m),N=8*(1<<m),L=Math.floor(Math.log2(q))+1,mul=(a,b)=>{let r=a&3,s=(a>>2)&1,u=b&3,v=(b>>2)&1;return ((r+(s?-u:u)+4)&3)|((s^v)<<2)|((a^b)&~7)},proj=a=>((a&1)|((a>>1)&2)|((a>>3)<<2)),S=[1,3,4,...Array.from({length:m},(_,i)=>8<<i)];let b=new Set([0]),a=new Set([0]),bs=[],as=[];for(let t=0;t<=4;t++){A(setsEqual(new Set([...b].map(proj)),a),"sparse projected ball");A(a.size<=b.size&&b.size<=h*a.size,"sparse fiber");stats.balls++;stats.projectionChecks+=b.size;bs.push(b.size);as.push(a.size);if(t<4){b=new Set([...b].flatMap(v=>[v,...S.map(w=>mul(v,w))]));a=new Set([...a].flatMap(v=>[v,...S.map(w=>v^proj(w))]))}}
for(let t=1;t<4;t++)if(bs[t+1]>=3*h*bs[t]){A(as[t+1]>=3*as[t],"sparse jump projection");A(t<=Math.floor(Math.log2(q)),"sparse step time");stats.oneStepJumps++}
for(let R=0;R<=4;R++)for(let s=1;R+s<=4;s++)if(bs[R+s]>=9*h*bs[R]){A(as[R+s]>=9*as[R],"sparse multijump projection");A(R<s*L,"sparse multijump time");stats.multiStepJumps++}stats.sparseCases++}
console.log(JSON.stringify(stats));
