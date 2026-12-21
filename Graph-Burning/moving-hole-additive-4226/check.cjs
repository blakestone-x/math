'use strict';
const assert=require('node:assert/strict');
let total=0;
for(let h=0;h<=36;h++)for(let a=0;a<=h;a++)for(let b=0;b<=h-a;b++)
 for(let g=1;g<=a+1;g++)for(let k=1;k<=b+1;k++)
 for(let u=0;u<g;u++)for(let v=0;v<k;v++){
  const e=2*u<=g?u:u-g, f=2*v<=k?v:v-k;
  if(Math.abs(e-f)>Math.floor((h+1)/2))throw Error('Joint error exceeds bound');
  total++;
 }
for(let h=1;h<=120;h++){
 const d=Math.floor((h+1)/2);
 assert(Math.min(d,h+1-d)===d);
}
console.log({localGapProfiles:total,sharpnessParameters:120});