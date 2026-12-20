"use strict";
const assert=require("node:assert/strict");
function brute(a,g){
  const z=new Set();
  function f(j,r){
    r=r.filter(Boolean).sort((x,y)=>x-y);
    if(!r.length)return true;
    if(j<0)return false;
    if(r.reduce((x,y)=>x+y,0)>a.slice(0,j+1).reduce((x,y)=>x+y,0))return false;
    const k=j+"|"+r;
    if(z.has(k))return false;
    z.add(k);
    for(let b=0;b<r.length;b++)if(!b||r[b]!==r[b-1]){
      const q=r.slice();q[b]=Math.max(0,q[b]-a[j]);
      if(f(j-1,q))return true;
    }
    return f(j-1,r);
  }
  return f(a.length-1,g);
}
function bound(t,b,h){
 const C=Math.max(2*t+4*b+2*h-3,8*b+4*h-5);
 return (b-1)*(C-1);
}
function verifyConstruction(t,m,holes,g){
 const a=Array.from({length:m},(_,i)=>i+1).filter(j=>!holes.includes(j)).map(j=>2*(t+j)-1),r=g.slice(),p=r.map(()=>[]);
 const put=(b,k)=>{p[b].push(a[k]);r[b]=Math.max(0,r[b]-a[k]);a.splice(k,1);};
 while(a.length){
  const j=a.length-1,i=r.findIndex(x=>x>=a[j]);if(i<0)break;put(i,j);
 }
 const active=r.map((x,i)=>x?i:-1).filter(i=>i>=0),C=Math.max(2*t+4*g.length+2*holes.length-3,8*g.length+4*holes.length-5);
 if(!active.length)return;
 assert(a.length>0);
 if(a.at(-1)>C){
  assert(2*active.length<=a.length);assert(2*a[a.length-2*active.length]>=a.at(-1));
  for(const i of active){put(i,a.length-1);if(r[i])put(i,a.length-1);}
 }else{
  for(const i of active)while(r[i]){assert(a.length>0);put(i,a.length-1);}
 }
 assert(r.every(x=>x===0));
 assert.equal(new Set(p.flat()).size,p.flat().length);
 p.forEach((x,i)=>assert(x.reduce((u,v)=>u+v,0)>=g[i]));
}
let seed=170173;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let exact=0,guarantee=0;
for(let trial=0;trial<12000;trial++){
 const t=rand(24),m=rand(12),b=1+rand(5),Q=1+rand(4);
 const holes=[];
 for(let j=1;j<=m;j++)if(rand(5)===0)holes.push(j);
 const a=Array.from({length:m},(_,i)=>i+1).filter(j=>!holes.includes(j)).map(j=>2*(t+j)-1);
 const g=Array.from({length:b},()=>1+rand(Q*(2*t+1)));
 if(a.reduce((x,y)=>x+y,0)-g.reduce((x,y)=>x+y,0)>=bound(t,b,holes.length)){verifyConstruction(t,m,holes,g);guarantee++;}
 assert.equal(brute(a,g),brute(a.slice(Math.max(0,a.length-b*Q)),g));exact++;
}
let barriers=0;
for(let t=1;t<=20;t++)for(let b=2;b<=5;b++)for(let h=0;h<=3;h++){
 const a=Array.from({length:b-1},(_,i)=>2*(t+h+i+1)-1),g=Array(b).fill(1);
 assert(!brute(a,g));
 assert.equal(a.reduce((x,y)=>x+y,0)-b,(b-1)*(2*t+2*h+b-1)-b);
 barriers++;
}
console.log({exact,guarantee,barriers});

