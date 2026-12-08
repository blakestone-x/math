"use strict";
// Exact simultaneous gap-scoring and an independent small-case literal check.
function breadth(p,cyc=false){let n=p.length,b=Infinity; for(let i=0;i<n;i++)for(let j=0;j<i;j++){let d=i-j;b=Math.min(b,(cyc?Math.min(d,n-d):d)+Math.abs(p[i]-p[j]))}return b}
function multi(p){let n=p.length,N=1<<n,full=(1<<(n+1))-1,idx=x=>31-Math.clz32(x),pop=new Uint8Array(N);for(let s=1;s<N;s++)pop[s]=pop[s&(s-1)]+1;
let c=1,f=1,cap=[];for(let k=0;k<=n;k++){if(k){c=Math.round(c*(n-k+1)/k);f*=k}cap.push(Math.min(c,f))}
let tr=cap.map((v,k)=>new Uint32Array(v*(k+1))),g=cap.map((v,k)=>new Uint32Array(v*(k+1))),cnt=new Uint32Array(n+1),ids=new Uint32Array(N),pos=new Uint32Array(N),order=p.map((v,i)=>i).sort((a,b)=>p[a]-p[b]);cnt[0]=1;
// Enumerate subsets of VALUES. pos[s] records their POSITIONS.
for(let s=1;s<N;s++){let v=idx(s),prev=s^(1<<v),j=order[v],pp=pos[prev],k=pop[prev],t=(k+1)*ids[prev]+pop[pp&((1<<j)-1)];pos[s]=pp^(1<<j);let x=tr[k][t];if(!x)tr[k][t]=x=++cnt[k+1];ids[s]=x-1}
for(let s=0;s<N;s++){let k=pop[s],t=(k+1)*ids[s],lo=0,r=0;for(let h=pos[s];h;h&=h-1){let j=idx(h&-h);if(!tr[k][t+r])g[k][t+r]|=(1<<(j+1))-(1<<lo);lo=j+1;r++}if(!tr[k][t+r])g[k][t+r]|=full^((1<<lo)-1)}
let out=Array.from({length:n+1},()=>Array.from(cnt.slice(1)).concat(0));for(let k=0;k<=n;k++)for(let t=0;t<(k+1)*cnt[k];t++)for(let h=g[k][t];h;h&=h-1)out[idx(h&-h)][k]++;return out}
function literal(p) {
  const out=Array.from({length:p.length},()=>new Set());
  for(let m=1;m<1<<p.length;m++){
    const arr=p.filter((_,i)=>m&(1<<i));
    const sorted=[...arr].sort((a,b)=>a-b);
    out[arr.length-1].add(arr.map(x=>sorted.indexOf(x)).join(","));
  }
  return out.map(s=>s.size);
}
let cases=0,seed=3;
for(let n=1;n<=8;n++)for(let repeat=0;repeat<4;repeat++){
  const p=Array.from({length:n},(_,i)=>i+1);
  for(let i=n-1;i>0;i--){seed=(Math.imul(seed,1664525)+1013904223)>>>0;const j=seed%(i+1);[p[i],p[j]]=[p[j],p[i]];}
  const scores=multi(p);
  for(let gap=0;gap<=n;gap++){
    const v=literal(p.slice(0,gap).concat([n+1],p.slice(gap)));
    if(String(v)!==String(scores[gap]))throw Error("different exact profiles");
    cases++;
  }
}
console.log("literal profile checks: "+cases);
let p=[13,5,18,10,2,15,7,20,12,4,17,9,14,1,6,19,11,16,3,8];
const expectedRows=[[16,3,8,21,13,5,18,10,2,15,7,20,12,4,17,9,14,1,6,19,11],[16,3,8,21,13,5,18,10,2,15,7,20,12,4,17,9,22,14,1,6,19,11],[16,3,8,21,13,5,18,10,23,2,15,7,20,12,4,17,9,22,14,1,6,19,11]];
const expected=[[1262643,1255493,1134448,5,5],[2605580,2588849,2323564,6,5],[5328582,5310795,4754709,6,5]];
function cmp(a,b){for(let i=0;i<a.length;i++)if(a[i]!=b[i])return a[i]-b[i];return 0}
for(let n=21;n<=23;n++){
  const all=[];
  for(let c=0;c<p.length;c++){
    const u=p.slice(c).concat(p.slice(0,c)),hs=multi(u);
    for(let j=0;j<n;j++){
      const q=u.slice(0,j).concat([n],u.slice(j)),h=hs[j];
      all.push({q,h,s:h.reduce((a,b)=>a+b),bl:breadth(q),bc:breadth(q,true)});
    }
  }
  all.sort((a,b)=>b.s-a.s||cmp(a.q,b.q));p=all[0].q;
  const winner=all[0],second=all[1].s,linearBad=all.find(x=>x.bl<4).s,circularBad=all.find(x=>x.bc<4)?.s;
  const actual=[winner.s,second,linearBad,winner.bl,winner.bc];
  if(String(p)!==String(expectedRows[n-21])||String(actual)!==String(expected[n-21]))throw Error("unexpected row "+n);
  console.log(JSON.stringify({n,candidates:all.length,winner,second,linearBad,circularBad}));
}
