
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
const one=I(1),two=I(2),zero=I(0),nine=I(9),inv=a=>div(one,a),sum=a=>a.reduce(add,zero);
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
 let A=[0,1,2].map(i=>[lo[i],hi[i]]),Rr=[lo[3],hi[3]];
 if(A[0][0]>A[1][1]||A[1][0]>A[2][1])return 1;
 A[1][0]=maxi(A[1][0],A[0][0]);A[2][0]=maxi(A[2][0],A[1][0]);A[1][1]=min(A[1][1],A[2][1]);A[0][1]=min(A[0][1],A[1][1]);
 let K=A[2],ms=A.map(x=>div(two,sub(x,one))),Ccut=inv(mul(sq(K),Rr)),mc=pos(inv(K),Ccut);if(!mc)return 0;ms.push(mc);
 let posi=add(Rr,sum(ms));if(posi[0]>=9*D)return 2;
 let P=sum(A.map(x=>inv(add(one,x)))),t=minI(one,inv(P)),mu=sub(one,t),off=sub(one,mul(two,t)),base=add(mul(t,sum(A.map(x=>add(one,x)))),mul(off,Rr));
 let DM=maxI(zero,add(div(t,P),off)),rc=div(sum([Ccut,div(DM,sq(K)),div(mul(two,mu),K)]),sub(one,Ccut));if(!rc)return 0;
 let B=A.map(x=>div(sq(add(one,div(mu,x))),sub(one,div(t,add(one,x)))));
 let qq=Array(3).fill(lower(R(1,9))),rs;
 for(let iter=0;iter<5;iter++){
 rs=A.map((x,j)=>sub(div(B[j],sub(one,div(qq[j],sq(x)))),one));
 let W=sub(nine,sum([base,rc,sum(rs)]));if(W[1]<=0)return 3;
 qq=qq.map((q,j)=>maxI(q,lower(inv(add(one,div(upper(W),lower(mul(t,add(one,A[j])))))))));
 }
 rs=A.map((x,j)=>sub(div(B[j],sub(one,div(qq[j],sq(x)))),one));
 let den=sub(three,div(three,upper(Rr)));if(den[1]<=0)return 3;
 let Tr=maxI(three,add(div(lower(Rr),three),div(four,upper(den))));
 let tri=sum([base,rc,sum(rs),mul(mul(t,add(one,A[0])),sub(Tr,three))]);
 if(tri[0]>=9*D)return 4;
 let slopes=A.map((x,j)=>sub(mul(t,add(one,x)),div(mul(B[j],sq(x)),sq(sub(sq(x),one)))));
 let slope=min(...slopes.map(x=>x[0]));
 if(slope>=0){let v=sum([base,rc,sum(A.map((x,j)=>sub(div(B[j],sub(one,inv(sq(x)))),one))),mul([slope,slope],sub(Tr,three))]);if(v[0]>=9*D)return 4}
 let Tmax=0;for(let i=0;i<5;i++){
 let allowed=sub(nine,add(lower(Rr),sum(ms.filter((_,j)=>j!==i).map(lower))));
 if(allowed[1]<0)return 2;
 let u=upper(allowed),tb=Tbound(u,upper(Rr),null,null);
 if(i<3)tb=min(tb,Tbound(u,upper(Rr),upper(A[i]),qq[i]));
 Tmax=maxi(Tmax,tb);
 }
 if(Tmax===0)return 3;
 let L=inv([Tmax,Tmax]);let diag=mul(L,Rr);
 for(let j=0;j<3;j++)diag=add(diag,div(add(qq[j],L),sub(sq(A[j]),qq[j])));
 diag=add(diag,div(add(Ccut,div(L,sq(K))),sub(one,Ccut)));
 if(diag[0]>=9*D)return 5;
 return 0
}
function run(cap=3000000){let n=0,counts=Array(6).fill(0),depth=0;let l=[...Array(3).fill(5*D/4),D],h=Array(4).fill(9*D),stack=[[l,h,0]];
while(stack.length){let [lo,hi,d]=stack.pop();n++;depth=Math.max(depth,d);if(n%10000===0)console.log(JSON.stringify({n,counts,depth,pending:stack.length}));let ok=bounds(lo,hi);if(ok){counts[ok]++;continue}if(n>=cap||d>=100)throw Error(JSON.stringify({n,counts,depth,pending:stack.length,lo:lo.map(String),hi:hi.map(String)}));let j=0;for(let i=1;i<4;i++)if(hi[i]-lo[i]>hi[j]-lo[j])j=i;let m=Math.floor((lo[j]+hi[j])/2);if(m<=lo[j]||m>=hi[j])throw Error("tiny");let v=hi.slice(),w=lo.slice();v[j]=m;w[j]=m;stack.push([w,hi,d+1],[lo,v,d+1])}
let leaves=sumCounts(counts);if(n!==2*leaves-1)throw Error("tree");console.log(JSON.stringify({n,counts,depth,leaves,status:"PASS",fallbacks}))}
function sumCounts(a){return a.reduce((s,x)=>s+x,0)}

run(2000000);
