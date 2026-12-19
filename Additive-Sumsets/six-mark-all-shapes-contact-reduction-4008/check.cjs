const assert = require('node:assert/strict');
const g=(a,b)=>b?g(b,a%b):Math.abs(a);
const limits=[10,7,5,4], ell=[500,430,370,318];
// Rational upper bound 283/200 on sqrt(2) and reverse Gram-Schmidt.
let prev=0;
for(let i=3;i>=0;i--){
 const num=283000+100*ell[i]*prev, den=200*ell[i];
 assert.equal(Math.floor(num/den),limits[i]);prev+=limits[i];
}
let all=0,thin=0,primitive=0;
for(let a=-10;a<=10;a++)for(let b=-7;b<=7;b++)
for(let c=-5;c<=5;c++)for(let d=-4;d<=4;d++){
 const z=[a,b,c,d], first=z.find(x=>x!==0);
 if(first===undefined||first<0)continue;
 all++;
 let q=0, later=0;
 for(let i=3;i>=0;i--){
  const v=Math.max(2*Math.abs(z[i])-later,0);
  q+=(ell[i]*v)**2;later+=Math.abs(z[i]);
 }
 if(q>8000000)continue;
 thin++;
 if(z.reduce(g,0)===1)primitive++;
}
assert.deepEqual([all,thin,primitive],[15592,3138,2900]);
console.log({all,thin,primitive});
