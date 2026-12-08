"use strict";
const pc16=new Uint8Array(65536);for(let i=1;i<65536;i++)pc16[i]=1+pc16[i&(i-1)];
const pc=x=>pc16[x&65535]+pc16[x>>>16],msb=x=>31-Math.clz32(x),lsb=x=>msb(x&-x);
function next(s){const b=s&-s,y=s+b;return y|(((y^s)>>>2)>>>lsb(b));}
// Returns per-cut rows of exact distinct pattern counts. Cut c starts at q[c].
function cyclicScore(q){
 const n=q.length,N=2**n,pos=new Int32Array(n);
 const arcs=Array.from({length:n},()=>new Int32Array(n));
 const between=Array.from({length:n},()=>new Int32Array(n));
 for(let j=0;j<n;j++)pos[q[j]-1]=j;
 for(let y=0;y<n;y++)for(let x=0;x<n;x++){
  let c=y,arc=0;do{c=(c+1)%n;arc|=1<<c;}while(c!==x);
  arcs[y][x]=arc;
  let from=pos[y],to=pos[x],mask=0;
  for(let j=from;j!==to;j=(j+1)%n)mask|=1<<(q[j]-1);
  between[y][x]=mask;
 }
 const b=n>>1,lowPos=new Int32Array(1<<b),hiPos=new Int32Array(1<<(n-b));
 for(let s=1;s<lowPos.length;s++)lowPos[s]=lowPos[s&(s-1)]|1<<pos[lsb(s)];
 for(let s=1;s<hiPos.length;s++)hiPos[s]=hiPos[s&(s-1)]|1<<pos[b+lsb(s)];
 const profile=Array.from({length:n},()=>Array(n).fill(1));
 let prior=1,binom=n,ids=new Uint32Array(n);
 for(let k=2;k<=n;k++){
  const width=k-1,start=2**k-1;
  let trans=new Uint32Array(prior*width),count=0;
  const first=(1<<(k-1))-1, countMasks=binom*(n-k+1)/k, nextIds=new Uint32Array(countMasks);
  let ix=0;
  for(let v=k-1;v<n;v++){
   const stop=1<<v;let j=0;
   for(let pre=first;pre<stop;pre=next(pre)){
    const gap=pc(pre&between[lsb(pre)][v])-1, at=ids[j++]*width+gap;
    let t=trans[at];if(!t)trans[at]=t=++count;
    nextIds[ix++]=t-1;
   }
  }
  if(ix!==countMasks)throw Error("cyclic dense cardinality");
  ids=nextIds;binom=countMasks;
  trans=null;
  if(global.gc&&prior*width>=2**24)global.gc();
  let support=new Int32Array(count*k);
  ix=0;
  for(let s=start;s<N;s=next(s)){
   const mask=lowPos[s&(lowPos.length-1)]|hiPos[s>>>b],anchor=pos[lsb(s)];
   let left=mask&((1<<anchor)-1),suffix=mask^left,prev=msb(left||mask),off=ids[ix++]*k;
   while(suffix){const x=lsb(suffix);support[off++]|=arcs[prev][x];prev=x;suffix&=suffix-1;}
   while(left){const x=lsb(left);support[off++]|=arcs[prev][x];prev=x;left&=left-1;}
  }
  const planes=new Int32Array(32);
  for(let t=0;t<support.length;t++){
   let cover=support[t],i=0;
   while(cover){const h=planes[i];planes[i++]=h^cover;cover&=h;}
  }
  for(let c=0;c<n;c++){let x=0;for(let j=0;j<32;j++)if(planes[j]&(1<<c))x+=2**j;profile[c][k-1]=x;}
  support=null;
  if(global.gc&&count*k>=2**24)global.gc();
  prior=count;
 }
 return profile;
}
function literal(q){const a=Array.from({length:q.length},()=>new Set());for(let s=1;s<2**q.length;s++){const w=q.filter((x,i)=>s&(1<<i)),v=w.slice().sort((a,b)=>a-b);a[w.length-1].add(w.map(x=>v.indexOf(x)).join());}return a.map(x=>x.size);}
function audit(){let count=0;function rec(p,r){if(r.length){for(const v of r)rec([...p,v],r.filter(x=>x!==v));return;}const a=cyclicScore(p);for(let c=0;c<p.length;c++){const q=p.slice(c).concat(p.slice(0,c));if(String(a[c])!==String(literal(q)))throw Error("cyclic score mismatch "+q);count++;}}
for(let n=1;n<=6;n++)rec([],Array.from({length:n},(_,j)=>j+1));console.log("literal rotation profiles",count);}


const p=[9,22,14,1,27,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17];
function computeEdge(e){
 const t=Date.now(),q=p.slice(0,e).concat(29,p.slice(e)),profiles=cyclicScore(q);
 const rs=profiles.map((h,t)=>{
  const first=q[t],c=first===29?e:p.indexOf(first),g=first===29?0:(e-c+28)%28||28;
  const word=q.slice(t).concat(q.slice(0,t)),s=h.reduce((a,b)=>a+b,0);
  return {c,g,s,h,word};
 }).sort((a,b)=>b.s-a.s);
 if(global.gc)global.gc();
 return {e,ms:Date.now()-t,n:rs.length,first:rs[0],second:rs[1],ss:rs.map(x=>[x.c,x.g,x.s])};
}

const pop=pc, bitpos=msb;

// Independent single-word scorer. It grows patterns by their rightmost
// POSITION (not by maximum VALUE), then exact-ranks observed keys in a bitset.
function directDense(q){
 const n=q.length,lt=new Int32Array(n),h=[];
 for(let j=0;j<n;j++)for(let i=0;i<j;i++)if(q[i]<q[j])lt[j]|=1<<i;
 let prior=1,countMasks=1,ids=new Uint32Array(1);
 for(let k=1;k<=n;k++){
  const keys=k*prior,bins=Math.ceil(keys/32),words=new Uint32Array(bins);
  const first=(1<<(k-1))-1;
  for(let j=k-1;j<n;j++){
   let a=0,end=1<<j,mask=lt[j];
   for(let s=first;s<end;s=first?next(s):end){
    const t=k*ids[a++]+pop(s&mask);
    words[t>>>5]|=1<<(t&31);
   }
  }
  const pre=new Uint32Array(bins);let count=0;
  for(let j=0;j<bins;j++){pre[j]=count;count+=pop(words[j]);}
  countMasks=countMasks*(n-k+1)/k;
  const forward=new Uint32Array(countMasks);
  let i=0;
  for(let j=k-1;j<n;j++){
   let a=0,end=1<<j,mask=lt[j];
   for(let s=first;s<end;s=first?next(s):end){
    const t=k*ids[a++]+pop(s&mask),w=t>>>5;
    forward[i++]=pre[w]+pop(words[w]&((1<<(t&31))-1));
   }
  }
  if(i!==countMasks)throw Error("direct dense cardinality");
  ids=forward;prior=count;h.push(count);
 }
 return h;
}

const expected0=[[8,20,380196992],[24,4,380107069],[17,11,379931556],[13,15,379462416],[7,21,379307743],[11,17,378734055],[9,19,377933764],[16,12,377559516],[14,14,376264667],[12,16,376189622],[25,3,376184795],[23,5,376133976],[18,10,375835338],[15,13,375770908],[26,2,374251510],[2,26,373849288],[1,27,373389135],[22,6,373283863],[27,1,373099402],[0,0,372606156],[19,9,372478123],[10,18,372288319],[0,28,372228582],[20,8,371317962],[21,7,371069588],[6,22,370525118],[4,24,370339488],[5,23,368580111],[3,25,368070729]];
const expected11=[[0,11,382856256],[24,15,382327803],[17,22,381763508],[7,4,381126437],[13,26,380462644],[25,14,380314071],[1,10,379921240],[8,3,379807579],[14,25,379399600],[16,23,379016020],[27,12,378124798],[23,16,377574427],[2,9,377569089],[18,21,377548988],[9,2,377445941],[26,13,376411187],[15,24,376027275],[12,27,374420084],[19,20,373980504],[22,17,373908703],[6,5,373066179],[20,19,372841571],[21,18,372687109],[5,6,372006399],[11,28,371616559],[11,0,370588442],[4,7,369816490],[10,1,368776024],[3,8,368204215]];
const challenger={"c":0,"g":12,"s":380335212,"h":[1,2,6,24,120,720,5040,40238,338176,2255027,9206428,23412752,41894243,57901124,65139569,61333766,49059179,33591114,19743720,9951366,4281535,1559539,474930,118752,23751,3654,406,29,1],"q":[9,22,14,1,27,6,19,11,24,16,3,8,29,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17],"b":6,"bc":6};
function confirmEdge(e){
 const r=computeEdge(e);
 if(e===0 && (String(r.ss)!==String(expected0)||r.first.s!==380196992||r.n!==29))
  throw Error("edge 0 exact matrix mismatch");
 if(e===11 && (String(r.ss)!==String(expected11)||r.first.s!==382856256||r.n!==29))
  throw Error("edge 11 exact matrix mismatch");
 console.log(JSON.stringify(r));
}
function confirmChallenge(){
 const h=directDense(challenger.q);
 if(String(h)!==String(challenger.h)||h.reduce((a,b)=>a+b,0)!==380335212)throw Error("challenger profile mismatch");
 console.log("collision-free cut 0 / slot 12",380335212,h.join(","));
}
if(require.main===module){
 const [mode="challenge",...args]=process.argv.slice(2);
 if(mode==="audit")audit();
 else if(mode==="challenge")confirmChallenge();
 else if(mode==="edge"){for(const e of args.map(Number)){if(!Number.isInteger(e)||e<0||e>=28)throw Error("invalid circular edge");confirmEdge(e);}}
 else if(mode==="proof"){confirmChallenge();confirmEdge(0);confirmEdge(11);}
 else throw Error("mode: audit, challenge, edge, or proof");
}
