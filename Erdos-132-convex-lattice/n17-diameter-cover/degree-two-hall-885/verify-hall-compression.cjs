'use strict';
const assert = require('node:assert/strict');
const pc = x => { let z=0; for(;x;x&=x-1)z++; return z; };
function identity(h, H, I) {
 const p=Array.from({length:h},(_,i)=>i), find=i=>p[i]==i?i:find(p[i]);
 for(const mask of I)if(pc(mask)==2){let v=[];for(let i=0;i<h;i++)if(mask>>i&1)v.push(i);p[find(v[0])]=find(v[1]);}
 const comps=new Map();for(let i=0;i<h;i++){let r=find(i);comps.set(r,(comps.get(r)||0)|(1<<i));}
 const eligible=[];for(const mask of comps.values()){
  const edges=I.filter(x=>x&&(x&mask)).length;
  if(edges!=pc(mask)-1)continue;
  if(H.some(([a,b])=>(mask>>a&1)&&(mask>>b&1)))continue;
  eligible.push(mask);
 }
 let alpha=0;
 for(let s=0;s<1<<eligible.length;s++){
  const J=eligible.reduce((m,v,i)=>m|((s>>i&1)?v:0),0);
  if(!H.some(([a,b])=>(J>>a&1)&&(J>>b&1)))alpha=Math.max(alpha,pc(s));
 }
 return I.length+alpha;
}
function brute(h,H,I) {
 let best=0;
 for(let J=0;J<1<<h;J++){
  if(H.some(([a,b])=>(J>>a&1)&&(J>>b&1)))continue;
  best=Math.max(best,pc(J)+I.filter(mask=>!(mask&J)).length);
 }
 return best;
}
let checked=0, hist=[];
for(let h=1;h<=5;h++){
 const pairs=[];for(let a=0;a<h;a++)for(let b=a+1;b<h;b++)pairs.push([a,b]);
 const profiles=[];for(let mask=0;mask<1<<h;mask++)if(pc(mask)<=2)profiles.push(mask);
 let local=0;
 for(let hm=0;hm<1<<pairs.length;hm++){
  const H=pairs.filter((_,i)=>hm>>i&1);
  function visit(I,start){
   assert.equal(identity(h,H,I),brute(h,H,I));local++;
   if(I.length==3)return;
   for(let i=start;i<profiles.length;i++)visit([...I,profiles[i]],i);
  }
  visit([],0);
 }
 checked+=local;hist.push([h,local]);
}
console.log(JSON.stringify({checked,hist}));
assert.equal(checked,1016592);assert.deepEqual(hist,[[1,10],[2,70],[3,960],[4,23296],[5,992256]]);
