"use strict";
const assert = require("node:assert/strict");
let states=0, profiles=0, outcomes=[0,0,0,0];
const types=[];
for(let a=0;a<=3;a++)for(let b=0;b<=3;b++)for(let c=0;c<=3;c++)
 if(a+b+c&&a+b+2*c<=5)for(const z of [0,1])types.push([a,b,c,z]);
const bit=x=>{let u=0;for(;x;x&=x-1)u^=1;return u;};
function go(R){
 if(!R.some(([a,b,c])=>(a+c)*(b+c)))return;
 const forms=[];
 for(const [a,b,c,z] of R){
  const l=[];
  for(let x=0;x<(1<<(a+c));x++)for(let y=0;y<(1<<(b+c));y++){
   const p=bit(x),q=bit(y);
   if((p^q)===z)l.push([p,q,bit(x&y&((1<<c)-1))]);
  }
  forms.push(l);
 }
 for(const pp of [0,1]){
  const qq=pp^R.reduce((v,z)=>v^z[3],0);
  let possible=0;
  function rec(i,p,q,x){
   if(i===R.length){if(p===pp&&q===qq){possible|=1<<x;states++}return;}
   for(const [a,b,c] of forms[i])rec(i+1,p^a,q^b,x^c);
  }
  rec(0,0,0,0);
  const d=pp^R.reduce((v,[a,b,c,z])=>b+c?v:v^z,0);
  const obstruction=d===1&&R.every(([a,b,c,z])=>!(a+c&&b+c)||(!a&&!b&&c===1&&!z));
  assert(possible!==0);
  assert.equal(possible===2,obstruction,JSON.stringify([R,pp,qq]));
  outcomes[possible]++;profiles++;
 }
}
function tree(i,R,spent){
 if(R.length)go(R);
 if(R.length>=4)return;
 for(let j=i;j<types.length;j++){
  const [a,b,c]=types[j],sz=a+b+2*c;
  if(spent+sz<=8)tree(j,[...R,types[j]],spent+sz);
 }
}
tree(0,[],0);
assert.deepEqual([profiles,states,outcomes],[22760,209904,[0,11561,390,10809]]);
const T={u:[2,5,8],t1:[1,3,10,13],t2:[4,6,11,14],t3:[7,9,12,15]};
const P=[1,2,3,4,5,"u",8,7,6,"t2",11,12,"t3",9,10,"t1",13,14,15];
assert(P[0]===1&&P.at(-1)===15&&new Set(P).size===19);
for(let i=1;i<P.length;i++){
 const a=P[i-1],b=P[i];
 if(typeof a==="string")assert(T[a].includes(b));
 else if(typeof b==="string")assert(T[b].includes(a));
 else assert.equal(Math.abs(a-b),1);
}
console.log({profiles,states,outcomes,fixtureLength:P.length});
