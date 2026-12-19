'use strict';
const assert = require('node:assert/strict');
const gcd=(a,b)=>b?gcd(b,a%b):a;
const degree=(q,p)=>[q.reduce((a,b)=>a+b,0),q[1]*p[0]+q[2]*p[1]+q[3]*p[2]];
const mask=q=>q.reduce((s,a,i)=>s|(a>0?1<<i:0),0);
const num=x=>x<0?0:x;
const result={curves:0,primes:0,composites:0,fibers:0,genericFibers:0,skippedFibers:0,graphGenerators:0,genericGraphGenerators:0,emptyPairs:0,genericEmptyPairs:0};
for(let b=3;b<=16;++b) for(let x=1;x<b;++x) for(let y=x+1;y<b;++y){
 if(gcd(gcd(x,y),b)!==1) continue;
 ++result.curves;
 const prime=Array.from({length:b-2},(_,i)=>i+2).every(d=>b%d!==0);
 ++result[prime?'primes':'composites'];
 const p=[x,y,b], cap=2*b, graph=new Map(), empties=new Map();
 for(let h=1;h<=cap;++h){
   const groups=Array.from({length:h*b+1},()=>[]);
   for(let a=0;a<=h;++a) for(let c=0;c+a<=h;++c) for(let d=0;d+c+a<=h;++d)
     groups[x*a+y*c+b*d].push(mask([h-a-c-d,a,c,d]));
   for(let s=0;s<groups.length;++s){
     const ms=groups[s];if(ms.length===0)continue;
     ++result.fibers;
     const skipped=[1,2,4,8].some(i=>ms.filter(m=>!(m&i)).length>1);
     ++result[skipped?'skippedFibers':'genericFibers'];
     const seen=new Set();let k=0;
     for(let j=0;j<ms.length;++j){
       if(seen.has(j))continue;
       ++k;seen.add(j);const fringe=[j];
       while(fringe.length){
         const i=fringe.pop();
         for(let l=0;l<ms.length;++l)if(!seen.has(l)&&(ms[l]&ms[i])){seen.add(l);fringe.push(l);}
       }
     }
     result.graphGenerators+=k-1;
     if(!skipped&&k>1){graph.set(h+','+s,k-1);result.genericGraphGenerators+=k-1;}
   }
 }
 // Enumerate lifted differences, up to sign, and reconstruct each translate's
 // complete fiber independently via an arithmetic line-congruence scan.
 for(let a=0;a<=cap;++a) for(let c=-cap;c<=cap;++c){
   if(a===0&&c<=0)continue;
   const w3=-(x*a+y*c)/b;if(w3!==Math.trunc(w3))continue;
   const w=[-a-c-w3,a,c,w3], q=w.map(num),[h,s]=degree(q,p);
   if(h>cap)continue;
   let total=0;const zero=[0,0,0,0];
   for(let i=0;i<=h;++i)for(let j=0;j<=h-i;++j){
     const z=s-x*i-y*j;
     if(z<0||z%b!==0||z/b>h-i-j)continue;
     const pt=[h-i-j-z/b,i,j,z/b];
     ++total;
     for(let ix=0;ix<4;++ix)zero[ix]+=(pt[ix]===0);
   }
   if(total!==2)continue;
   ++result.emptyPairs;
   if(zero.some(t=>t>1))continue;
   ++result.genericEmptyPairs;
   const key=h+','+s;empties.set(key,1+(empties.get(key)||0));
 }
 assert.deepEqual([...empties].sort(),[...graph].sort(),[x,y,b].join(','));
}
console.log(JSON.stringify(result));
