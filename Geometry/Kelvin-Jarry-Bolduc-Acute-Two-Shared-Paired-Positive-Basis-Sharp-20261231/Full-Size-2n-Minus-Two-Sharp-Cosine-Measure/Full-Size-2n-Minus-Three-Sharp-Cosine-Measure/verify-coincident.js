
"use strict";
const D=2**20, safe=x=>{if(!Number.isSafeInteger(x))throw Error("unsafe endpoint "+x);return x};
function flB(a,b){let q=a/b;if(a<0n&&a%b)q--;return q}
let fallbacks=0;
function prodFloor(a,b,d){safe(a);safe(b);safe(d);if(d<=0)throw Error("den");let c=a*b;if(Number.isSafeInteger(c)){let q=Math.floor(c/d);for(let r of [q,q-1,q+1])if(Number.isSafeInteger(r*d)&&Number.isSafeInteger((r+1)*d)&&r*d<=c&&(r+1)*d>c)return safe(r);}fallbacks++;return safe(Number(flB(BigInt(a)*BigInt(b),BigInt(d))))}
const prodCeil=(a,b,d)=>-prodFloor(-a,b,d), min=(...a)=>Math.min(...a), maxi=(...a)=>Math.max(...a);
const I=(a,b=a)=>[safe(a*D),safe(b*D)], R=(a,b=1)=>[prodFloor(a,D,b),prodCeil(a,D,b)];
const add=(a,b)=>[safe(a[0]+b[0]),safe(a[1]+b[1])], neg=a=>[-a[1],-a[0]], sub=(a,b)=>add(a,neg(b));
function mul(a,b){let l=[prodFloor(a[0],b[0],D),prodFloor(a[0],b[1],D),prodFloor(a[1],b[0],D),prodFloor(a[1],b[1],D)],h=[prodCeil(a[0],b[0],D),prodCeil(a[0],b[1],D),prodCeil(a[1],b[0],D),prodCeil(a[1],b[1],D)];return [min(...l),maxi(...h)]}
function sq(a){return [a[0]<=0&&a[1]>=0?0:min(prodFloor(a[0],a[0],D),prodFloor(a[1],a[1],D)),maxi(prodCeil(a[0],a[0],D),prodCeil(a[1],a[1],D))]}
function div(a,b){if(b[0]<=0)return null;let p=[prodFloor(a[0],D,b[0]),prodFloor(a[0],D,b[1]),prodFloor(a[1],D,b[0]),prodFloor(a[1],D,b[1])],q=[prodCeil(a[0],D,b[0]),prodCeil(a[0],D,b[1]),prodCeil(a[1],D,b[0]),prodCeil(a[1],D,b[1])];return [min(...p),maxi(...q)]}
const one=I(1),two=I(2),zero=I(0),nine=R(901,100),inv=a=>div(one,a),sum=a=>a.reduce(add,zero);
function maxI(a,b){return [maxi(a[0],b[0]),maxi(a[1],b[1])]}
function minI(a,b){return [min(a[0],b[0]),min(a[1],b[1])]}
function clamp(a,l,h){let v=[maxi(a[0],l[0]),min(a[1],h[1])];return v[0]<=v[1]?v:null}
function lower(a){return [a[0],a[0]]}function upper(a){return [a[1],a[1]]}

const pos=(T,C)=>{let den=sub(one,C);return den[0]<=0?null:sub(div(sq(add(one,T)),den),one)};

function rtFloor(a){
 safe(a);if(a<0)throw Error("sqrt");let n=a*D;
 if(Number.isSafeInteger(n)){let q=Math.floor(Math.sqrt(n));for(let r of [q,q-1,q+1])if(r>=0&&Number.isSafeInteger(r*r)&&Number.isSafeInteger((r+1)*(r+1))&&r*r<=n&&(r+1)*(r+1)>n)return r;}
 let m=BigInt(a)*BigInt(D);if(m===0n)return 0;let v=1n<<BigInt(Math.ceil(m.toString(2).length/2));while(true){let w=(v+m/v)>>1n;if(w>=v)break;v=w}return safe(Number(v));
}
function sqrtI(a){if(a[0]<0)throw Error("sqrt");return [rtFloor(a[0]),safe(rtFloor(a[1])+1)]}
function Tbound(U,R,Aj,qj){
 if(U[0]<=0)return 0;
 if(Aj){let sqx=div(add(one,U),add(one,div(mul(add(one,U),qj),sq(add(one,Aj)))));return maxi(0,sub(sqrtI(sqx),one)[1]);}
 let den=add(one,sqrtI(add(one,mul(U,add(one,div(add(one,U),R))))));return div(U,den)[1];
}
const three=I(3),four=I(4);

function bounds(lo,hi){
 let A=[0,1,2].map(i=>[lo[i],hi[i]]),Rr=[lo[3],hi[3]];if(A[0][0]>A[1][1])return 1;
 A[1][0]=maxi(A[1][0],A[0][0]);A[0][1]=min(A[0][1],A[1][1]);
 let pp=A.map(x=>inv(add(one,x))),P=sum(pp),h=add(pp[0],pp[1]),T0=div(h,sub(one,h)),t=minI(one,inv(P)),mu=sub(one,t),off=sub(one,mul(two,t)),C12=div(sq(T0),Rr);
 if(C12[0]>=D)return 2;
 let m3=div(two,sub(A[2],one));if(add(Rr,m3)[0]>=nine[1])return 3;let m12=pos(lower(T0),lower(C12));if(!m12)return 0;
 let posi=sum([Rr,m12,m3]);if(posi[0]>=nine[1])return 3;
 let base=add(mul(t,sum(A.map(x=>add(one,x)))),mul(off,Rr));
 let r12x=div(sq(add(one,mul(mu,T0))),mul(sub(one,mul(t,h)),sub(one,C12)));if(!r12x)return 0;let r12=sub(r12x,one);
 let B=div(sq(add(one,div(mu,A[2]))),sub(one,div(t,add(one,A[2])))),qq=lower(R(1,10)),r3; if(!B)return 0;
 for(let iter=0;iter<5;iter++){r3=sub(div(B,sub(one,div(qq,sq(A[2])))),one);let W=sub(nine,sum([base,r12,r3]));if(W[1]<=0)return 4;qq=maxI(qq,lower(inv(add(one,div(upper(W),lower(mul(t,add(one,A[2]))))))));}
 r3=sub(div(B,sub(one,div(qq,sq(A[2])))),one);
 let den=sub(three,div(three,upper(Rr)));if(den[1]<=0)return 2;
 let Tr=maxI(three,add(div(lower(Rr),three),div(four,upper(den))));
 let tri=sum([base,r12,r3,mul(mul(t,add(one,minI(A[0],A[2]))),sub(Tr,three))]);if(tri[0]>=nine[1])return 4;
 let U12=upper(sub(nine,sum([lower(Rr),lower(m3)]))),U3=upper(sub(nine,sum([lower(Rr),lower(m12)]))),U0=upper(sub(nine,sum([lower(Rr),lower(m12),lower(m3)])));
 let Tmax=maxi(Tbound(U12,upper(Rr),null,null),min(Tbound(U3,upper(Rr),null,null),Tbound(U3,upper(Rr),upper(A[2]),qq)),Tbound(U0,upper(Rr),null,null));
 if(Tmax===0)return 2;let L=inv([Tmax,Tmax]),diag=sum([mul(L,Rr),div(add(C12,mul(L,sq(T0))),sub(one,C12)),div(add(qq,L),sub(sq(A[2]),qq))]);if(diag[0]>=nine[1])return 5;return 0
}
function run(cap=1000000){let n=0,counts=Array(6).fill(0),depth=0;let l=[...Array(3).fill(R(6,5)[0]),D],h=Array(4).fill(10*D),stack=[[l,h,0]];while(stack.length){let [lo,hi,d]=stack.pop();n++;depth=Math.max(depth,d);let ok=bounds(lo,hi);if(ok){counts[ok]++;continue}if(n>=cap||d>=100)throw Error("unresolved");let j=0;for(let i=1;i<4;i++)if(hi[i]-lo[i]>hi[j]-lo[j])j=i;let m=Math.floor((lo[j]+hi[j])/2);if(m<=lo[j]||m>=hi[j])throw Error(JSON.stringify({lo,hi,d,n,counts}));let v=hi.slice(),w=lo.slice();v[j]=m;w[j]=m;stack.push([w,hi,d+1],[lo,v,d+1])}let leaves=counts.reduce((s,x)=>s+x,0);if(n!==2*leaves-1)throw Error("tree");console.log(JSON.stringify({n,counts,depth,leaves,status:"PASS",fallbacks}))}
run();
