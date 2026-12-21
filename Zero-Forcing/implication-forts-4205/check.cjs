'use strict';
const assert=require('node:assert/strict');
let rng=81749;const rnd=n=>(rng=(Math.imul(rng,1664525)+1013904223)>>>0)%n;
function compiler(A,B,g){
 const nd=Array.from({length:B},(_,i)=>[...g[A+i]].filter(x=>x>=A));
 const blocks=[], at=Array(B).fill(-1);
 for(let i=0;i<B;i++){
  if(at[i]>=0)continue;
  if(nd[i].length!==1){at[i]=blocks.length;blocks.push([i]);}
  else {let j=nd[i][0]-A;if(nd[j].length===1){at[i]=at[j]=blocks.length;blocks.push([i,j]);}}
 }
 const w=blocks.map(x=>x.length),m=w.length,forbid=Array(m).fill(false);
 const J=Array(m).fill(0),R=Array(m).fill(0);
 const edge=(p,q)=>{assert(p>=0&&q>=0&&p!==q);J[p]|=1<<q;J[q]|=1<<p;};
 let special=0;
 for(let a=0;a<A;a++){
  const ns=[...g[a]].map(x=>x-A), ids=ns.map(x=>at[x]),uniq=[...new Set(ids.filter(x=>x>=0))];
  let P=-1;
  if(ns.length===3)for(const p of uniq)if(ids.filter(x=>x===p).length===2)P=p;
  if(P>=0){special++;const Q=ids.find(x=>x!==P);if(Q<0)forbid[P]=true;else R[P]|=1<<Q;continue;}
  const f=ids.filter(x=>x<0).length;
  if(f>=2)continue;
  if(f===1){assert(uniq.length>=2);edge(uniq[0],uniq[1]);continue;}
  if(uniq.length===2){assert(ns.length===4);edge(uniq[0],uniq[1]);continue;}
  assert(uniq.length>=3);edge(uniq[0],uniq[1]);edge(uniq[0],uniq[2]);edge(uniq[1],uniq[2]);
 }
 for(let i=0;i<B;i++)if(nd[i].length>=2)
   for(const x of nd[i].slice(0,2)){const q=at[x-A];if(q>=0)edge(at[i],q);}
 const closures=R.map((ms,i)=>{
    ms|=1<<i;let old;do{old=ms;for(let j=0;j<m;j++)if(ms>>j&1)ms|=R[j];}while(old!==ms);return ms;
 });
 const inds=M=>!J.some((q,i)=>(M>>i&1)&&(q&M));
 const M0=forbid.reduce((x,f,i)=>x|((f?1:0)<<i),0);
 const eligible=closures.map(M=>!(M&M0)&&inds(M));
 const jp=Array(m).fill(0);
 const s=w.reduce((z,q,i)=>z+(eligible[i]?q:0),0);let den=s,part=0,fp=0;
 for(let i=0;i<m;i++)if(eligible[i]){
   part|=1<<i;
   for(let j=i+1;j<m;j++)if(eligible[j]&&!inds(closures[i]|closures[j])){
    jp[i]|=1<<j;jp[j]|=1<<i;den+=w[i]+w[j];fp++;
   }
 }
 return {w,m,at,J,R,M0,closures,eligible,jp,part,den,s,special,fp};
}
let system=0,forts=0,special=0,multi=0,edgeLift=0,badSeeds=0,tiedFlips=0;
for(let t=0;t<1600;t++){
 const B=4+rnd(7),A=B+rnd(4),g=Array.from({length:A+B},()=>new Set());
 const add=(i,j)=>{g[i].add(j);g[j].add(i);};
 for(let j=0;j+1<B;j+=2)if(rnd(5)!==0)add(A+j,A+j+1);
 if(t%3===0)for(let i=0;i<B;i++)for(let j=i+1;j<B;j++)if(rnd(11)===0)add(A+i,A+j);
 for(let i=0;i<A;i++){
  if(t%2===0){const p=2*rnd(B>>1);add(i,A+p);add(i,A+p+1);}
  for(let j=0;g[i].size<3;j++)add(i,A+rnd(B));
  for(let j=0;j<B;j++)if(rnd(13)===0)add(i,A+j);
 }
 const {w,m,at,J,R,M0,closures,eligible,jp,part,den,s,special:ns,fp}=compiler(A,B,g);
 system++;special+=ns;edgeLift+=fp;
 multi+=closures.filter((x,i)=>eligible[i]&&x!==(1<<i)).length;
 badSeeds+=eligible.filter(x=>!x).length;
 let best=0;
 for(let W=part;;W=(W-1)&part){
  if(!jp.some((p,i)=>(W>>i&1)&&(W&p))){
   let gone=0,weight=0;for(let i=0;i<m;i++)if(W>>i&1){gone|=closures[i];weight+=w[i];}
   best=Math.max(best,weight);
   assert(!(gone&M0));assert(J.every((q,i)=>!(gone>>i&1)||!(gone&q)));
   assert(R.every((q,i)=>!(gone>>i&1)||(gone&q)===q));
   const keep=Array.from({length:B},(_,i)=>i).filter(i=>at[i]<0||!(gone>>at[i]&1));
   if(keep.length){const F=new Set(keep.map(k=>A+k));for(let v=0;v<A+B;v++)if(!F.has(v))assert([...g[v]].filter(x=>F.has(x)).length!==1);forts++;}
  }
  if(!W)break;
 }
 assert(best*den>=s*s);
}
assert(special>0&&multi>0&&edgeLift>0&&badSeeds>0);
let profiles=0;
for(let h=24;h<=64;h+=4){
 const u=7*h/2,n=10*h+1;
 for(let x=0;x<=u;x++)for(let y=0;y<=u-x;y++)if(x+y>0){assert(u*(x+y)-2*x*y>2*(x+y));profiles++;}
 assert(1000*(2.25*h*h)<(7.5*h+6)*(320*h-468)); 
 assert(1000*(16*h*h)<(64*h+12)*(320*h-468));
 assert(25*h*h>Math.ceil((320*h-468)/1000)*(5*h+18));
 assert(1000*(h/2)>22*n&&1000*u>136*n);
}
console.log({systems:system,nonemptyForts:forts,specialRows:special,strictFeasibleClosures:multi,liftedPairs:edgeLift,invalidSeeds:badSeeds,cutProfiles:profiles});
