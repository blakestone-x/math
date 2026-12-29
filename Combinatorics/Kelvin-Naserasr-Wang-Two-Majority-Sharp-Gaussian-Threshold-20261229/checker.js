"use strict";
const assert=(b)=>{if(!b)throw Error("failure")};
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);assert(b!==0n);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),lt=(a,b)=>a[0]*b[1]<b[0]*a[1],sq=a=>mul(a,a);
const one=Q(1),two=Q(2);
function atanBracket(x){let s=Q(0),term=x,lo,hi;for(let i=0;i<=26;i++){s=add(s,div(term,Q(2*i+1)));if(i===25)lo=s;if(i===26)hi=s;term=neg(mul(term,sq(x)))}return [lo,hi]}
const a=atanBracket(Q(1,5)),b=atanBracket(Q(1,239)),pi=[sub(mul(Q(16),a[0]),mul(Q(4),b[1])),sub(mul(Q(16),a[1]),mul(Q(4),b[0]))];
// e^x, x between zero and one. Tail after 30 terms bounded by next term times 32/31.
function expBracket(x){assert(lt(Q(0),x)&&lt(x,one));let s=one,t=one;for(let i=1;i<=30;i++){t=div(mul(t,x),Q(i));s=add(s,t)}let nxt=div(mul(t,x),Q(31));return [s,add(s,mul(nxt,Q(32,31)))]}
// integral from 0 to y of exp(-t^2), 0<y<1. Alternating terms.
function integralBracket(y){assert(lt(Q(0),y)&&lt(y,one));let s=Q(0),t=y,lo,hi;for(let i=0;i<=22;i++){s=add(s,div(t,Q(2*i+1)));if(i===21)lo=s;if(i===22)hi=s;t=neg(div(mul(t,sq(y)),Q(i+1)))}return [lo,hi]}
function terms(c,z){return [div(mul(c,z),two), div(mul(c,add(z,div(two,z))),two)]}
function stationary(c,z,sgn){let u=div(one,sq(z)),lhs=sub(mul(two,u),one),rhs=expBracket(mul(sq(c),add(one,u)));assert(sgn>0?lt(rhs[1],lhs):lt(lhs,rhs[0]))}
const c0=Q(515414,1000000),c1=Q(515416,1000000),z0=Q(82717562,100000000),zl=Q(82717375,100000000),zh=Q(82717379,100000000);
let [x,y]=terms(c0,z0),sum=add(integralBracket(x)[1],integralBracket(y)[1]);assert(lt(mul(Q(4),sq(sum)),pi[0]));
stationary(c1,zl,+1);stationary(c1,zh,-1);
// On this interval z<sqrt(2), the first argument grows and second falls.
assert(lt(sq(zh),two));
x=terms(c1,zl)[0];y=terms(c1,zh)[1];sum=add(integralBracket(x)[0],integralBracket(y)[0]);assert(lt(pi[1],mul(Q(4),sq(sum))));
console.log("certified 0.515414 < c* < 0.515416");
function C(n,k){if(k<0||k>n)return 0n;k=Math.min(k,n-k);let b=1n;for(let i=1;i<=k;i++)b=b*BigInt(n-k+i)/BigInt(i);return b}
function H(k,s,a){let x=C(2*a+1,a),b=2*(k-a)+s-2,r=k-a,y=C(b,r),sum=0n;for(let i=0;i<s&&i<=a&&r+i<=b;i++){sum+=x*y;x=x*BigInt(a-i)/BigInt(a+i+2);y=y*BigInt(b-r-i)/BigInt(r+i+1)}return sum}
let cases=0,s2=0,diag=[];
for(let k=2;k<=120;k++){let s=2,start=H(k,s,0),min=start,idx=0,nmin=1;assert(start===C(2*k,k));for(let a=1;a<k;a++){let h=H(k,s,a);if(h<min){min=h;idx=a;nmin=1}else if(h===min)nmin++;cases++}assert(idx===(k<=9?0:Math.floor(k/2)-1)&&nmin===1);s2++}
for(let k of [25,50,100,200,400]){
 let cutoff=0;for(let s=1;s<=Math.ceil(Math.sqrt(k));s++){const base=H(k,s,0);let min=base;for(let a=1;a<k;a++){let h=H(k,s,a);if(h<min)min=h;cases++}if(min<base)cutoff=s}
 diag.push([k,cutoff]);
}
console.log({s2,cases,diag});
