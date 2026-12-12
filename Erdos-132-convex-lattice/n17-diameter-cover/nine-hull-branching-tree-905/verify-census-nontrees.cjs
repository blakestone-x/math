'use strict';
const assert=require('node:assert/strict');
const n=9,seq=n=>Array.from({length:n},(_,i)=>i),mod=x=>(x%n+n)%n;
const E=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)E.push([a,b]);
const key=(a,b)=>a<b?a+','+b:b+','+a;
const ids=new Map(E.map((e,i)=>[key(...e),i]));
const compatible=([a,b],[c,d])=>a==c||a==d||b==c||b==d||((a<c&&c<b)!=(a<d&&d<b));
const transforms=[];for(let s=0;s<n;s++)for(let sign of [1,-1])transforms.push(E.map(([a,b])=>ids.get(key(mod(s+sign*a),mod(s+sign*b)))));
const rows=new Map();let labeled=0;
function accept(S){
 labeled++;
 let canonical=null;for(let t of transforms){let code=0n;for(let i of S)code|=1n<<BigInt(t[i]);if(canonical===null||code<canonical)canonical=code;}
 if(!rows.has(canonical))rows.set(canonical,{U:E.filter((_,i)=>canonical&(1n<<BigInt(i))),labels:0});
 rows.get(canonical).labels++;
}
function visit(S,pool,parent,active){
 if(active===511&&S.length>=5)accept(S);
 if(S.length===8)return;
 for(let j=0;j<pool.length;j++){
  let i=pool[j],[a,b]=E[i],p=parent.slice(),find=x=>p[x]===x?x:find(p[x]);
  if(find(a)===find(b))continue;
  p[find(a)]=find(b);
  visit([...S,i],pool.slice(j+1).filter(k=>compatible(E[i],E[k])),p,active|(1<<a)|(1<<b));
 }
}
visit([],seq(E.length),seq(n),0);
const pc=x=>{let z=0;for(;x;x&=x-1)z++;return z;};
const retained=[],degrees={},byEdges={},labelsByEdges={};
for(let r of rows.values()){
 let tau=9;
 for(let S=0;S<512;S++)if(r.U.every(([a,b])=>(S>>a&1)||(S>>b&1)))tau=Math.min(tau,pc(S));
 if(tau<4)continue;
 assert.equal(tau,4);
 let deg=seq(n).map(a=>r.U.filter(e=>e.includes(a)).length),delta=Math.max(...deg);
 retained.push({...r,tau,delta});degrees[delta]=(degrees[delta]||0)+1;
 byEdges[r.U.length]=(byEdges[r.U.length]||0)+1;
 labelsByEdges[r.U.length]=(labelsByEdges[r.U.length]||0)+r.labels;
}
const expected=[["04,05,06,16,26,27,38","888"],["03,04,05,15,26,27,38","899"],["03,04,05,16,17,27,38","899"],["03,04,05,16,26,27,38","899"],["03,04,05,15,16,27,38","this packet"],["03,04,14,15,16,27,38","this packet"],["03,04,05,16,27,38","this packet"]];const keys=retained.filter(r=>r.delta===3&&r.U.length<8).map(r=>r.U.map(e=>e.join('')).join(',')).sort();assert.deepEqual(keys,expected.map(x=>x[0]).sort());assert.equal(labeled,1137);assert.equal(rows.size,76);assert.equal(retained.length,28);console.log('Degree-three non-trees: six 7-edge types and one 6-edge type; all seven matched.');
