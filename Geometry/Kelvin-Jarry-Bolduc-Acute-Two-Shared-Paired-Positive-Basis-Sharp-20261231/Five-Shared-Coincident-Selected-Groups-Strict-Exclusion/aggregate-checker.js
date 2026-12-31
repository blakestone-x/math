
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



const r=5,beta=R(15001,1000),rr=I(5),rrminus=I(16);
function bounds(lo,hi){
 let h=[lo[0],hi[0]],P=[lo[1],hi[1]],Rr=[lo[2],hi[2]],gs=[2,3];
 if(h[0]>=D)return 2;
 let p=div(P,I(3)),tau=minI(one,inv(add(h,P))),off=sub(one,mul(two,tau));
 if(p[1]>=D/2)return 0;
 let T0=lower(div(lower(h),sub(one,lower(h)))),C0=lower(div(sq(T0),Rr));if(C0[0]>=D)return 2;
 let Kp=lower(sq(div(lower(p),sub(one,lower(p))))),Cp=lower(div(Kp,Rr));if(Cp[0]>=D)return 2;
 let m0=maxI(pos(T0,C0),lower(div(mul(two,lower(h)),sub(two,mul(two,lower(h))))));
 let m1=maxI(mul(I(3),sub(div(inv(sq(sub(one,lower(p)))),sub(one,Cp)),one)),mul(I(3),div(mul(two,p),sub(one,mul(two,p)))));
 if(sum([Rr,m0,m1])[0]>=beta[1])return 3;
 Rr[1]=min(Rr[1],beta[1]-add(m0,m1)[0]);if(Rr[1]<Rr[0])return 3;
 // Group pair and aggregate three distinct singleton rows, using Jensen on sqrt triangular gap numerator.
 let B0=lower(div(sub(one,mul(upper(tau),lower(h))),sq(sub(one,lower(h)))));
 let B1=lower(mul(I(3),div(sub(one,mul(upper(tau),lower(p))),sq(sub(one,lower(p))))));
 C0=lower(div(sq(T0),upper(Rr)));Cp=lower(div(Kp,upper(Rr)));if(C0[0]>=D||Cp[0]>=D)return 2;
 let r0=sub(div(B0,sub(one,C0)),one),r1=sub(div(B1,sub(one,Cp)),I(3));
 let base=add(mul(tau,add(div(I(4),h),div(I(9),P))),mul(off,Rr));
 let W=sub(beta,sum([base,r0,r1]));if(W[1]<0)return 4;
 let hs=[h,P],Bs=[B0,B1],Ks=[lower(div(sq(T0),two)),lower(mul(I(3),Kp))],rs=[r0,r1],phis=[],tangs=[],slopes=[];
 for(let i=0;i<2;i++){
   let g=gs[i],hh=hs[i],B=Bs[i],K=Ks[i],r0=rs[i];
   let Umax=upper(minI(mul(I(g),beta),add(I(g),div(mul(upper(W),upper(hh)),lower(tau)))));
   let fac=add(one,div(I(2*(g-1)),add(one,sqrtI(add(sub(Umax,I(g)),one)))));
   let D0=lower(mul(div(tau,hh),fac));
   let gen=sum([mul(D0,sub(K,I(g))),sub(B,I(i===0?1:3)),mul(two,sqrtI(mul(mul(D0,B),K)))]);
   let best=gen, at0=r0, slope0=D0;
   if(K[1]<g*D){
     let delta=sub(D0,div(mul(B,K),sq(sub(I(g),K))));
     let at=sub(div(mul(B,I(g)),sub(I(g),K)),I(i===0?1:3));
     if(delta[0]>=0){best=at;if(at[0]>r0[0]){at0=at;slope0=delta;}}
   }
   phis.push(maxI(r0,best));tangs.push(at0);slopes.push(slope0);
 }
 if(sum([base,...phis])[0]>=beta[1])return 4;
 if(slopes.every(v=>v[0]>0)){
   let denom=sum(slopes.map((v,i)=>div(I(gs[i]),lower(v))));
   let rden=upper(sub(Rr,one));if(rden[1]<=0)return 2;
   let gain=div(lower(sq(sub(Rr,rr))),mul(rden,upper(denom)));
   if(sum([base,...tangs,gain])[0]>=beta[1])return 5;
 }
 return 0;
}
function run(cap=3000000){let n=0,counts=Array(6).fill(0),depth=0,l=[R(2,17)[0],R(3,17)[0],D],h=[D,R(45,32)[1],beta[1]],stack=[[l,h,0]];
 while(stack.length){let [lo,hi,d]=stack.pop();n++;depth=Math.max(depth,d);let ok=bounds(lo,hi);if(ok){counts[ok]++;continue}
 if(n%100000===0)console.log(JSON.stringify({n,counts,depth,pending:stack.length}));
 if(n>=cap||d>=100){console.log(JSON.stringify({n,counts,depth,lo:lo.map(x=>x/D),hi:hi.map(x=>x/D),status:"UNRESOLVED",fallbacks}));return false}
 let j=0;for(let i=1;i<3;i++)if((hi[i]-lo[i])*(i===2?.08:1)>(hi[j]-lo[j])*(j===2?.08:1))j=i;let mid=Math.floor((lo[j]+hi[j])/2);if(mid<=lo[j]||mid>=hi[j]){console.log(JSON.stringify({n,counts,depth,lo,hi,status:"UNRESOLVED_RESOLUTION",fallbacks}));return false;}let v=hi.slice(),w=lo.slice();v[j]=mid;w[j]=mid;stack.push([w,hi,d+1],[lo,v,d+1])}
 let leaves=counts.reduce((s,x)=>s+x,0);if(n!==2*leaves-1)throw Error("tree");console.log(JSON.stringify({n,counts,depth,leaves,status:"PASS",fallbacks}));return true}
if(!run())throw Error('unresolved');
