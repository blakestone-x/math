'use strict';
const assert=require('node:assert/strict');
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function q(a,b=1){a=BigInt(a);b=BigInt(b);const g=gcd(a,b);return[a/g,b/g]}
const add=([a,b],[c,d])=>q(a*d+b*c,b*d);
const sub=([a,b],[c,d])=>q(a*d-b*c,b*d);
const mul=([a,b],[c,d])=>q(a*c,b*d);
const ge=([a,b],[c,d])=>a*d>=b*c;

const p=q(57,100), one=q(1);
function pow(a,k){return k===0?q(1):mul(a,pow(a,k-1));}
const M=e=>sub(sub(p,mul(sub(one,p),pow(p,e-1))),mul(mul(sub(mul(q(2),p),one),pow(p,e-2)),sub(q(e-1),mul(q(e-2),p))));
const U=e=>sub(p,mul(pow(p,e),sub(q(e),mul(q(e-1),p))));
const maxpen=sub(M(5),U(5));
for(const e of [5,6,7])assert(ge(maxpen,sub(M(e),U(e))));
const diff=sub(M(6),M(5)), gain=sub(M(7),M(6));
let slack=sub(sub(sub(M(6),q(1,2)),mul(q(81,1000),diff)),mul(q(129,10000),maxpen));
let bonus=sub(gain,mul(q(64,100),diff));
assert(ge(slack,q(36,1000000)));assert(ge(bonus,q(23,1000000)));
assert(ge(pow(q(100643,100000),2),q(10129,10000)));
assert(ge(sub(q(129,10000),q(4,500)),pow(q(7,100),2)));
assert(ge(pow(q(100385,100000),2),q(10077,10000)));
assert(ge(sub(q(77,10000),q(5,1000)),pow(q(5196,100000),2)));
assert(ge(q(468,1000),mul(q(8,15),pow(sub(q(100643,100000),q(7,100)),2))));
assert(ge(q(468,1000),mul(q(16,31),pow(sub(q(100385,100000),q(5196,100000)),2))));
console.log({slack:slack.map(String),bonus:bonus.map(String),maxpen:maxpen.map(String)});
