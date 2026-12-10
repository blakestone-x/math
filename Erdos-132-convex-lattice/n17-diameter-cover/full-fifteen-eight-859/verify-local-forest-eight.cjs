'use strict';
const assert=require('node:assert/strict');
const n=15, edges=Array.from({length:30},(_,i)=>[i%15,(i%15+(i<15?6:7))%15]);
const between=(a,x,b)=>(x-a+n)%n>0&&(x-a+n)%n<(b-a+n)%n;
const meet=(e,f)=>e.some(x=>f.includes(x))||between(e[0],f[0],e[1])!==between(e[0],f[1],e[1]);
const bits=mask=>{let a=[];for(let i=0;i<30;i++)if(mask>>i&1)a.push(i);return a;};
let total=0,cyclic=0,hist={};
function check(mask){let id=bits(mask);assert.equal(id.length,8);assert(id.every(i=>id.every(j=>meet(edges[i],edges[j]))));total++;let p=Array.from({length:n},(_,i)=>i);
let find=x=>p[x]===x?x:find(p[x]),cycles=0,act=new Set();for(let idx of id){let [a,b]=edges[idx];act.add(a);act.add(b);let i=find(a),j=find(b);if(i===j)cycles++;else p[i]=j;}
if(cycles)cyclic++;else hist[act.size-8]=(hist[act.size-8]||0)+1;}
for(let short=0;short<32768;short++){let forced=short;for(let i=0;i<15;i++)if(short>>i&1)forced|=(1<<(15+i))|(1<<(15+(i+14)%15));
let included=bits(forced);if(included.length>8||!included.every(i=>included.every(j=>meet(edges[i],edges[j]))))continue;
function go(i,acc,sel){if(sel.length===8){check(acc);return;}if(i===30||sel.length+(30-i)<8)return;
go(i+1,acc,sel);if(!(forced>>i&1)&&sel.every(j=>meet(edges[i],edges[j])))go(i+1,acc|(1<<i),[...sel,i]);}
go(15,forced,included);}
console.log({total,cyclic,hist});assert.equal(total,23055);assert.equal(cyclic,0);