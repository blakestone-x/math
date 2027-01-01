"use strict";
function run(report){
const abs=x=>x<0n?-x:x;function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a||1n}
function f(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const add=(a,b)=>f(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>f(a[0]*b[0],a[1]*b[1]),div=(a,b)=>f(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],le=(a,b)=>a[0]*b[1]<=b[0]*a[1],sq=a=>mul(a,a),min=(a,b)=>le(a,b)?a:b,one=f(1),zero=f(0);
function isqrt(a){if(a<0n)throw Error("negative");let x=0n,y=1n;while(y*y<=a)y*=2n;while(y-x>1n){let z=(x+y)/2n;if(z*z<=a)x=z;else y=z}if(x*x!==a)throw Error("not square");return x}
function sqrt(a){return f(isqrt(a[0]),isqrt(a[1]))}
let counts={budget:0,isotropy:0,loss:0,branch:0,inverse:0,monotonicity:0},cases=0;
function ck(b,s){counts[s]++;if(!b)throw Error(s)}
for(let d of [1,2,3,4,8,16,32,127])for(let alpha of [f(1,10),f(1,2),f(9,10),f(99,100),f(9999,10000),one])for(let delta of [zero,f(1,1000),f(1,10),f(1,2),f(9,10)]){
 let good=sub(one,delta),beta=sub(one,mul(alpha,good));if(eq(beta,zero))continue;
 let last=null;
 for(let j=1;j<100;j++){
 cases++;let p=mul(good,f(j,100)),pg=sub(good,p),x=min(alpha,div(mul(f(d),beta),p)),y=div(beta,p),ca=div(sub(beta,div(mul(p,x),f(d))),pg),cr=div(sub(beta,mul(p,y)),pg);
 ck(le(zero,ca)&&eq(cr,zero),"budget");
 ck(eq(add(mul(alpha,good),add(div(mul(p,x),f(d)),mul(pg,ca))),one),"isotropy");
 ck(eq(add(mul(alpha,good),add(mul(p,y),mul(pg,cr))),one),"isotropy");
 // squared off-diagonal coefficient in rank-one excess is x*y.
 let L=div(mul(x,y),sq(add(alpha,x)));
 ck(eq(L,mul(y,div(x,sq(add(alpha,x))))),"loss");
 let bp=div(mul(f(d),beta),alpha),t0=f(1,4*d);
 let D=le(p,bp)?div(beta,mul(f(4),mul(alpha,p))):div(mul(f(d),sq(beta)),sq(add(mul(alpha,p),mul(f(d),beta))));
 ck(eq(L,D),"branch");
 let inv=le(t0,L)?div(beta,mul(f(4),mul(alpha,L))):mul(div(beta,alpha),sub(sqrt(div(f(d),L)),f(d)));
 ck(eq(inv,p),"inverse");
 if(last!==null)ck(le(L,last)&&!eq(L,last),"monotonicity");
 last=L;
 }}
report({status:"PASS",cases,checks:counts,total:Object.values(counts).reduce((a,b)=>a+b,0)});
}
run(x=>process.stdout.write(JSON.stringify(x,null,2)+"\n"));
