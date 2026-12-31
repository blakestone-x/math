// Exact independent graph bitmask check, a=2, n=20; all cuts up to n/2.
"use strict";
const a=2,n=10*a,k=n/2,branch=3*a,adj=Array(n).fill(0);
function edge(i,j){if(i===j||((adj[i]>>>j)&1))throw Error("bad edge");adj[i]|=1<<j;adj[j]|=1<<i;}
for(let i=0;i<a;i++)for(let j=i+1;j<n;j++)edge(i,j);
for(let b=0;b<3;b++){
 const lo=a+b*branch;for(let i=0;i<branch;i++)for(let j=i+1;j<branch;j++)edge(lo+i,lo+j);
}
for(let b=0;b<3;b++)for(let c=b+1;c<3;c++)for(let i=0;i<branch;i++)for(let j=0;j<a/2;j++)
 edge(a+b*branch+i,a+c*branch+((i+j)%branch));
const pc=new Uint8Array(1<<n);for(let x=1;x<pc.length;x++)pc[x]=pc[x>>1]+(x&1);
const cut=new Uint16Array(1<<n),degrees=adj.map(x=>pc[x]);
let hits=0,minSlack=Infinity,tight=0,cover=0,hNum=Infinity,hDen=1;
for(let s=1;s<cut.length;s++){
 const v=31-Math.clz32(s&-s),t=s^(1<<v);
 cut[s]=cut[t]+degrees[v]-2*pc[adj[v]&t];
 if(pc[s]>k)continue;
 hits++;
 const weight=9*a*pc[s&((1<<a)-1)],slack=cut[s]-weight;
 minSlack=Math.min(minSlack,slack);
 if(slack===0){tight++;cover|=s;}
 if(cut[s]*hDen<hNum*pc[s]){hNum=cut[s];hDen=pc[s];}
 if(slack<0||cut[s]<2*a*pc[s])throw Error("bad cut");
}
if(cover!==(1<<n)-1||hNum!==2*a*hDen)throw Error("bad tight cover or h");
console.log(JSON.stringify({a,n,edges:degrees.reduce((a,b)=>a+b,0)/2,cuts:hits,minSlack,tight,cover,hNum,hDen,failures:0}));
