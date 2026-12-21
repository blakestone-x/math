'use strict';
const assert=require('node:assert/strict');
const F=(n,d=1n)=>[BigInt(n),BigInt(d)];
const add=([a,b],[c,d])=>[a*d+b*c,b*d], mul=([a,b],[c,d])=>[a*c,b*d], div=([a,b],[c,d])=>[a*d,b*c];
const gt=([a,b],[c,d])=>a*d>b*c;
function exp(x){
 let s=F(1), t=F(1);
 for(let j=1;j<=30;j++){t=div(mul(t,x),F(j));s=add(s,t);}
 const tail=div(div(mul(t,x),F(31)),add(F(1),mul(F(-1,32),x)));
 return [s,add(s,tail)];
}
const rows=[[1940,12940,1,1352,593],[3215,132175,0,3478,230],[1695,9500,1,1388,577],[3435,15950,0,3332,240]];
for(let i=0;i<rows.length;i++){
 const [m,e,weighted,p,L]=rows[i], t=F(m,10000), E=F(e,i===1?100000:10000), q=weighted?F(1):F(49,50), X=weighted?F(473,18):F(1);
 const z=add(F(1),div(mul(mul(F(2),E),q),t));
 assert(gt(div(mul(t,q),z),F(p,100000)));
 assert(gt(add(F(1),mul(X,z)),exp(F(L,100))[1]));
 assert(gt(mul(F(p,100000),F(L,100)),F(79,1000)));
}
assert(gt(exp(F(335,100))[0],F(509,18)));
console.log('Eight lower guards, four products, and the path upper guard pass.');