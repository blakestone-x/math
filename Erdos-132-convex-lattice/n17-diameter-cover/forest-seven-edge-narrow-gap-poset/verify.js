"use strict";
function digits(n,k){return Array.from({length:6},()=>{const d=n%k;n=Math.floor(n/k);return d;});}
function comparable(a,b){return a[0]<=b[0]&&a[1]<=b[1] || b[0]<=a[0]&&b[1]<=a[1];}
function longest(E){
 let max=0;
 for(let m=1;m<1<<E.length;m++){
  let ok=true, count=0;
  for(let i=0;i<E.length;i++)if(m>>i&1){
   count++;
   for(let j=0;j<i;j++)if((m>>j&1)&&!comparable(E[i],E[j]))ok=false;
  }
  if(ok)max=Math.max(max,count);
 }
 return max;
}
const words=[];for(let n=0;n<64;n++){
 const w=digits(n,2);
 if(!w.some((v,i)=>i>=2&&w[i-1]===v&&w[i-2]===v))words.push(w);
}
const C=new Map();
for(let k=3;k<=6;k++)for(let n=0;n<k**6;n++){
 const c=digits(n,k),cnt=Array(k).fill(0);for(const x of c)cnt[x]++;
 if(cnt.includes(0))continue;
 const key=[...cnt].sort((a,b)=>b-a).join("");
 const acc=C.get(key)??[0,0]; C.set(key,acc);
 for(const w of words){
  const L=w.reduce((a,b)=>a+b,0);
  const M=Math.max(...c.map((x,i)=>x+(w[i]?L:6-L)));
  const ids=new Set();
  for(let i=0;i<5;i++)if(w[i]!==w[i+1]) ids.add(k*Math.min(c[i],c[i+1])+Math.max(c[i],c[i+1]));
  const E=[...ids].map(v=>[Math.floor(v/k),v%k]);
  acc[Number(M+longest(E)<8)]++;
 }
}
console.log(words.length+" ordered staircase words.");
for(const [profile,[excluded,other]] of [...C].sort())console.log(profile+": "+excluded+" excluded, "+other+" not decided");
