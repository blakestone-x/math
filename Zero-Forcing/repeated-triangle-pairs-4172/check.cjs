'use strict';
const assert=require('node:assert/strict');
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function q(a,b=1){a=BigInt(a);b=BigInt(b);const g=gcd(a,b);return[a/g,b/g]}
const add=([a,b],[c,d])=>q(a*d+b*c,b*d);
const sub=([a,b],[c,d])=>q(a*d-b*c,b*d);
const mul=([a,b],[c,d])=>q(a*c,b*d);
const ge=([a,b],[c,d])=>a*d>=b*c;

let types=0,min=q(1),worst, m3=q(1),m5=q(1);
for(let c=3;c<=5;c++)for(let a=0;a<=c;a++)for(let d=0;d<=c-a;d++){
 if(a>[0,0,0,1,2,4][c])continue;
 for(let e=0;e<=c-a-d;e++)for(let f=0;f<=c-a-d-e;f++)for(let r=0;r<=Math.floor(f/2);r++){
 const g=c-a-d-e-f;
 const inputs=[...Array(a).fill([8790,1,1]),...Array(f-2*r).fill([1138,1,2]),...Array(r).fill([1138,2,2]),...Array(g).fill([688,1,1])];
 let repair=q(0);
 for(let mask=0;mask<(1<<inputs.length);mask++){
   let low=0,removed=0,repeated=0,prob=q(1);
   inputs.forEach(([p,copies,cost],i)=>{let omit=(mask>>i)&1;prob=mul(prob,q(omit?p:10000-p,10000));if(omit){removed+=copies;low+=Number(cost===1);repeated+=Number(copies===2);}});
   let deficit=Math.max(0,2-c+removed);
   let cost=deficit+Math.max(0,deficit-low);
   if(repeated)cost=Math.min(cost,2);
   repair=add(repair,mul(prob,q(cost)));
 }
 const beta=add(add(q(a+d,3),q(e+f,4)),q(g,5));
 const chi=sub(add(q(d,3),q(e,4)),q(a));
 const psi=sub(q(e,4),q(2*a,3));
 const xi=sub(add(q(d,3),q(e,8)),q(2*a,3));
 const eta=sub(q(Math.max(0,2*a-2*c+5),6-c),q(a,3));
 const rhs=add(add(mul(q(4679,10000),add(q(1),beta)),mul(q(315,1000),sub(beta,q(1)))),add(add(mul(q(397,10000),chi),mul(q(126,10000),psi)),add(mul(q(863,10000),xi),mul(q(698,10000),eta))));
 const lhs=add(add(add(q(1210*a+10000*d,30000),q(10000*e+8862*f,40000)),q(9312*g,50000)),repair);
 const margin=sub(rhs,lhs);
 if(c===3&&r&&ge(m3,margin))m3=margin;if(r===2&&ge(m5,margin))m5=margin;if(!(c===3&&r)&&r!==2) assert(ge(margin,q(66,100000)),[c,a,d,e,f,g,r].join());if(ge(min,margin)){min=margin;worst=[c,a,d,e,f,g,r];}types++;
 }
}

assert.equal(types,281);
assert(ge(m3,q(-157,1000)));
assert(ge(m5,q(-674,100000)));
console.log({types,min:min.map(String),worst,m3:m3.map(String),m5:m5.map(String)});
