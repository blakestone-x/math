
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
const one=I(1),two=I(2),zero=I(0),nine=R(12001,1000),inv=a=>div(one,a),sum=a=>a.reduce(add,zero);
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

const four=I(4),nine2=I(9);
function bounds(lo,hi){
 let h=[lo[0],hi[0]],p=[lo[1],hi[1]],q=[lo[2],hi[2]],Rr=[lo[3],hi[3]];
 if(p[0]>q[1])return 1;
 q[0]=maxi(q[0],p[0]);p[1]=min(p[1],q[1]);
 let P=sum([h,p,q]),tau=minI(one,inv(P)),off=sub(one,mul(two,tau));
 if(h[0]>=D)return 2;
 let TT=lower(div(lower(h),sub(one,lower(h)))),CC=lower(div(sq(TT),Rr));if(CC[0]>=D)return 2;
 let ms=[p,q].map(x=>div(mul(two,x),sub(one,mul(two,x))));if(ms.some(x=>x===null))return 0;
 let posi=sum([Rr,pos(TT,CC),...ms]);if(posi[0]>=nine[1])return 3;
 let base=add(mul(tau,sum([div(four,h),inv(p),inv(q)])),mul(off,Rr));
 let B12=lower(div(sub(one,mul(upper(tau),lower(h))),sq(sub(one,lower(h)))));
 let r12=sub(div(B12,sub(one,CC)),one);
 let phi=[],slope=[],tangent=[];
 for(let x of [p,q]){
   let K=sq(div(x,sub(one,x))),B=div(sub(one,mul(tau,x)),sq(sub(one,x))),D0=div(tau,x);
   if(K[1]>=D||!B||!D0)return 0;
   let dd=sub(D0,div(mul(B,K),sq(sub(one,K))));let at=sub(div(B,sub(one,K)),one);
   let general=sum([mul(D0,sub(K,one)),sub(B,one),mul(two,sqrtI(mul(mul(D0,B),K)))]);
   phi.push(dd[0]>=0?at:general);slope.push(dd);tangent.push(at);
 }
 let tri=sum([base,r12,...phi]);if(tri[0]>=nine[1])return 4;
 let ds=minI(div(tau,h),slope.reduce(minI));if(ds[0]>=0){
   let den=sub(four,div(four,upper(Rr)));if(den[1]<=0)return 2;let Tr=maxI(four,add(div(lower(Rr),four),div(nine2,upper(den))));
   let tr=sum([base,r12,...tangent,mul(ds,sub(Tr,four))]);if(tr[0]>=nine[1])return 5;
 }
 return 0;
}
function run(cap=1000000){let n=0,counts=Array(6).fill(0),depth=0,l=[R(1,7)[0],R(1,14)[0],R(1,14)[0],D],h=[D,R(6,13)[1],R(6,13)[1],nine[1]],stack=[[l,h,0]];while(stack.length){let [lo,hi,d]=stack.pop();n++;depth=Math.max(depth,d);let ok=bounds(lo,hi);if(ok){counts[ok]++;continue}if(n%100000===0)console.log(JSON.stringify({n,counts,depth,pending:stack.length}));if(n>=cap||d>=100){console.log(JSON.stringify({n,counts,depth,lo:lo.map(x=>x/D),hi:hi.map(x=>x/D),status:"UNRESOLVED",fallbacks}));return}let j=0;for(let i=1;i<4;i++)if((hi[i]-lo[i])*(i===3?.08:1)>(hi[j]-lo[j])*(j===3?.08:1))j=i;let m=Math.floor((lo[j]+hi[j])/2);if(m<=lo[j]||m>=hi[j])throw Error("no progress");let v=hi.slice(),w=lo.slice();v[j]=m;w[j]=m;stack.push([w,hi,d+1],[lo,v,d+1])}let leaves=counts.reduce((s,x)=>s+x,0);if(n!==2*leaves-1)throw Error("tree");console.log(JSON.stringify({n,counts,depth,leaves,status:"PASS",fallbacks}))}
run();
