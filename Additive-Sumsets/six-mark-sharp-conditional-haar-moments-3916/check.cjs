"use strict";
let rank=0, fibers=0, supports24=0,supports33=0,pairs=0,checkedMonomials=0;
const gcd=(a,b)=>b?gcd(b,a%b):a;
const comb=(n,k,fn,start=0,a=[])=>{if(!k){fn(a.slice());return;}for(let i=start;i<=n-k;i++)comb(n,k-1,fn,i+1,[...a,i]);};
const subs=(a,b)=>a.map((v,i)=>v-b[i]);
const sum=(a)=>a.reduce((x,y)=>x+y,0);
for(let b=9;b<=42;b++){
  for(let z=0;z<22;z++){
    let rng=((b*313+z*2459)^115971)>>>0;
    const draw=()=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng;};
    const ss=new Set();while(ss.size<4)ss.add(1+(draw()%(b-1)));
    const W=[0,...Array.from(ss).sort((x,y)=>x-y),b];
    if(W.reduce(gcd)!==1)continue;
    const F=[W.slice(1,5).map(w=>-(b-w)),...[0,1,2,3].map(i=>[0,1,2,3].map(j=>i===j?b:0)),W.slice(1,5).map(w=>-w)];
    const det=(A)=>A.length===1?A[0][0]:sum(A[0].map((v,i)=>(i%2?-1:1)*v*det(A.slice(1).map(r=>r.filter((v,j)=>i!==j)))));
    comb(6,4,I=>{if(det(I.map(i=>F[i]))===0)throw Error("distinct-row rank");rank++;});
    const bySign=new Map();
    for(let H=1;H<=7;H++){
      const groups=new Map();const go=(i,r,w,arr)=>{
        if(i===5){const key=w+r*b,s=groups.get(key)||[];s.push([...arr,r]);groups.set(key,s);checkedMonomials++;return;}
        for(let a=0;a<=r;a++)go(i+1,r-a,w+a*W[i],[...arr,a]);
      };go(0,H,0,[]);
      for(const group of groups.values()){
        if(group.length!==2)continue;
        const [x,y]=group,v=subs(x,y);
        if(v.some((d,i)=>d===0||x[i]*y[i]!==0))continue;
        fibers++; const pos=v.filter(a=>a>0).length;
        if(pos===3)supports33++;
        if(pos===2||pos===4)supports24++;
        for(const [a,c] of [[x,y],[y,x]]){const key=a.map(t=>t>0?1:0).join(""),L=bySign.get(key)||[];for(const u of L){if(a.every((t,i)=>t<=u[i])||a.every((t,i)=>t>=u[i]))throw Error("antichain");pairs++;}L.push(a);bySign.set(key,L);}
      }
    }
  }
}
console.log({rank,checkedMonomials,fibers,supports24,supports33,pairs});