'use strict';const assert=require('node:assert/strict');
for(let L=3;L<=6;L++){
 const n=2*L-1,mod=x=>(x+n)%n,span=(a,b)=>Math.min(mod(b-a),mod(a-b)),pairs=[];
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
 const unit=([a,b])=>span(a,b)===L-1,cycle=pairs.filter(unit);
 const good=pairs.filter(([a,b])=>!unit([a,b])&&cycle.every(([c,d])=>{
  if(a===c||a===d||b===c||b===d)return true;
  const q=[a,b,c,d].sort((a,b)=>a-b);
  if((a<c&&c<b)!==(a<d&&d<b))return true;
  return unit([q[0],q[2]])&&unit([q[1],q[3]]);
 }));
 assert.equal(cycle.length,n);assert.equal(good.length,n);
 assert(good.every(([a,b])=>span(a,b)===L-2));
 for(let j=0;j<L-1;j++){
  const B=L+j;assert(unit([j,B])&&unit([j+1,B]));
  const h=Array.from({length:L},(_,i)=>i).filter(i=>span(i,B)===L-2);
  assert.deepEqual(h,[j-1,j+2].filter(i=>i>=0&&i<L));
 }
 const bb=good.filter(([a,b])=>a>=L&&b>=L);
 assert.deepEqual(bb,[[L,2*L-2]]);
 console.log('hull path '+L+': '+n+' cycle diameters, '+good.length+' possible t chords, one double/double t candidate');
}
