

const O=1,Z=0; const buf=new ArrayBuffer(8),dv=new DataView(buf);
function bitUp(x){if(x===Infinity)return x;if(x===0)return Number.MIN_VALUE;if(!Number.isFinite(x))throw Error("nonfinite");dv.setFloat64(0,x,false);let h=dv.getUint32(0,false),l=dv.getUint32(4,false);if(x>0){if(l===0xffffffff){l=0;h++}else l++}else{if(l===0){l=0xffffffff;h--}else l--}dv.setUint32(0,h,false);dv.setUint32(4,l,false);return dv.getFloat64(0,false)}
function up(x){if(x===Infinity)return x;if(!Number.isFinite(x))throw Error('nonfinite');let y=x+Math.abs(x)*3.552713678800501e-15+Number.MIN_VALUE;return y>x?y:bitUp(x)}
function dn(x){return -up(-x)}
const I=x=>[x,x],one=I(1),two=I(2);
function add(a,b){return[dn(a[0]+b[0]),up(a[1]+b[1])]}
function neg(a){return[-a[1],-a[0]]}
function sub(a,b){return add(a,neg(b))}
function mul(a,b){let c=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return[dn(Math.min(...c)),up(Math.max(...c))]}
function div(a,b){if(b[0]<=0)throw Error("denominator");let c=[a[0]/b[0],a[0]/b[1],a[1]/b[0],a[1]/b[1]];return[dn(Math.min(...c)),up(Math.max(...c))]}
function sq(a){if(a[0]>=0)return[Math.max(0,dn(a[0]*a[0])),up(a[1]*a[1])];if(a[1]<=0)return sq(neg(a));return[0,up(Math.max(a[0]*a[0],a[1]*a[1]))]}
function R(n,d){return div(I(n),I(d))}
const PI=[R(3141592653589,1e12)[0],R(3141592653590,1e12)[1]],PI2=div(PI,two),PI4=div(PI,I(4));
const atanCache=new Map(),athCache=new Map();
function atSmall(a){a=[Math.max(0,a[0]),a[1]];let aa=sq(a),p=a,sum=I(0);for(let j=0;j<18;j++){let term=div(p,I(2*j+1));sum=add(sum,j%2?neg(term):term);p=mul(p,aa)}let err=div(p,I(37));return[sum[0],up(sum[1]+err[1])]}
function atanPos(x){if(atanCache.has(x))return atanCache.get(x);let r=atanRaw(x);if(atanCache.size<500000)atanCache.set(x,r);return r}
function atanRaw(x){if(x===0)return I(0);if(x>1){let r=div(one,I(x));return sub(PI2,[atanPos(r[0])[0],atanPos(r[1])[1]])}if(x>.5){let z=div(sub(one,I(x)),add(one,I(x)));return sub(PI4,atSmall(z))}return atSmall(I(x))}
function logSmall(z){z=[Math.max(1,z[0]),z[1]];let r=div(sub(z,one),add(z,one));r=[Math.max(0,r[0]),r[1]];let r2=sq(r),p=r,sum=I(0);for(let j=0;j<16;j++){sum=add(sum,div(p,I(2*j+1)));p=mul(p,r2)}let rem=div(p,mul(I(33),sub(one,r2)));let lo=mul(two,sum),hi=mul(two,add(sum,rem));return[lo[0],hi[1]]}
const LOG2=logSmall(I(2));
function logPos(q){let n=0;while(q[0]>=2){q=div(q,two);q[0]=Math.max(1,q[0]);n++}return add(logSmall(q),mul(I(n),LOG2))}
function atanhPos(x){if(athCache.has(x))return athCache.get(x);let r=x===0?I(0):div(logPos(div(add(one,I(x)),sub(one,I(x)))),two);if(athCache.size<500000)athCache.set(x,r);return r}
function atanSignedPos(x){return x>=0?atanPos(x):neg(atanPos(-x))}
function atanSigned(a){return[atanSignedPos(a[0])[0],atanSignedPos(a[1])[1]]}
function ratioAtan(y,x){if(x===0){if(y===0)return[-PI2[1],PI2[1]];return y>0?PI2:neg(PI2)}return atanSigned(div(I(y),I(x)))}
function atan2I(Y,X){let lo=Y[0]===0?0:ratioAtan(Y[0],Y[0]>0?X[1]:X[0])[0],hi=Y[1]===0?0:ratioAtan(Y[1],Y[1]>0?X[0]:X[1])[1];if(Y[0]===0&&Y[1]===0&&X[0]===0&&X[1]===0)return[-PI2[1],PI2[1]];return[lo,hi]}
function sqrtI(a){let lo=Math.sqrt(Math.max(0,a[0])),hi=Math.sqrt(a[1]);while(sq(I(lo))[1]>a[0]&&lo>0)lo=dn(lo);while(sq(I(hi))[0]<a[1])hi=up(hi);return[lo,hi]}
function sinI(x){let aa=sq(I(x)),p=I(x),s=I(x);for(let j=1;j<=12;j++){p=div(mul(p,aa),I(2*j*(2*j+1)));s=add(s,j%2?neg(p):p)}let next=div(mul(p,aa),I(26*27));return[sub(s,next)[0],s[1]]}
function cosI(x){let aa=sq(I(x)),p=one,s=one;for(let j=1;j<=12;j++){p=div(mul(p,aa),I((2*j-1)*2*j));s=add(s,j%2?neg(p):p)}let next=div(mul(p,aa),I(25*26));return[sub(s,next)[0],s[1]]}
const z=sub(I(5),mul(two,sqrtI(I(5)))),h=div(one,sqrtI(add(z,two))),ts=mul(h,sqrtI(z)),tr=div(h,sqrtI(z)),as=atanSigned(ts),ar=atanSigned(tr),wSp=div(add(z,I(3)),mul(two,mul(add(z,one),sqrtI(add(z,two))))),wR=h,rt=sqrtI(two);
function endpoint(H,T,W){let ss=[sinI(T[0])[0],sinI(T[1])[1]],cc=[cosI(T[1])[0],cosI(T[0])[1]],s2=sq(ss),c2=sq(cc),h2=sq(H),D=add(mul(h2,c2),s2),D2=sq(D),Sin2=mul(two,mul(ss,cc)),Cos2=sub(c2,s2),E=sub(one,h2);
let hh=neg(add(mul(ss,cc),div(mul(mul(W,H),mul(ss,mul(c2,cc))),D2)));
let ht=add(neg(mul(H,Cos2)),div(mul(W,sub(mul(h2,c2),s2)),mul(two,D2)));
let tt=add(neg(mul(E,Sin2)),div(mul(mul(W,H),mul(E,Sin2)),mul(two,D2)));return{hh,ht,tt}}

/* Generic T5 local mixed-dual Hessian checker.
 * Input coefficients are exact intervals [lo,hi] enclosing chosen rational
 * coefficients in order (h²,hτ,τ²,h³,h²τ,hτ²,τ³,h⁴,h³τ,h²τ²,hτ³,τ⁴).
 * To use rational coefficient n/den, call R(n,den) with safe integers.
 * h,t represent centered coordinate boxes. Fixed anchor h0,as,ar computed above.
 */
const exps=[[2,0],[1,1],[0,2],[3,0],[2,1],[1,2],[0,3],[4,0],[3,1],[2,2],[1,3],[0,4]];
function powI(x,n){if(n===0)return one;if(n===1)return x;if(n===2)return sq(x);if(n===3)return mul(x,sq(x));if(n===4)return sq(sq(x));throw Error("degree")}
function polyHess(X,Y,C){if(C.length!==exps.length)throw Error("coefficient length");let hh=I(0),ht=I(0),tt=I(0);for(let k=0;k<C.length;k++){let [i,j]=exps[k],a=C[k];if(i>=2)hh=add(hh,mul(mul(a,I(i*(i-1))),mul(powI(X,i-2),powI(Y,j))));if(i>=1&&j>=1)ht=add(ht,mul(mul(a,I(i*j)),mul(powI(X,i-1),powI(Y,j-1))));if(j>=2)tt=add(tt,mul(mul(a,I(j*(j-1))),mul(powI(X,i),powI(Y,j-2))))}return{hh,ht,tt}}
function edgeResidualHess(X,Y,C,ring){let p=polyHess(X,Y,C),e=endpoint(add(h,X),add(ring?ar:as,Y),ring?wR:wSp);return{hh:sub(p.hh,e.hh),ht:sub(p.ht,e.ht),tt:sub(p.tt,e.tt)}}
function edgeMinors(X,Y,C,ring){let H=edgeResidualHess(X,Y,C,ring);return[H.hh[0],sub(mul(H.hh,H.tt),sq(H.ht))[0]]}
function faceHess(X,U,V,Cs,Cr){
 // Centered ring deviation is exactly -U-V, by 2as+ar=π/2.
 let A=polyHess(X,U,Cs),B=polyHess(X,V,Cs),C=polyHess(X,neg(add(U,V)),Cr);
 let hh=add(add(A.hh,B.hh),C.hh),hs=div(sub(add(A.ht,B.ht),mul(two,C.ht)),rt),ha=div(sub(A.ht,B.ht),rt),ss=add(div(add(A.tt,B.tt),two),mul(two,C.tt)),aa=div(add(A.tt,B.tt),two),sa=div(sub(A.tt,B.tt),two);
 return{hh,hs,ha,ss,sa,aa}
}
function faceMinors(X,U,V,Cs,Cr){let H=faceHess(X,U,V,Cs,Cr),p=neg(H.hh),q=neg(H.ss),r=neg(H.aa),u=neg(H.hs),v=neg(H.ha),w=neg(H.sa);let minor=sub(mul(p,q),sq(u));let det=add(sub(mul(p,sub(mul(q,r),sq(w))),mul(q,sq(v))),sub(mul(two,mul(u,mul(v,w))),mul(r,sq(u))));return[p[0],minor[0],det[0]]}
function genericCertify(X,mins,cap=2000000){let stack=[X],nodes=0,accept=0,lowest=Infinity;while(stack.length){let Y=stack.pop();if(++nodes>cap)return{fail:"budget",nodes,accept,lowest};let r=mins(...Y);if(r.every(v=>v>0)){accept++;lowest=Math.min(lowest,...r);continue}let j=0;for(let k=1;k<Y.length;k++)if(Y[k][1]-Y[k][0]>Y[j][1]-Y[j][0])j=k;let d=Y[j][1]-Y[j][0];if(d<1e-8)return{fail:"unresolved",nodes,accept,lowest,Y,r};let mid=(Y[j][0]+Y[j][1])/2,a=Y.map(v=>v.slice()),b=Y.map(v=>v.slice());a[j][1]=mid;b[j][0]=mid;stack.push(a,b)}return{nodes,accept,lowest}}
function genericRadius(num,den,Cs,Cr,cap=2000000){
 let r=R(num,den),D=[-r[1],r[1]],edgeS=genericCertify([D,D],(X,Y)=>edgeMinors(X,Y,Cs,false),cap),edgeR=genericCertify([D,D],(X,Y)=>edgeMinors(X,Y,Cr,true),cap),face=genericCertify([D,D,D],(X,U,V)=>faceMinors(X,U,V,Cs,Cr),cap);
 return{num,den,edgeS,edgeR,face}
}

function qform2(H,a,b){return add(add(mul(H.hh,sq(a)),mul(two,mul(H.ht,mul(a,b)))),mul(H.tt,sq(b)))}
function qform3(H,a,b,c){return add(add(add(mul(H.hh,sq(a)),mul(H.ss,sq(b))),mul(H.aa,sq(c))),mul(two,add(add(mul(H.hs,mul(a,b)),mul(H.ha,mul(a,c))),mul(H.sa,mul(b,c)))))}
function dirCertify(num,den,Cs,Cr,cap=2000000){let Rr=R(num,den),rr=[0,Rr[1]],Z=[-1,1],ES=[],ER=[],FS=[];
 for(let i=0;i<2;i++)for(let sg of [-1,1])for(let ring of [false,true]){let out=genericCertify([rr,Z],(r,z)=>{let d=i===0?[I(sg),z]:[z,I(sg)],H=edgeResidualHess(mul(r,d[0]),mul(r,d[1]),ring?Cr:Cs,ring);return[qform2(H,d[0],d[1])[0]]},cap);(ring?ER:ES).push({i,sg,...out})}
 for(let i=0;i<3;i++)for(let sg of [-1,1]){let out=genericCertify([rr,Z,Z],(r,z1,z2)=>{let d=[z1,z2];d.splice(i,0,I(sg));let H=faceHess(mul(r,d[0]),mul(r,d[1]),mul(r,d[2]),Cs,Cr),ds=div(add(d[1],d[2]),rt),da=div(sub(d[1],d[2]),rt);return[-qform3(H,d[0],ds,da)[1]]},cap);FS.push({i,sg,...out})}
 return{num,den,ES,ER,FS}
}

const Cs=[6322415,-7569920,-748233,-11734426,-60000000,-12912986,-11857736,-60000000,-60000000,-60000000,-46200887,-7219227].map(n=>R(n,1e8)),Cr=[-23472826,-9569563,-12071111,-60000000,-40735473,10078260,-8713803,-60000000,60000000,44226183,-22950260,1326830].map(n=>R(n,1e8));
console.log(JSON.stringify(dirCertify(1,30,Cs,Cr)))
