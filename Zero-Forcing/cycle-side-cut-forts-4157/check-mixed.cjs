'use strict';
const assert=require('node:assert/strict');
const zero=[0n,1n], one=[1n,1n];
const Q=(x,y=1)=>[BigInt(x),BigInt(y)];
const add=([a,b],[c,d])=>[a*d+c*b,b*d];
const neg=([a,b])=>[-a,b];
const sub=(x,y)=>add(x,neg(y));
const mul=([a,b],[c,d])=>[a*c,b*d];
const cmp=([a,b],[c,d])=>a*d-c*b;
const pow=(x,k)=>{let r=one;while(k-->0)r=mul(r,x);return r};
const C=(n,k)=>{if(k<0||k>n)return 0;let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;return r};
const u=Q(19,100), w=Q(81,100), v=Q(1,10), p=mul(u,pow(w,2));
const J=[one,p,mul(pow(u,2),pow(w,3))];
for(let j=3;j<=5;j++)J[j]=pow(mul(u,w),j);
let count=0,min=one;
for(let c=3;c<=5;c++)for(let a=0;a<=c;a++)for(let d=0;d<=c-a;d++){
 const e=c-a-d;
 let g=zero;
 for(let j=0;j<=a;j++)for(let z=0;z<=d;z++){
  let i=c-1-j-z;if(i<0||i>e)continue;
  g=add(g,mul(Q(C(a,j)*C(d,z)*C(e,i)*(j+i===0?2:1)),mul(J[j],pow(v,z+i))));
 }
 const beta=add(add(Q(a,3),Q(d,4)),Q(e,5));
 const h=add(add(mul(sub(one,p),Q(a,3)),mul(sub(one,v),add(Q(d,4),Q(e,5)))),g);
 const margin=sub(add(mul(Q(467,1000),add(one,beta)),mul(Q(327,1000),sub(beta,one))),h);
 assert(cmp(margin,Q(1,2000))>=0n);
 if(cmp(margin,min)<0n)min=margin;count++;
}
assert.equal(count,46); assert.equal(cmp(min,Q(1,2000)),0n);
console.log('Passed all 46 mixed cut rational profiles.');
