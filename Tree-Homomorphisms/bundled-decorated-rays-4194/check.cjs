'use strict';
const a=require('node:assert/strict');
let walks=0, intervals=0, clips=0, checks=0, cancel=0;
let state=104729;
function rnd(z){state=(Math.imul(1103515245,state)+12345)>>>0;return state%z;}
for(let m=3;m<=39;m+=2) for(let L=1;L<=55;L++) for(let d=2;d<=Math.min(m-1,2*Math.ceil(L/2));d+=2) {
 const b=1+rnd(5), W=2+rnd(17), w=Array.from({length:L},(_,j)=>j<L-d+1?1+rnd(500):1+rnd(W));
 const M=Array(m).fill(0), K=Array(m+1).fill(0);
 for(const i of [...Array(m-1)].map((_,u)=>u+1)){
   const dir=i%2?1:-1, j=dir>0?Math.min(m,i+d):Math.max(0,i-d), l=Math.abs(i-j), base=dir>0?i:i-1;
   const x=(L%2)?i+dir:i, spare=L-Math.abs(x-j);
   a(spare>=0&&spare%2===0); a(l>0&&l%2===0);
   if(l<d)clips++;
   let c=x;const hit=Array(m).fill(0);
   for(let r=0;r<L;r++){
     const nc=r<spare? (c===i?i+dir:i):c+dir;
     const e=Math.min(c,nc);a(e>=0&&e<m);hit[e]+=b*w[r];c=nc;
   }
   a.equal(c,j);hit[base]-=b*w.reduce((s,v)=>s+v,0);a.equal(hit.reduce((s,v)=>s+v,0),0);
   for(const e of [...Array(m)].map((_,x)=>x)){
     if(e===base)a(hit[e]<=0&&hit[e]>=-b*(d-1)*W);
     else if(e>=Math.min(i,j)&&e<Math.max(i,j)) {a(hit[e]>0&&hit[e]<=b*W);intervals++;}
     else a.equal(hit[e],0);
     M[e]+=Math.abs(hit[e]);checks++;
   }
   let count=1,k=i;while(k-dir*d>0&&k-dir*d<m){count++;k-=dir*d;}
   K[i]=count;a(d*count<=2*m);walks++;
 }
 a(M.every(z=>z<=3*b*d*W));
}
let examples=0;
for(let m=200000001;m<210000001;m+=777776){
 const r=Math.ceil(Math.sqrt(m)), L=96*r, P=Math.ceil(m**.25);
 if(2*L>=m)continue;
 const hits=new Map();
 for(let i=P;i+1<=L-1;i+=P){a(!hits.has(i+1));hits.set(i+1,[1,-1,4]);}
 for(const [index,[j1,j2,w]] of hits){a.equal(j1+j2,0);a(index>=2&&index<L&&w<=4);cancel++;}
 const leaves=2*r*(1+Math.floor((L-2)/P)),d=Math.min(m-1,2*Math.ceil(L/2));
 a(2*r*d>=16*m);a(2*r*L>=96*m);a(leaves<2*m-2);examples++;
}
console.log({walks,intervals,clips,checks,cancel,examples});
