// Exact rational verification of four elementary n=30 comparisons.
"use strict";

function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b){let r=a%b;a=b;b=r}return a}
function R(n,d=1n){n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}
function add(a,b){return R(a[0]*b[1]+b[0]*a[1],a[1]*b[1])}
function sub(a,b){return R(a[0]*b[1]-b[0]*a[1],a[1]*b[1])}
function mul(a,b){return R(a[0]*b[0],a[1]*b[1])}
function div(a,b){return R(a[0]*b[1],a[1]*b[0])}
function cmp(a,b){let c=a[0]*b[1]-b[0]*a[1];return c>0n?1:c<0n?-1:0}
function expbounds(x,N=24){let a=R(1),term=R(1);for(let j=1;j<=N;j++){term=div(mul(term,x),R(j));a=add(a,term)}let next=div(mul(term,x),R(N+1));let upper=add(a,div(next,sub(R(1),div(x,R(N+2)))));return[a,upper]}
function fLower(beta,N=19){let a=R(1),term=R(1);for(let j=1;j<=N;j++){term=div(mul(term,R(-beta[0],beta[1])),R(j+1));a=add(a,term)}return a}
function verifyConstants(){
 const n=30,base=mul(mul(R(1,2),R(n*n,(n-1)*(n-1))),R(n+2,n-2));
 if(cmp(expbounds(R(413,100))[0],R(62))<=0)throw Error("log62 bound");
 const intervals=[[R(0),R(1,5),6317,6321],[R(1,5),R(4,5),6575,6584],[R(4,5),R(2),7122,7344],[R(2),R(413,100),8210,8586]];
 return intervals.map(([a,b,ub,lb])=>{
 let upper=mul(base,expbounds(add(R(n+2,2*n*(n-2)),div(mul(R(2),b),R(n))))[1]);
 let beta=a[0]===0n?R(1):div(a,sub(expbounds(a)[0],R(1)));
 let lower=fLower(beta);
 if(cmp(upper,R(ub,10000))>=0||cmp(lower,R(lb,10000))<=0)throw Error("constant comparison failed");
 return {interval:[a.map(String),b.map(String)],upperBound:ub+"/10000",lowerBound:lb+"/10000",passed:true};
 })
}

console.log(JSON.stringify(verifyConstants(),null,2));
