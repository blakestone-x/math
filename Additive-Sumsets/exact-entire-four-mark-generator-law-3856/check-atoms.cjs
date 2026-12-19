// Exact rational coefficients, not a floating arithmetic integration.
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
const mid=([a,b],[c,d])=>F(a+c,b+d);
let I=[[[zero,one,F(1,0)]]];for(let m=1;m<=6;m++)I[m]=I[m-1].flatMap(([l,r,u])=>[[l,mid(l,r),r],[r,mid(r,u),u]]);

const coeffMap=(obj,den=1)=>Object.fromEntries(Object.entries(obj).filter(([,q])=>q[0]).map(([p,q])=>[p,div(q,F(den)).map(String).join("/")]));
const expected=[
 {"0":"-1/2","2":"1/1"}, {"2":"-4/3","3":"1/1"},
 {"2":"68/45","3":"-27/20","5":"13/36"},
 {"2":"-86/63","3":"27/140","5":"1/252","7":"13/30"},
 {"2":"1997984/4729725","3":"1401/1232","5":"-177419/366912","7":"-7301/11880","11":"53/336","13":"89/1600"}
];
for(let m=0;m<=6;m++){
 let leaves={},anchored={};
 for(const [tL,tM,tU] of I[m]){
   const f=K=>Phi(zero,one,inv(tU),inv(tM),K,one);
   mix(leaves,f(tM));mix(leaves,f(tL),neg(one));
 }
 for(let j=0;j<=m;j++)for(const [sL,sM,sU] of I[j])for(const [tL,tM,tU] of I[m-j]){
   const f=(K,H)=>Phi(inv(sU),inv(sM),inv(tU),inv(tM),K,H);
   mix(anchored,f(tM,sM));mix(anchored,f(tL,sM),neg(one));
   mix(anchored,f(tL,sL));mix(anchored,f(tM,sL),neg(one));
 }
 const out=coeffMap(leaves);
 assert.deepEqual(out,coeffMap(anchored,m+1));
 if(m<expected.length)assert.deepEqual(out,expected[m]);
 if(m>=1)assert(!("0" in out));
 console.log({p:m+4,out});
}
