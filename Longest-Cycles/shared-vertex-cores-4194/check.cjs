'use strict';
const a=require('node:assert/strict');
let seed=212153;
const rnd=n=>{seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed%n;};
function maximumPairs(q,tr){
 let dp=new Set([0]);
 for(const [x,y,z] of tr){
  const opts=[0,(1<<x)|(1<<y),(1<<x)|(1<<z),(1<<y)|(1<<z)],next=new Set();
  for(const s of dp)for(const b of opts)if(!(s&b))next.add(s|b);
  dp=next;
 }
 let max=0, opt=new Set();
 for(let s of dp){
  let c=0;for(let t=s;t;t&=t-1)c++;
  if(c>max){max=c;opt=new Set();}
  if(c===max)opt.add(((1<<q)-1)^s);
 }
 return [q-max,opt];
}
let profiles=0,marks=0;
for(let trial=0;trial<180;trial++){
 const v=1+rnd(5), E=[];
 for(let i=1;i<v;i++)E.push([i,rnd(i)]);
 if(v>1){ const t=rnd(4);for(let j=0;j<t;j++){let x=rnd(v),y=rnd(v-1);if(y>=x)y++;E.push([x,y]);}}
 let q=v;const tr=E.map(([x,y])=>[x,y,q++]);
 let p=v===1?2:rnd(3);
 // Ensure that all putative shared vertices really have incidence degree >=2.
 for(let i=0;i<v;i++){
  let deg=E.filter(([x,y])=>x===i||y===i).length;
  while(deg++<2){tr.push([i,q++,q++]);}
 }
 for(let j=0;j<p;j++)tr.push([rnd(v),q++,q++]);
 a(q<31);
 const [def,opt]=maximumPairs(q,tr);
 a.equal(def,Math.abs(v-E.length));
 if(E.length===v-1){for(let j=0;j<q;j++){a(opt.has(1<<j));marks++;}}
 else for(const mask of opt){
  a.equal(mask & ((1<<v)-1),0);
  a.equal(mask>>(v+E.length),0);
  const nb=Array.from({length:v},()=>[]);
  E.forEach(([x,y],i)=>{if(!(mask>>(v+i)&1)){nb[x].push(y);nb[y].push(x);}});
  const seen=new Set();
  for(let x=0;x<v;x++)if(!seen.has(x)){
   let n=0,m=0;const queue=[x];seen.add(x);
   for(let j=0;j<queue.length;j++){
    n++;m+=nb[queue[j]].length;for(const y of nb[queue[j]])if(!seen.has(y)){seen.add(y);queue.push(y);}
   }
   a.equal(m,2*n);
  }
 }
 profiles++;
}
let family=0,selected=0,fullLoops=0;
for(let r=1;r<=40;r++){
 const v=3*r+2,d=2*r+1,q=4*v-1;
 const centers=[];
 for(let i=0;i<v;i++)centers.push([2*i,2*((i+1)%v),2*(v+i)]);
 for(let i=0;i<d;i++)centers.push([2*i+1,2*(d+i)+1,2*(2*d+i)+1]);
 const deg=Array(q).fill(0), lab=Array(q).fill(-1);
 for(const tr of centers){a.equal(new Set(tr).size,3);for(const j of tr){a(j>=0&&j<q);deg[j]++;}}
 a(deg.every(x=>x>0));
 a.equal(centers.slice(0,v).filter((_,i)=>deg[2*(v+i)]===1).length,v);
 for(let i=0;i<v;i++){lab[2*((i+1)%v)]=i;lab[2*(v+i)]=i;}
 for(let i=0;i<d;i++){lab[2*(d+i)+1]=v+i;lab[2*(2*d+i)+1]=v+i;}
 const par=Array.from({length:v},(_,i)=>i);
 const root=x=>{while(par[x]!==x)x=par[x];return x;};
 for(let i=0;i<3*d;i++){
  const j=2*i+1;a.equal((j-1)%2,(j+1)%2);fullLoops++;
  if(i<d){a.equal(lab[j],-1);const x=root(lab[j-1]),y=root(lab[j+1]);a.notEqual(x,y);par[x]=y;selected++;}
  else a(lab[j]>=v);
 }
 for(let i=0;i<q-1;i++){
  if(lab[i]===-1||lab[i+1]===-1)continue;
  a.notEqual(lab[i]<v,lab[i+1]<v);
 }
 family++;
}
console.log({profiles,marks,family,selected,fullLoops});
