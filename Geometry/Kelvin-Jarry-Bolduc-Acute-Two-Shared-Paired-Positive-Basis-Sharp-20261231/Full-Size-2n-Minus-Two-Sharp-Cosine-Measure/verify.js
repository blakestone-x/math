
"use strict";
const D=1n<<30n;
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<=0n)throw Error("den");return [a,b]};
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>R(-a[0],a[1]), sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]), sq=a=>mul(a,a);
const div=(a,b)=>{if(b[0]<=0n)throw Error("nonpositive denominator");return R(a[0]*b[1],a[1]*b[0])};
const inv=a=>div(R(1),a), cmp=(a,b)=>a[0]*b[1]-b[0]*a[1];
const sum=(...a)=>a.reduce(add,R(0)), max=(a,b)=>cmp(a,b)>0?a:b;
const six=R(601,100),one=R(1),two=R(2);
const pos=(x,c)=>sub(div(sq(add(one,inv(x))),sub(one,c)),one);
function bounds(lo,hi,mode){
 const [a,b,r]=lo.map(x=>R(x,D)),[A,B,s]=hi.map(x=>R(x,D));
 const ql=sub(one,sq(r)),qh=sub(one,sq(s)),K=max(A,B),c=div(add(one,r),mul(two,sq(K)));
 if(mode==='small'){
 const bmin=inv(B),amin=div(add(one,bmin),A),C=mul(ql,sq(amin));
 if(cmp(C,one)>=0)return [3,one];
 const M=sum(div(two,add(one,s)),sub(div(sq(sum(one,amin,bmin)),sub(one,C)),one),pos(B,div(ql,sq(B))));
 if(cmp(M,six)>=0)return [1,M];
 const G=sum(div(sum(a,b,mul(two,r)),qh),div(mul(sum(ql,a,neg(inv(b))),sq(amin)),sub(one,C)),div(sum(ql,b,neg(inv(a))),sub(sq(B),ql)));
 return [cmp(G,six)>=0?2:0,G];
 }
 const ca=div(ql,sq(A)),cb=div(ql,sq(B));
 // Each positive-corner contribution is monotone in lower magnitude and lower C.
 const M=sum(div(two,add(one,s)),pos(A,ca),pos(B,cb),pos(K,c));
 if(cmp(M,six)>=0)return [1,M];
 const H=sub(one,r);
 const det=sub(mul(add(one,a),add(one,b)),sq(H));
 const den=sum(mul(add(one,B),sq(A)),mul(two,mul(H,mul(A,B))),mul(add(one,A),sq(B)));
 const GA=div(sum(ql,a,neg(inv(b))),sub(sq(A),ql));
 const GB=div(sum(ql,b,neg(inv(a))),sub(sq(B),ql));
 const G=sum(div(sum(a,b,mul(two,r)),qh),GA,GB,div(det,mul(den,sub(one,c))));
 return [cmp(G,six)>=0?2:0,G];
}
function run(mode){let n=0,m=0,g=0,cut=0,deep=0;
function rec(lo,hi,dep=0){
 n++;deep=Math.max(deep,dep);
 const [ok,z]=bounds(lo,hi,mode);
 if(ok){if(ok===1)m++;else if(ok===2)g++;else cut++;return;}
 if(dep>=90||n>=5000000)throw Error("unresolved "+JSON.stringify([lo.map(String),hi.map(String),dep,n]));
 let d=0;if(hi[1]-lo[1]>hi[d]-lo[d])d=1;if(hi[2]-lo[2]>hi[d]-lo[d])d=2;
 let mid=(lo[d]+hi[d])>>1n;if(mid<=lo[d]||mid>=hi[d])throw Error("rounding");
 let u=hi.slice(),v=lo.slice();u[d]=mid;v[d]=mid;rec(lo,u,dep+1);rec(v,hi,dep+1);
}
rec([D,D,-11n*D/16n],[7n*D,7n*D,0n]);
if(n!==2*(m+g+cut)-1)throw Error("tree");
console.log(JSON.stringify({mode,nodes:n,positive:m,triangle:g,impossible:cut,depth:deep}));}
run('cut');run('small');
