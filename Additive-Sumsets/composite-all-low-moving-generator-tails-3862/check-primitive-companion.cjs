"use strict";
const assert=require("node:assert/strict");
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
let curves=0,witnesses=0,charts=0;
for(let b=3;b<=24;b++)for(let p=1;p<b;p++)for(let q=p+1;q<b;q++){
 if(gcd(gcd(p,q),b)!==1)continue;
 ++curves;const k=b/gcd(p,b),h=b/k;
 let x=0;while((p*x+q*h)%b!==0&&x<k)++x;
 assert(x<k);
 for(let m=2;m<=12;++m)for(let n=-m+1;n<m;++n) {
  if(gcd(m,n)!==1)continue;
  let a=1;while(a<=m/2&&Math.abs((a*n)%m)!==1&&Math.abs((a*n)%m)!==m-1)++a;
  assert(a<=m/2);
  const s=((a*n-1)%m===0)?1:-1,l=(a*n-s)/m;
  assert(Number.isInteger(l)&&gcd(a,l)===1);
  const X=a*x+l*k,Y=a*h;
  const rows=[[X,Y,p,q],[Y,X,q,p],[X,Y,b-p,b-q],[Y,X,b-q,b-p],[Y,X+Y,q-p,p]];
  ++witnesses;
  for(const [A,B,P,Q] of rows){
   const g=gcd(A,B);assert(g>0);
   const f=(A/g)*P+(B/g)*Q;
   assert.equal(b/gcd(f,b),g);
   assert.equal(gcd(f*g/b,g),1);
   ++charts;
  }
 }
}
console.log({curves,witnesses,charts});
