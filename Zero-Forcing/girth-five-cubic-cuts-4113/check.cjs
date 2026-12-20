"use strict";
const assert=require("node:assert/strict");
const rows=[[200,205,268],[205,210,275],[210,215,281],[215,220,289],
 [220,225,296],[225,230,303],[230,235,310],[235,240,318],
 [240,245,325],[245,250,332]];
const coeff=[];
const key=(a,b)=>a+","+b;
for(let m=0;m<=2;m++){
 const f=new Map();
 const add=(a,b,c)=>f.set(key(a,b),(f.get(key(a,b))||0)+c);
 add(1,0,2); add(4,0,-2);
 for(let mask=0;mask<16;mask++){
  const color=[0,1,2,3].map(i=>(mask>>i)&1);
  const L=color[0]+color[1], R=color[2]+color[3];
  if(L===2||R===2)continue;
  const a=3+L+R,b=5-L-R,child=[];
  add(a,b,-3);
  if(L===1)child.push(color[0]?0:1);
  if(R===1)child.push(color[2]?2:3);
  const partner=child.map(i=>i%2<m?(i+2)%4:-1);
  const actual=partner.filter(i=>i>=0);
  if(actual.every(i=>color[i]===1)){
   const common=child.length===2&&partner[0]!==child[1]?1:0;
   add(a+2*child.length-actual.length-common,b,-3);
  }
  if(child.length===2&&actual.every(i=>color[i]===0))
   add(a,b+4-actual.length,3);
 }
 coeff.push(f);
}
const summarize=f=>[...f].filter(t=>t[1]).sort((a,b)=>a[0].localeCompare(b[0]));
const baseline={"1,0":2,"4,0":-2,"3,5":-6,"4,4":-12,"5,3":-12};
const extras=[
 {"6,4":-12,"8,3":-12,"5,7":12},
 {"6,4":-6,"7,3":-3,"8,3":-3,"5,6":6,"5,7":3},
 {"7,3":-6,"5,5":6}];
for(let m=0;m<=2;m++)assert.deepEqual(summarize(coeff[m]),
 summarize(new Map(Object.entries({...baseline,...extras[m]}))));
const terms=coeff.map(f=>summarize(f).map(([key,c])=>[...key.split(",").map(Number),BigInt(c)]));
const fall=(n,k)=>{let r=1n;for(let j=0;j<k;j++)r*=BigInt(n-j);return r;};
let rowsChecked=0, differences=0;
for(let n=16;n<1200;n++){
 for(let k=Math.floor(n/5)+2;k<=Math.floor(n/4);k++){
  const [, , p]=rows.find(([a,b])=>a*n<=1000*k&&1000*k<=b*n);
  const l=Math.ceil(n*p/1000);
  const f=terms.map(t=>t.reduce((s,[a,b,c])=>s+c*fall(l,a)*
    fall(n-l,b)*fall(n-a-b,12-a-b),0n));
  for(let m=1;m<=2;m++){
   assert(f[m]>=f[0],JSON.stringify([n,k,l,m]));
   differences++;
  }
  rowsChecked++;
 }
}
assert.equal(rowsChecked,34810);
assert.equal(differences,69620);
console.log({masksPerType:16, rowsChecked, differences});
