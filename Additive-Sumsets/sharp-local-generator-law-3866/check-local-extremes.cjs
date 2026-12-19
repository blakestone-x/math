// Exact rational prime-log arithmetic; rectangle primitives from batch 3856.
"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
const F=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d;}let g=gcd(n,d);if(!g)throw Error('0/0');return [n/g,d/g]};
const add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);const neg=a=>[-a[0],a[1]];const sub=(a,b)=>add(a,neg(b));const mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]);const inv=a=>F(a[1],a[0]);const div=(a,b)=>mul(a,inv(b));const zero=F(0),one=F(1),two=F(2);
function factor([n,d]){let o={};for(let [j,k] of [[n,1n],[d,-1n]]){if(j<1n)throw Error('invalid log');for(let p=2n;p<=j;p++)while(j%p===0n){o[p]=(o[p]??0n)+k;j/=p}}return o;}
function mix(t,o,k=one){for(let p of Object.keys(o)){t[p]=add(t[p]??zero,mul(k,o[p]));}return t;}
function V(a,d){if(!sub(a,d)[0])return {0:neg(div(d,two))};if(!d[0])return {};let u={};for(let [r,c] of [[div(d,a),div(mul(d,d),mul(two,sub(a,d)))],[sub(one,div(d,a)),sub(div(add(a,d),two),one)]])for(let [p,j] of Object.entries(factor(r)))u[p]=add(u[p]??zero,mul(c,F(j)));return u;}
const Rect=(a,b,c,d)=>mix(mix(mix(V(a,d),V(b,d),neg(one)),V(a,c),neg(one)),V(b,c));
function Phi(X0,X1,Y0,Y1,K,H){if(!K[0]||!H[0])return {};let S=add(K,H);return mix(mix({},Rect(add(one,mul(K,X0)),add(one,mul(K,X1)),sub(one,mul(K,Y1)),sub(one,mul(K,Y0))),div(H,S)),Rect(add(one,mul(H,Y0)),add(one,mul(H,Y1)),sub(one,mul(H,X1)),sub(one,mul(H,X0))),div(K,S));}

const coeffMap=o=>Object.fromEntries(Object.entries(o).filter(([,q])=>q[0]).map(([p,q])=>[p,q.map(String).join("/")]));
for(let D=1;D<=20;D++){
 const A=D+1, a=F(A), ia=inv(a), ap=F(A+1);
 const right=mix(Phi(zero,one,zero,ia,a,one),Phi(zero,one,zero,ia,F(D),one),neg(one));
 const left=Phi(zero,one,F(D),a,ia,one);
 const lExpr=mix(mix(mix(mix({},V(one,ia),F(A,A+1)),V(F(A+1,A),ia),F(-A,A+1)),V(a,one),F(1,A+1)),V(ap,one),F(-1,A+1));
 const rExpr=mix(mix(mix(mix(mix({},V(a,one),ia),V(one,ia),ia),V(a,ia),neg(ia)),V(ap,one),F(-1,A+1)),V(F(A+1,A),one),F(-1,A*(A+1)));
 const target={}; for(const [x,w] of [[ap,ia],[a,F(-A,A*A-1)]]) for(const [p,j] of Object.entries(factor(x))) target[p]=add(target[p]??zero,mul(w,F(j)));
 for(const o of [right,left,lExpr,rExpr]) assert.deepEqual(coeffMap(o),coeffMap(target));
}
console.log("20 depths: both extreme rectangles, both corner expressions, and simplified logarithms agree exactly.");
