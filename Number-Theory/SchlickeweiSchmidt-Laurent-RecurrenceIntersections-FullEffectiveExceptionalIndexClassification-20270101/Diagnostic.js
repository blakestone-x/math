// Exact arithmetic diagnostic for the exceptional-family integrality step.
"use strict";
function abs(a){return a<0n?-a:a}
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
const lcm=(a,b)=>a/gcd(a,b)*b;
function rat(a,b=1n){if(!b)throw Error("denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
function add(x,y){return rat(x[0]*y[1]+x[1]*y[0],x[1]*y[1])}
const mul=(x,y)=>rat(x[0]*y[0],x[1]*y[1]);
function pow(x,h){return rat(x[0]**BigInt(h),x[1]**BigInt(h))}
function tval(A,L,B,C,h){return add(add(mul(A,pow(L,h)),mul(B,rat(BigInt(h)))),C)}
const mod=(a,m)=>((a%m)+m)%m;
function vpInt(x,p){if(!x)return Infinity;let v=0;while(x%p===0n){x/=p;v++}return v}
function vp(x,p){return vpInt(x[0],p)-vpInt(x[1],p)}
function primeDivisor(v){for(let p=2n;p*p<=v;p++)if(v%p===0n)return p;return v}
function finiteCut(A,L,B,C){
 let p=primeDivisor(L[1]),e=vpInt(L[1],p),va=vp(A,p),low=Math.min(vp(B,p),vp(C,p));
 let h=0;while(!(va-h*e<0 && va-h*e<low))h++;
 return {p:Number(p),h};
}
function modular(A,L,B,C,W,tau){
 let D=lcm(lcm(A[1],B[1]),C[1]),m=D*W;
 let a=A[0]*(D/A[1]),b=B[0]*(D/B[1]),c=C[0]*(D/C[1]);
 let seen=new Map(),ok=[],z=1n%m,h=0n;
 while(true){let key=z+","+h%m;if(seen.has(key)){let start=seen.get(key),period=ok.length-start;return {start,period,ok};}
 seen.set(key,ok.length);ok.push(mod(a*z+b*h+c-D*tau,m)===0n);z=mod(z*L[0],m);h++;}
}
let checks=0;function ck(v){checks++;if(!v)throw Error("check "+checks)}
let finite=[];
for(const [A,L,B,C] of [
 [rat(1n,5n),rat(3n,2n),rat(1n,3n),rat(7n,4n)],
 [rat(8n),rat(1n,2n),rat(0n),rat(0n)],
 [rat(-9n,7n),rat(5n,3n),rat(3n,8n),rat(1n,81n)],
 [rat(25n),rat(9n,5n),rat(0n),rat(-1n,125n)]
]){
 let x=finiteCut(A,L,B,C);finite.push(x);
 for(let h=x.h;h<100;h++)ck(tval(A,L,B,C,h)[1]!==1n);
}
let periodic=[];
for(const [A,L,B,C,W,tau] of [
 [rat(1n,3n),rat(2n),rat(1n,2n),rat(5n,6n),7n,4n],
 [rat(1n,4n),rat(6n),rat(-3n,2n),rat(3n,4n),4n,1n],
 [rat(3n,5n),rat(10n),rat(2n,3n),rat(-1n,15n),5n,2n],
 [rat(1n),rat(2n),rat(0n),rat(0n),2n,0n]
]){
 let x=modular(A,L,B,C,W,tau);periodic.push({start:x.start,period:x.period});
 for(let h=0;h<150;h++){let z=tval(A,L,B,C,h),actual=z[1]===1n&&mod(z[0]-tau,W)===0n;
 let index=h<x.ok.length?h:x.start+(h-x.start)%x.period;ck(actual===x.ok[index]);}
}
for(let k=0;k<=11;k++){
 let n=2n**BigInt(k),m=n+BigInt(k);
 ck(n*(2n**n)===2n**m);
 ck((n*((-2n)**n)===2n**m)===(k>=1));
}
console.log(JSON.stringify({checks,finite,periodic,status:"PASS"},null,2));
