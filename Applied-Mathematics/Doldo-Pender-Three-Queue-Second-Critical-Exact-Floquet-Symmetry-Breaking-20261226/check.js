// Exact fixed-point outward interval certificate; only approximate z seeds, verified by exact interval sign, with exact bisection fallback.

const S=10n**24n;
function fl(n,d){if(d<0n)return fl(-n,-d);return n>=0n?n/d:-((-n+d-1n)/d)}
const ce=(n,d)=>-fl(-n,d);
const I=(n,d=1n)=>[fl(BigInt(n)*S,BigInt(d)),ce(BigInt(n)*S,BigInt(d))];
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const mn=a=>a.reduce((x,y)=>x<y?x:y),mx=a=>a.reduce((x,y)=>x>y?x:y);
const mul=(a,b)=>{let v=a.flatMap(x=>b.map(y=>x*y));return [fl(mn(v),S),ce(mx(v),S)]};
const inv=a=>{if(a[0]<=0n&&a[1]>=0n)throw Error("zero denominator");return [fl(S*S,a[1]),ce(S*S,a[0])]};
const div=(a,b)=>mul(a,inv(b)), sq=a=>mul(a,a), one=I(1),zero=I(0);
function expp(x){if(x<0n||x>10n*S)throw Error("exp domain");let term=one,sum=one;for(let j=1;j<=48;j++){term=div(mul(term,[x,x]),I(j));sum=add(sum,term)}term=div(mul(term,[x,x]),I(49));let tail=div(term,sub(one,div([x,x],I(50))));return [sum[0],sum[1]+tail[1]]}
const exp=a=>[expp(a[0])[0],expp(a[1])[1]];
const tanh=d=>{let e=exp(mul(I(2),d));return div(sub(e,one),add(e,one))};
const cosh2=d=>{let e=exp(d);return add(e,inv(e))};
function zbr(d){let lo=0n,hi=S/3n+1n;let k=cosh2([d,d]);for(let q=0;q<70;q++){let z=(lo+hi)/2n;if(z==lo||z==hi)break;let w=mul(k,[z,z]),r=mul(sub(one,[z,z]),exp(sub(I(5),mul(I(15),[z,z]))));if(w[1]<r[0])lo=z;else if(w[0]>r[1])hi=z;else {break}}return [lo,hi]}

function zfast(d){let x=Number(d)/Number(S),lo=0,hi=1/3;for(let i=0;i<44;i++){let z=(lo+hi)/2;if(2*Math.cosh(x)*z>(1-z)*Math.exp(5-15*z))hi=z;else lo=z}let a=BigInt(Math.floor(lo*1e12)-2)*S/1000000000000n,b=BigInt(Math.ceil(hi*1e12)+2)*S/1000000000000n,k=cosh2([d,d]);function sig(z){return sub(mul(k,[z,z]),mul(sub(one,[z,z]),exp(sub(I(5),mul(I(15),[z,z])))))}if(sig(a)[1]<0n&&sig(b)[0]>0n)return [a,b];return zbr(d)}
const cache=new Map();function Z(d){if(!cache.has(d))cache.set(d,zfast(d));return cache.get(d)}

function evald(l,h){let d=[l,h],z=[Z(h)[0],Z(l)[1]],P=sub(one,z),t=[tanh([l,l])[0],tanh([h,h])[1]],t2=sq(t),D=div(d,t),c=div(I(1),mul(I(5),P)),b=div(mul(I(2),D),P),a=div(sub(I(10),b),add(I(10),b)),u=add(one,a);
let E=add(mul(sub(add(one,c),t2),sub(one,mul(I(3),mul(z,D)))),mul(z,t2));
let A=add(neg(a),mul(mul(u,D),sub(one,mul(P,t2)))),B=sub(a,mul(I(3),mul(mul(u,z),D)));
let H2=mul(I(3),mul(mul(sq(u),sq(z)),mul(sq(D),t2))),J=sub(one,add(mul(A,B),H2));
let zp=neg(div(mul(mul(z,P),t),add(one,mul(I(15),mul(z,P))))),tp=sub(one,t2),Dp=div(sub(t,mul(d,tp)),t2),cp=div(mul(c,zp),P);
let Eprime=add(add(mul(sub(cp,mul(I(2),mul(t,tp))),sub(one,mul(I(3),mul(z,D)))),mul(sub(add(one,c),t2),neg(mul(I(3),add(mul(zp,D),mul(z,Dp)))))),add(mul(zp,t2),mul(I(2),mul(mul(z,t),tp))));
return {E,J,Eprime,b,z}
}
function num(a){return a.map(x=>Number(x)/Number(S))}


function evalnear(l,h){let v=sq([tanh([l,l])[0],tanh([h,h])[1]]);if(v[1]>22n*S/100n)throw Error('series range');let z=[Z(h)[0],l===0n?S/3n+1n:Z(l)[1]],P=sub(one,z),g=mul(z,P),zp=neg(div(g,mul(I(2),mul(sub(one,v),add(one,mul(I(15),g)))))),gp=mul(zp,sub(one,mul(I(2),z))),zpp=mul(zp,add(div(gp,mul(g,add(one,mul(I(15),g)))),inv(sub(one,v))));
let c=div(I(1),mul(I(5),P)),cp=div(mul(c,zp),P),cpp=mul(c,add(div(zpp,P),mul(I(2),sq(div(zp,P)))));
let ds=[];for(let k=0;k<3;k++){let pow=one,p=zero;for(let n=k;n<64;n++){let coeff=1;for(let j=0;j<k;j++)coeff*=n-j;p=add(p,mul(I(coeff,2*n+1),pow));pow=mul(pow,v)}p[1]+=1000n;ds.push(p)}
let [D,Dp,Dpp]=ds,C=sub(add(one,c),v),Cp=sub(cp,one),Cpp=cpp,B=sub(one,mul(I(3),mul(z,D))),Bp=neg(mul(I(3),add(mul(zp,D),mul(z,Dp)))),Bpp=neg(mul(I(3),add(add(mul(zpp,D),mul(I(2),mul(zp,Dp))),mul(z,Dpp))));
let Epp=add(add(add(mul(Cpp,B),mul(I(2),mul(Cp,Bp))),mul(C,Bpp)),add(mul(I(2),zp),mul(v,zpp)));
let b=div(mul(I(2),D),P),a=div(sub(I(10),b),add(I(10),b)),u=add(one,a),A=add(neg(a),mul(mul(u,D),sub(one,mul(P,v)))),B2=sub(a,mul(I(3),mul(mul(u,z),D))),H2=mul(I(3),mul(mul(sq(u),sq(z)),mul(sq(D),v))),J=sub(one,add(mul(A,B2),H2));
return {Epp,J}}


const Vadd=(a,b)=>a.map((x,i)=>add(x,b[i])),Vsub=(a,b)=>a.map((x,i)=>sub(x,b[i])),scale=(s,a)=>a.map(x=>mul(s,x)),dot=(a,b)=>add(mul(a[0],b[0]),mul(a[1],b[1]));
function normal(lo,hi){let d=[lo,hi],z=[Z(hi)[0],Z(lo)[1]],P=sub(one,z),t=[tanh([lo,lo])[0],tanh([hi,hi])[1]],tp=sub(one,sq(t)),D=div(d,t),b=div(mul(I(2),D),P),a=div(sub(I(10),b),add(I(10),b)),K=mul(I(10),sub(one,a)),g=mul(z,P);
let A=add(neg(a),mul(div(K,I(2)),mul(P,sub(one,mul(P,sq(t)))))),B=mul(I(3,4),mul(K,mul(g,t))),C=neg(mul(K,mul(g,t))),Q=sub(a,mul(I(3,2),mul(K,g)));
let v=[one,neg(div(add(A,one),B))],wt=[one,neg(div(add(A,one),C))],w=scale(inv(dot(wt,v)),wt);
function derivative(v){let [x,y]=v,s1=neg(add(mul(t,x),mul(I(3,2),y))),s2=neg(mul(tp,sq(x))),s3=mul(I(2),mul(mul(t,tp),mul(sq(x),x)));
let t1=mul(tp,x),t2=neg(mul(I(2),mul(mul(t,tp),sq(x)))),t3=neg(mul(I(2),mul(tp,mul(sub(one,mul(I(3),sq(t))),mul(sq(x),x)))));
let z1=mul(g,s1),z2=mul(g,add(mul(sub(one,mul(I(2),z)),sq(s1)),s2)),z3=mul(g,add(add(mul(sub(one,mul(I(6),g)),mul(sq(s1),s1)),mul(I(3),mul(sub(one,mul(I(2),z)),mul(s1,s2)))),s3));
return {B:[mul(div(K,I(2)),sub(sub(mul(P,t2),mul(I(2),mul(z1,t1))),mul(z2,t))),mul(K,z2)],C:[mul(div(K,I(2)),sub(sub(sub(mul(P,t3),mul(I(3),mul(z1,t2))),mul(I(3),mul(z2,t1))),mul(z3,t))),mul(K,z3)]}}
let der=derivative(v),matdet=sub(mul(sub(one,A),sub(one,Q)),mul(B,C)),h=[div(add(mul(sub(one,Q),der.B[0]),mul(B,der.B[1])),matdet),div(add(mul(C,der.B[0]),mul(sub(one,A),der.B[1])),matdet)];
let Bvh=scale(I(1,2),Vsub(Vsub(derivative(Vadd(v,h)).B,der.B),derivative(h).B));
let cc=add(mul(I(1,2),dot(w,Bvh)),mul(I(1,6),dot(w,der.C)));
return {cc,v,w,h,matdet,trace:add(A,Q)}}


function cert(l,h,test,ev=evald){let stack=[[l,h]],count=0,yes=0,minW=S;while(stack.length){let [a,b]=stack.pop();let q=ev(a,b);count++;if(test(q)){yes++;if(b-a<minW)minW=b-a}else{let m=(a+b)/2n;if(b-a<10000000000n)throw Error("failed "+Number(a)/Number(S));stack.push([a,m],[m,b])}}return {count,yes,minW:Number(minW)/Number(S)}}
const d=x=>BigInt(x)*S/1000n;
console.log(cert(d(0),d(500),q=>q.Epp[0]>0n&&q.J[0]>0n,evalnear));
console.log(cert(d(500),d(1000),q=>q.Eprime[0]>0n&&q.J[0]>0n));
console.log(cert(d(1000),d(2370),q=>q.E[0]>0n&&q.J[0]>0n));
console.log(cert(d(2370),d(2380),q=>q.Eprime[1]<0n&&q.J[0]>0n));
console.log(cert(d(2380),d(4190),q=>q.E[1]<0n));


function require(p,msg){if(!p)throw Error(msg)}
function pos(a){return a[0]>0n}function negv(a){return a[1]<0n}
require(pos(evald(d(2370),d(2370)).E),'left sign');require(negv(evald(d(2380),d(2380)).E),'right sign');require(evald(d(4190),d(4190)).b[0]>10n*S,'physical upper');
let lo=d(2370),hi=d(2380);
for(let i=0;i<20;i++){let mid=(lo+hi)/2n,q=evald(mid,mid);if(pos(q.E))lo=mid;else if(negv(q.E))hi=mid;else throw Error('ambiguous root sign')}
let q=evald(lo,hi),ratio=div(add(I(10),q.b),sub(I(10),q.b));
require(exp(I(15242943,10000000))[1]<ratio[0],'delay lower');
require(exp(I(15242945,10000000))[0]>ratio[1],'delay upper');
let nf=normal(lo,hi);
require(nf.cc[0]>S/110n&&nf.cc[1]<S/100n,'positive flip coefficient');
require(nf.v[1][1]<0n,'third queue direction');
require(nf.trace[0]>-2n*S&&nf.trace[1]<0n,'other eigenvalue strictly inside unit disk');
console.log({rootScaled:[String(lo),String(hi)],b:num(q.b),delayBracket:[1.5242943,1.5242945],normal:num(nf.cc),thirdDirection:num(nf.v[1]),trace:num(nf.trace)})
