"use strict";
// Simultaneous exact gap scorer; dense patterns by cardinality and largest selected label.
// All subset masks and their transitions are integers; m<=28.
const pc16=new Uint8Array(65536);for(let i=1;i<65536;i++)pc16[i]=1+pc16[i&(i-1)];
const pop=x=>pc16[x&65535]+pc16[x>>>16];
const bitpos=x=>31-Math.clz32(x);
const next=s=>{const lo=s&-s,y=s+lo;return y|(((y^s)>>>2)>>>bitpos(lo));};
function scoreBound(p,gaps,parentScore,threshold) {
 const m=p.length,N=1<<m,all=(1<<(m+1))-1,slot=new Int32Array(m),left=new Int32Array(m);
 let pre=0;
 for(let j=0;j<m;j++){const v=p[j]-1;slot[v]=j;left[v]=pre;pre|=1<<v;}
 const b=m>>1,L=new Int32Array(1<<b),H=new Int32Array(1<<(m-b));
 for(let i=1;i<L.length;i++)L[i]=L[i&(i-1)]|1<<slot[bitpos(i&-i)];
 for(let i=1;i<H.length;i++)H[i]=H[i&(i-1)]|1<<slot[b+bitpos(i&-i)];
 const preMasks=gaps.map(g=>p.slice(0,g).reduce((a,b)=>a|1<<(b-1),0));
 const gbits=gaps.map(g=>1<<g);
 const out=[],active=gaps.map((_,i)=>i),partial=gaps.map(()=>0);let remaining=N,activeMask=gbits.reduce((a,b)=>a|b,0);
 const OC=0x80000000;
 let nc=1,ids=new Uint32Array(1),binom=1;
 for(let k=0;k<=m;k++){
   const w=k+1,first=(1<<k)-1;
   let tr=new Uint32Array(nc*w),children=0,j=0;
   const count=binom*(m-k)/(k+1);
   let nextIds=new Uint32Array(count);
   if(!k){
     if(m){tr[0]=1;children=1;}
   }else{
     // Fixed top v: the k-subsets of [0,v) are the initial segment of the
     // previous layer. Their IDs and the complete new layer stream in order.
     for(let v=k;v<m;v++){
       const end=1<<v,mask=left[v];let a=0;
       for(let s=first;s<end;s=next(s)){
         const t=ids[a++]*w+pop(s&mask);
         let hit=tr[t];if(!hit)tr[t]=hit=++children;
         nextIds[j++]=hit-1;
       }
     }
   }
   if(j!==count&&k)throw Error("layer subset count");
   for(let t=0;t<tr.length;t++)if(tr[t])tr[t]=OC;
   let i=0;
   for(let s=first;s<N;s=k?next(s):N){
     const base=ids[i++]*w;
     if(active.length>k){
       let h=L[s&(L.length-1)]|H[s>>>b],j0=0,a=base;
       while(h){const bit=h&-h,j=bitpos(bit),t=a++,cover=activeMask&((2<<j)-(1<<j0));
         if(cover&&tr[t]!==OC)tr[t]|=cover;
         j0=j+1;h^=bit;
       }
       const cover=activeMask&(all^((1<<j0)-1));
       if(cover&&tr[a]!==OC)tr[a]|=cover;
     }else{
       for(let ix=0;ix<active.length;ix++){
        const u=active[ix],t=base+pop(s&preMasks[u]);
        if(tr[t]!==OC)tr[t]|=gbits[u];
       }
     }
   }
   if(i!==binom)throw Error("layer read count");
   const planes=new Int32Array(32);
   for(let t=0;t<tr.length;t++){
      let mask=tr[t];if(!mask||mask===OC)continue;
      let i=0;while(mask){const h=planes[i];planes[i++]=h^mask;mask=h&mask;}
   }
   remaining-=binom;
   for(let ix=active.length-1;ix>=0;ix--){
    const u=active[ix],g=gaps[u];
    let hits=0;for(let i=0;i<32;i++)if(planes[i]&(1<<g))hits+=2**i;
    partial[u]+=hits;
    const scoreUpper=parentScore+partial[u]+remaining;
    if(scoreUpper<threshold||k===m){out.push({g,k,scoreUpper,exact:(k===m)});active.splice(ix,1);activeMask^=gbits[u];}
   }
   if(!active.length)return out;
   nc=children;ids=nextIds;binom=count;const large=tr.length>2**24;
   tr=null;nextIds=null;
   if(global.gc&&large)global.gc();
 }
 return out;
}
function literal(p){const a=Array.from({length:p.length},()=>new Set());for(let s=1;s<2**p.length;s++){let w=p.filter((x,j)=>s&(1<<j)),o=w.slice().sort((x,y)=>x-y);a[w.length-1].add(w.map(x=>o.indexOf(x)).join());}return a.map(v=>v.size);}
const parent=[9,22,14,1,27,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17],parentScores=[187768870,186252300,184961114,180236174,181056547,181649877,182587949,187074356,187414167,186259479,183423448,186609790,185372449,187011130,185394684,185198108,186044606,187316705,185105037,183152359,182598905,182378818,182867745,184741488,187256895,186241469,184498847,185329060],low=Array.from({length:28},(_,j)=>j).filter(e=>e!==0&&e!==11),threshold=382856256;
function bound(c){const u=parent.slice(c).concat(parent.slice(0,c));
 const gaps=low.flatMap(e=>e===c?[0,parent.length]:[(e-c+parent.length)%parent.length]);
 const t=Date.now(),a=scoreBound(u,gaps,parentScores[c],threshold);
 if(a.length!==gaps.length)throw Error("missing bounds");
 console.log(JSON.stringify({c,sec:(Date.now()-t)/1000,upper:Math.max(...a.map(x=>x.scoreUpper)),bounds:a.map(x=>({...x,e:(c+x.g)%28}))}));
 if(global.gc)global.gc();
}

function testBound(){
 let checked=0;
 for(let m=2;m<=6;m++){
  const p=Array.from({length:m},(_,i)=>i+1);
  function rec(q,rem){if(rem.length){for(const v of rem)rec(q.concat(v),rem.filter(x=>x!==v));return;}
   let s=literal(q).reduce((a,b)=>a+b,0);
   const g=q.map((_,i)=>i).concat(m);
   const target=g.map(j=>literal(q.slice(0,j).concat(m+1,q.slice(j))).reduce((a,b)=>a+b,0));
   for(const threshold of [0,Math.floor(Math.max(...target)/2),Math.max(...target),Math.max(...target)+1,2**(m+1)]){
    const a=scoreBound(q,g,s,threshold);
    for(const x of a){if(x.scoreUpper<target[x.g]||x.exact&&x.scoreUpper!==target[x.g]||!x.exact&&x.scoreUpper>=threshold)
      throw Error("subset bound mismatch "+[q,x.g,threshold]);checked++;}
   }
  }
  rec([],p);
 }
 console.log("literal upper-bound checks",checked);
}

function summarize(files){
 const fs=require("node:fs");
 const rows=files.flatMap(f=>fs.readFileSync(f,"utf8").trim().split(/\r?\n/).filter(Boolean).map(x=>JSON.parse(x)));
 const cuts=new Set(),coords=new Set(),active=[];
 let maxRetired=-Infinity,maxK=0;
 for(const r of rows){
  if(!Number.isInteger(r.c)||r.c<0||r.c>=28||cuts.has(r.c))throw Error("bad or repeated cut "+r.c);
  cuts.add(r.c);
  for(const b of r.bounds){
   const key=r.c*29+b.g;
   if(!Number.isInteger(b.g)||b.g<0||b.g>=29||coords.has(key)||
      b.e!==(r.c+b.g)%28||b.e===0||b.e===11||
      !Number.isInteger(b.scoreUpper)||!Number.isInteger(b.k)||b.k<0||b.k>28||
      b.exact!==(b.k===28)||!b.exact&&b.scoreUpper>=threshold)throw Error("bad certificate record "+[r.c,b.g]);
   coords.add(key);maxK=Math.max(maxK,b.k);
   if(b.exact&&b.scoreUpper>=threshold)active.push({...b,c:r.c});
   else maxRetired=Math.max(maxRetired,b.scoreUpper);
  }
 }
 if(cuts.size!==28||coords.size!==26*29)throw Error("coverage "+[cuts.size,coords.size]);
 console.log({cuts:cuts.size,nonexceptionalCandidates:coords.size,maxRetired,maxK,active});
}

if(require.main===module){
 const [mode,...args]=process.argv.slice(2);
 if(mode==="audit")testBound();
 else if(mode==="summarize")summarize(args);
 else if(mode==="cut"){for(const c of args.map(Number)){if(!Number.isInteger(c)||c<0||c>=28)throw Error("cut range");bound(c);}}
 else if(mode==="shard"){const [i,n]=args.map(Number);if(!Number.isInteger(i)||!Number.isInteger(n)||i<0||i>=n||n>28)throw Error("shard range");for(let c=i;c<28;c+=n)bound(c);}
 else if(mode==="full"){for(let c=0;c<28;c++)bound(c);}
 else throw Error("choose audit, cut, full, shard, summarize");
}
