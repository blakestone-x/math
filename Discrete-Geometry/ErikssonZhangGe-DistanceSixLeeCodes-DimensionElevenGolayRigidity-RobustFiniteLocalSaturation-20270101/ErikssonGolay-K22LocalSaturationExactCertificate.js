// Exact k=22 specialization of Eriksson's local integer certificate.
"use strict";
const assert=require("node:assert/strict");
const k=22;
let count=0,minPositive=null;
const equality=[];
for(let f=3;f<=k;f++)for(let g=0;g<=f;g++){
  if(2*f>k+g || (f+g-2)%3!==0)continue;
  for(let h=g;h<=k;h++)for(let l=0;l<=Math.min(k-f,h,f===3?g:k);l++){
    const r=f-2,q=r+g;
    const V=2*g*g+(k-f)*r*(r-1+2*g)-2*(q-1)*l;
    const Delta=(k-1)*(10*V+2*(h-1)*(h-2))-(10*k*k+(k-1)*(k-2))*q;
    assert(Number.isSafeInteger(Delta) && Delta>=0);
    count++;
    if(Delta===0)equality.push([f,g,h,l]);
    else minPositive=minPositive===null?Delta:Math.min(minPositive,Delta);
  }
}
assert.equal(count,7549);
assert.deepEqual(equality,[[22,22,22,0]]);
assert.equal(minPositive,180);
console.log(JSON.stringify({result:"PASS",count,equality,minPositive},null,2));
