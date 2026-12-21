'use strict';
const score=a=>{const s=new Set();for(let mask=0;mask<1<<a.length;mask++){const z=a.filter((_,i)=>mask>>i&1);s.add(z.map(x=>1+z.filter(y=>y<x).length).join(','));}return s.size;};
const best=a=>Math.max(...a.map((_,i)=>score(a.slice(i).concat(a.slice(0,i)))));
const p=[2,1,3];const q=Array.from({length:3},(_,i)=>best([...p.slice(0,i),4,...p.slice(i)]));
if(q[0]!==8||Math.max(...q.slice(1))!==9)throw Error('example');console.log(q);
