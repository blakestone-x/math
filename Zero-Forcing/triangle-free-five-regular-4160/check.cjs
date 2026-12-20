'use strict';
const assert=require('node:assert/strict');
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function q(a,b=1){a=BigInt(a);b=BigInt(b);const g=gcd(a,b);return[a/g,b/g]}
const add=([a,b],[c,d])=>q(a*d+b*c,b*d);
const sub=([a,b],[c,d])=>q(a*d-b*c,b*d);
const mul=([a,b],[c,d])=>q(a*c,b*d);
const ge=([a,b],[c,d])=>a*d>=b*c;
let types=0,min=q(1);
for(let c=3;c<=5;c++)for(let a=0;a<=c;a++)for(let d=0;d<=c-a;d++){
 if(a+d>[0,0,0,1,2,4][c])continue;
 for(let e=0;e<=c-a-d;e++)for(let f=0;f<=c-a-d-e;f++){
 const g=c-a-d-e-f;
 const inputs=[...Array(a).fill([770,1]),...Array(f).fill([100,2]),...Array(g).fill([78,1])];
 let repair=q(0);
 for(let mask=0;mask<(1<<inputs.length);mask++){
   let low=0,high=0,prob=q(1);
   inputs.forEach(([p,cost],i)=>{let omit=(mask>>i)&1;prob=mul(prob,q(omit?p:1000-p,1000));if(omit){if(cost===1)low++;else high++;}});
   let deficit=Math.max(0,2-c+low+high);
   repair=add(repair,mul(prob,q(deficit+Math.max(0,deficit-low))));
 }
 const beta=add(add(q(a+d,3),q(e+f,4)),q(g,5));
 const chi=sub(add(q(d,3),q(e,4)),q(a));
 const psi=sub(q(e,4),q(2*a,3));
 const xi=sub(add(q(d,3),q(e,8)),q(2*a,3));
 const rhs=add(add(mul(q(467,1000),add(q(1),beta)),mul(q(322,1000),sub(beta,q(1)))),add(add(mul(q(63,1000),chi),mul(q(4,1000),psi)),mul(q(63,1000),xi)));
 const lhs=add(add(add(q(23*a+100*d,300),q(10*e+9*f,40)),q(922*g,5000)),repair);
 const margin=sub(rhs,lhs);
 assert(ge(margin,q(0)));if(ge(min,margin))min=margin;types++;
 }
}
assert.equal(types,195);assert.deepEqual(min,q(7,3750));
console.log('Passed 195 rational repair profiles. Minimum margin: 7/3750.');
