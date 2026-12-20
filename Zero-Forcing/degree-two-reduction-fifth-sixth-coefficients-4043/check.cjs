"use strict";
const assert=require("node:assert/strict");
function stalledFailure(a,S){
 const full=(1<<a.length)-1;
 while(S!==full){
   let T=S;
   for(let i=0;i<a.length;++i)if((S>>i)&1){
     const w=a[i]&~S;
     if(w!==0&&(w&(w-1))===0)T|=w;
   }
   if(T===S)return true;
   S=T;
 }
 return false;
}
function quotient(a,q,n){
 const b=Array(n).fill(0);
 for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)
   if((a[i]>>j&1)&&q[i]!==q[j]){
     b[q[i]]|=1<<q[j];b[q[j]]|=1<<q[i];
   }
 return b;
}
function byRank(a,B,d){
 const m=a.length-d, r=Array(m+1).fill(0);
 for(let t=0;t<1<<m;t++) if(stalledFailure(a,B|(t<<d))){
   let j=0;for(let v=t;v;v&=v-1)j++;
   r[j]++;
 }
 return r;
}
let cases=0,bases=0,checks=0;
for(let n=3;n<=7;n++){
 const d=n-3,x=d,v=d+1,y=d+2,edges=[];
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(i!==v&&j!==v)edges.push([i,j]);
 const ids=Array.from({length:d},(_,i)=>i);
 for(let mask=0;mask<1<<edges.length;mask++){
   const a=Array(n).fill(0);const add=(i,j)=>{a[i]|=1<<j;a[j]|=1<<i;};
   add(x,v);add(v,y);
   edges.forEach(([i,j],k)=>{if(mask>>k&1)add(i,j);});
   const H=quotient(a,[...ids,d,d,d+1],n-1),J=quotient(a,[...ids,d,d,d],n-2);
   cases++;
   for(let B=0;B<1<<d;B++){
     const g=byRank(a,B,d),h=byRank(H,B,d),j=byRank(J,B,d);bases++;
     for(let i=0;i<=3;i++){
       assert(g[i]>=(h[i]||0)+(j[i-1]||0));checks++;
     }
   }
 }
}
assert.equal(cases,33866);assert.equal(bases,532754);
const C=(n,k)=>{if(n<k)return 0;let s=1;for(let i=1;i<=k;i++)s=s*(n-i+1)/i;return s;};
let seq=Array.from({length:5},(_,i)=>{const n=14+i;return C(n,5)-C(n-6,5)-3*n*C(n-4,2);});
const co=[];while(seq.length){co.push(seq[0]);seq=seq.slice(1).map((x,i)=>x-seq[i]);}
assert.equal(JSON.stringify(co),JSON.stringify([56,346,200,54,6]));
let r6=Array.from({length:6},(_,i)=>{const n=19+i;return C(n,6)-C(n-7,6)-3*n*C(n-4,3);});
const d6=[];while(r6.length){d6.push(r6[0]);r6=r6.slice(1).map((x,i)=>x-r6[i]);}
assert.equal(JSON.stringify(d6),JSON.stringify([273,3171,1806,548,93,7]));
for(const [n,c] of [[16,10],[17,12],[18,16]])assert(c*3*C(n-4,3)+(n-c)*4*C(n-5,2)<=C(n,6)-C(n-7,6));
assert.equal(JSON.stringify([8,9,10].map(s=>Math.min(...[2,3].map(a=>C(s-a,5)+a*C(s-a-1,4))))),JSON.stringify([4,21,66]));
console.log({cases,bases,checks,co,d6});
