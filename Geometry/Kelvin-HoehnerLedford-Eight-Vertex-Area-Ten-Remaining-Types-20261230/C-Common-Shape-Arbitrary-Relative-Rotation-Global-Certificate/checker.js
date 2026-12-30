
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
function sqrtI(a){let l=Math.max(0,a[0]),h=Math.max(0,a[1]);let lo=Math.sqrt(l),hi=Math.sqrt(h);while(sq(I(lo))[1]>l&&lo>0)lo=dn(lo);while(sq(I(hi))[0]<h)hi=up(hi);return[Math.max(0,lo),hi]}

let GRAD=false,DIM=5;
const zgrad=()=>Array.from({length:DIM},()=>I(0));
function C(a){return{v:a,d:GRAD?zgrad():null}}
function V(a,j){let d=GRAD?zgrad():null;if(d)d[j]=one;return{v:a,d}}
function A(a,b){return{v:add(a.v,b.v),d:a.d&&b.d?a.d.map((x,j)=>add(x,b.d[j])):null}}
function N(a){return{v:neg(a.v),d:a.d?a.d.map(neg):null}}
function B(a,b){return A(a,N(b))}
function M(a,b){return{v:mul(a.v,b.v),d:a.d&&b.d?a.d.map((x,j)=>add(mul(x,b.v),mul(a.v,b.d[j]))):null}}
function D(a,b){return{v:div(a.v,b.v),d:a.d&&b.d&&sq(b.v)[0]>0?a.d.map((x,j)=>div(sub(mul(x,b.v),mul(a.v,b.d[j])),sq(b.v))):null}}
function Q(a){return{v:sq(a.v),d:a.d?a.d.map(x=>mul(mul(two,a.v),x)):null}}
function AT(a){return{v:atanSigned(a.v),d:a.d?a.d.map(x=>div(x,add(one,sq(a.v)))):null}}
function SQ(a){let v=sqrtI(a.v);return{v,d:a.d&&v[0]>0?a.d.map(x=>div(x,mul(two,v))):null}}
const cc=x=>C(I(x)),cr=(n,d)=>C(R(n,d)),c1=()=>C(one),cpi=()=>C(PI),cpi2=()=>C(PI2),sum=a=>a.reduce(A,cc(0));
function sinCosPoint(x,cos){let xx=sq(I(x)),p=cos?one:I(x),s=p;for(let j=1;j<=14;j++){let k=cos?2*j:2*j+1;p=div(mul(p,xx),I(k*(k-1)));s=add(s,j%2?neg(p):p)}let k=cos?30:31;let rem=neg(div(mul(p,xx),I(k*(k-1))));let b=add(s,rem);return[Math.min(s[0],b[0]),Math.max(s[1],b[1])]}
function sinI(a){if(a[0]<-PI2[1]||a[1]>PI2[1])return[-1,1];return[a[0]<=-PI2[0]?-1:sinCosPoint(a[0],false)[0],a[1]>=PI2[0]?1:sinCosPoint(a[1],false)[1]]}
function cosI(a){if(a[0]<-PI2[1]||a[1]>PI2[1])return[-1,1];let lo=Math.max(0,cosSinLower(Math.max(Math.abs(a[0]),Math.abs(a[1]))));let hi=a[0]<=0&&a[1]>=0?1:Math.min(1,sinCosPoint(Math.min(Math.abs(a[0]),Math.abs(a[1])),true)[1]);return[lo,hi]}
function cosSinLower(x){return x>PI2[0]?0:sinCosPoint(x,true)[0]}
function SIN(a){return {v:sinI(a.v),d:a.d?a.d.map(x=>mul(cosI(a.v),x)):null}}
function COS(a){return {v:cosI(a.v),d:a.d?a.d.map(x=>neg(mul(sinI(a.v),x))):null}}
function clip(a,lo,hi){if(a.v[1]<lo||a.v[0]>hi)throw 'cut';return{v:[Math.max(a.v[0],lo),Math.min(a.v[1],hi)],d:a.d}}

const si=R(81707298,1e8),sc=R(82784992,1e8),L=R(68207023,1e8),UI=R(1613160,1e8),UC=R(731264,1e8),DEF=R(35095770984,1e12);
const roots=[[32721074,32721077],[54437760,54437763]];
function crit(w){return sub(add(w,L),div(sc,sqrtI(sub(one,w))))}
if(crit(R(32721074,1e8))[1]>=0||crit(R(32721077,1e8))[0]<=0||crit(R(54437760,1e8))[0]<=0||crit(R(54437763,1e8))[1]>=0)throw Error('roots')
const dm=R(79,10000)[0],amin=mul(two,mul(I(dm),sqrtI(I(dm))))[0];
function clipI(a,lo,hi){let l=Math.max(a[0],lo),u=Math.min(a[1],hi);return l<=u?[l,u]:null}
function phi(d,t,h,ss){return div(add(sub(mul(d,t),mul(ss,atan2I(t,h))),mul(L,atanSigned(t))),two)}
function shapeDefRaw(X){
 let x=X[0],y=X[1],xx=sq(x),yy=sq(y),v=div(sub(one,xx),add(one,xx)),s=div(mul(two,x),add(one,xx)),u=div(sub(one,yy),add(one,yy)),r=div(mul(two,y),add(one,yy));
 if(sub(x,y)[0]>0||sq(r)[1]<dm)return{cut:true};
 let dI=clipI(sq(s),dm,1),dC=clipI(div(sub(one,mul(u,v)),two),dm,1);if(!dI||!dC)return{cut:true};
 let alt=sqrtI(add(sq(r),sq(sub(v,u)))),A=clipI(mul(s,alt),amin,2);if(!A)return{cut:true};
 let h=clipI(div(mul(mul(v,r),s),A),0,1);if(!h)return{cut:true};
 let tI=clipI(div(sub(mul(two,dC),dI),A),0,20),tC=clipI(div(dI,A),0,20);if(!tI||!tC)return{cut:true};
 let qi=mul(two,phi(dI,tI,h,si)),own=phi(dC,tC,h,sc);
 let T=sqrtI(sub(div(one,dC),one)),m=Math.max(0,add(own,div(add(sub(mul(dC,T),mul(sc,PI2)),mul(L,atanSigned(T))),two))[1]);
 for(let [a,b] of roots){let w=[R(a,1e8)[0],R(b,1e8)[1]];if(dC[0]>w[1])continue;let tt=sqrtI(sub(div(w,dC),one)),hh=sqrtI(sub(one,w));for(let z of [tt,neg(tt)])if(z[1]>=-tC[1])m=Math.max(m,add(own,phi(dC,z,hh,sc))[1])}
 let def=add(mul(two,I(Math.max(0,sub(UI,qi)[0]))),mul(I(8),I(Math.max(0,sub(UC,I(m))[0]))));
 return{cut:def[0]>DEF[1],lower:def[0]};
}


const shapeCache=new Map();
function shapeDef(X){let key=X.flat().join(',');if(shapeCache.has(key))return shapeCache.get(key);let z=shapeDefRaw(X);if(shapeCache.size<1000000)shapeCache.set(key,z);return z}
function absLower(a){return a[0]>0?a[0]:a[1]<0?-a[1]:0}
function fastSupport(k,X){
 GRAD=false;let R=rotation(k,X).map(a=>a.map(v=>v.v)),x=X[3],y=X[4],xx=sq(x),yy=sq(y),v=div(sub(one,xx),add(one,xx)),s=div(mul(two,x),add(one,xx)),u=div(sub(one,yy),add(one,yy)),r=div(mul(two,y),add(one,yy)),H=sub(v,u),rhs=mul(r,v);
 let dot=(a,b)=>a.map((x,i)=>mul(x,b[i])).reduce(add,I(0)),col=i=>R.map(a=>a[i]);
 let vr=mul(v,r),su=mul(s,u),u2sOverR=div(mul(s,sq(u)),r);
 let lhsx=add(mul(vr,R[0][0]),mul(su,R[2][2])),lhsy=add(mul(vr,R[1][1]),mul(su,R[2][2]));
 if(lhsx[1]<=0||lhsy[1]<=0)return true;
 if(lhsx[1]<=mul(su,I(absLower(R[1][0])))[0]||lhsx[1]<=mul(u2sOverR,I(absLower(R[1][2])))[0])return true;
 // swapped modules R'=T R^{-1} T gives R'_yx=R_yx and R'_yz=−R_zx.
 if(lhsy[1]<=mul(su,I(absLower(R[1][0])))[0]||lhsy[1]<=mul(u2sOverR,I(absLower(R[2][0])))[0])return true;
 for(let sg of [-1,1]){
  let n=[I(0),mul(I(sg),H),r],i0=dot(n,col(0)),i1=dot(n,col(1)),ic=dot(n,col(2));
  // R B inner points −vRz ±sRy, outer −uRz ±rRx
  if(add(neg(mul(v,ic)),mul(s,I(absLower(i1))))[0]>rhs[1])return true;
  if(add(neg(mul(u,ic)),mul(r,I(absLower(i0))))[0]>rhs[1])return true;
  let nb=[mul(I(sg),H),I(0),neg(r)],m=R.map(a=>dot(a,nb));
  // A inner ±s x+v z, outer ±r y+u z
  if(add(mul(v,m[2]),mul(s,I(absLower(m[0]))))[0]>rhs[1])return true;
  if(add(mul(u,m[2]),mul(r,I(absLower(m[1]))))[0]>rhs[1])return true;
 }
 return false;
}

const XX=[R(333008573856,1e12)[0],R(333008573864,1e12)[1]],YY=[R(748665692316,1e12)[0],R(748665692324,1e12)[1]];
const F=[[0,1,4],[0,1,7],[0,4,5],[0,5,6],[0,6,7],[1,2,4],[1,2,7],[2,3,4],[2,3,7],[3,4,5],[3,5,6],[3,6,7]];
const E=[...new Set(F.flatMap(f=>[[f[0],f[1]],[f[0],f[2]],[f[1],f[2]]].map(e=>e.join(','))))].map(x=>x.split(',').map(Number)).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
const FI=F.map(f=>f.map((_,i)=>E.findIndex(e=>e.join(',')===f.filter((_,j)=>j!==i).join(','))));
const rotate=new Set([0,3,5,6]);
const dotD=(a,b)=>sum(a.map((v,i)=>M(v,b[i])));
const crossD=(a,b)=>[B(M(a[1],b[2]),M(a[2],b[1])),B(M(a[2],b[0]),M(a[0],b[2])),B(M(a[0],b[1]),M(a[1],b[0]))];
const subD=(a,b)=>a.map((x,i)=>B(x,b[i]));
function shape(x,y){let xx=Q(x),yy=Q(y),v=D(B(c1(),xx),A(c1(),xx)),s=D(M(cc(2),x),A(c1(),xx)),u=D(B(c1(),yy),A(c1(),yy)),r=D(M(cc(2),y),A(c1(),yy)),z=cc(0);
 return [[r,z,N(u)],[s,z,v],[N(s),z,v],[N(r),z,N(u)],[z,N(r),u],[z,N(s),N(v)],[z,s,N(v)],[z,r,u]];}
GRAD=false;
const P0=shape(C(XX),C(YY));
const d0=E.map(([i,j])=>D(B(c1(),dotD(P0[i],P0[j])),cc(2)).v);
const sg=F.map(f=>{let h=dotD(crossD(subD(P0[f[1]],P0[f[0]]),subD(P0[f[2]],P0[f[0]])),P0[f[0]]).v;if(h[0]>0)return 1;if(h[1]<0)return -1;throw Error('anchor sign')});
function rotation(k,X){let q=[],j=0;for(let i=0;i<4;i++)q.push(i===k?cc(1):V(X[j],j++));let [w,x,y,z]=q,T=sum(q.map(Q)),T2=D(cc(2),T);
 return [[B(c1(),M(T2,A(Q(y),Q(z)))),M(T2,B(M(x,y),M(w,z))),M(T2,A(M(x,z),M(w,y)))],[M(T2,A(M(x,y),M(w,z))),B(c1(),M(T2,A(Q(x),Q(z)))),M(T2,B(M(y,z),M(w,x)))],[M(T2,B(M(x,z),M(w,y))),M(T2,A(M(y,z),M(w,x))),B(c1(),M(T2,A(Q(x),Q(y))))]];}
function area(ds){let Ts=[];for(let i=0;i<3;i++){let j=(i+1)%3,k=(i+2)%3;Ts.push(B(M(cc(4),M(ds[i],ds[j])),Q(B(B(ds[k],ds[i]),ds[j]))))}
 let lo=Math.max(...Ts.map(t=>t.v[0])),hi=Math.min(...Ts.map(t=>t.v[1]));if(hi<0)return null;
 let T=Ts.sort((a,b)=>(a.v[1]-a.v[0])-(b.v[1]-b.v[0]))[0];T={v:[Math.max(0,lo),Math.max(0,hi)],d:T.d};return SQ(T)}
const outer=new Set([0,3,4,7]),localrad=E.map(e=>R(e.every(v=>outer.has(v))?16:10,1000)[0]),target=R(8122235502137,1e12)[0];
function evalBox(k,X,grad=false,feas=true){
 GRAD=grad;let mat=rotation(k,X),Q0=shape(V(X[3],3),V(X[4],4)),P=Q0.map((p,i)=>rotate.has(i)?mat.map(row=>dotD(row,p)):p);
 let ds=E.map(([i,j],t)=>D(B(c1(),dotD(rotate.has(i)===rotate.has(j)?Q0[i]:P[i],rotate.has(i)===rotate.has(j)?Q0[j]:P[j])),cc(2)));
 if(feas){
  if(shapeDef(X.slice(3,5)).cut)return{cut:true};
  if(ds.some(d=>d.v[1]<R(79,10000)[0]))return{cut:true};
  if(ds.every((d,i)=>{let e=sub(d.v,d0[i]);return e[0]>=-localrad[i]&&e[1]<=localrad[i]}))return{local:true}
  // Every supporting triangle uses the anchor orientation; all nonincident vertices lie on its inward side.
  for(let i=0;i<F.length;i++){let f=F[i],p=P[f[0]],n=crossD(subD(P[f[1]],p),subD(P[f[2]],p)).map(v=>M(cc(sg[i]),v));
   let h=dotD(n,p).v;if(h[1]<=0)return{cut:true};
   for(let j=0;j<8;j++)if(!f.includes(j)){let val=dotD(n,subD(P[j],p)).v;if(val[0]>0)return{cut:true}}
  }
 }
 let a=[];for(let f of FI){let z=area(f.map(e=>ds[e]));if(!z)return feas?{cut:true}:null;a.push(z)}
 return {score:sum(a)};
}

function jensenQ(k,X,grad=false){
 GRAD=grad;let mat=rotation(k,X),x=V(X[3],3),y=V(X[4],4),xx=Q(x),yy=Q(y),v=D(B(c1(),xx),A(c1(),xx)),s=D(M(cc(2),x),A(c1(),xx)),u=D(B(c1(),yy),A(c1(),yy)),r=D(M(cc(2),y),A(c1(),yy)),sr=M(s,r),uv=M(u,v),r2=Q(r),u2=Q(u);
 let mx=D(A(B(c1(),M(sr,mat[0][0])),M(uv,mat[2][2])),cc(2)),my=D(A(B(c1(),M(sr,mat[1][1])),M(uv,mat[2][2])),cc(2)),ms=D(A(mx,my),cc(2)),mo=D(A(c1(),M(u2,mat[2][2])),cc(2)),d=D(B(c1(),uv),cc(2));
 let ar=D(B(M(M(s,u),mat[0][2]),M(M(v,r),mat[2][0])),cc(2)),ac=D(B(M(M(r,v),mat[1][2]),M(M(u,s),mat[2][1])),cc(2)),or=N(D(M(M(r,u),mat[2][0]),cc(2))),oc=D(M(M(r,u),mat[1][2]),cc(2)),orc=N(D(M(r2,mat[1][0]),cc(2)));
 let variance=A(D(Q(B(mx,my)),cc(4)),D(sum([Q(B(ar,or)),Q(B(ac,oc)),Q(or),Q(oc),M(cc(2),Q(orc))]),cc(2)));
 let T=B(B(B(M(cc(2),M(d,A(ms,mo))),Q(B(ms,mo))),Q(d)),variance);
 if(T.v[1]<0)return null;let a=M(s,SQ(A(Q(r),Q(B(v,u)))));return {score:A(M(cc(4),a),M(cc(8),SQ(T)))};
}

function domIdentity(X){
 // A rigorous rotational Jensen domination at common shape; no assertion about identity if hull invalid.
 if(X.length!==5)return false;
 let x=X[3],y=X[4],xx=sq(x),yy=sq(y),v=div(sub(one,xx),add(one,xx)),s=div(mul(two,x),add(one,xx)),u=div(sub(one,yy),add(one,yy)),r=div(mul(two,y),add(one,yy)),b=mul(s,r),c=sq(u),a=div(sub(b,mul(two,mul(u,v))),two),p=add(mul(s,u),mul(r,sub(u,v))),q=sub(mul(s,u),mul(r,sub(u,v))),d=div(sub(one,mul(u,v)),two),S=div(add(sub(one,b),mul(u,v)),two),O=div(add(one,c),two),BS=add(d,sub(O,S)),BO=add(d,sub(S,O)),lU=mul(two,sub(mul(BS,a),mul(BO,c))),lZ=mul(two,mul(BS,b)),r4=sq(sq(r)),r2u2=mul(sq(r),c),apc=add(a,c);
 let U2=sub(sub(lU,sq(apc)),div(sq(b),I(4))),UZ=sub(sub(add(lU,lZ),mul(two,mul(apc,b))),div(add(sq(p),r2u2),two)),UW=sub(lU,div(add(sq(q),r2u2),two)),Z2=sub(lZ,sq(b)),ZW=sub(lZ,r4),XY=sub(sq(b),r4),WX=neg(mul(two,add(sub(mul(p,q),r2u2),r4)));
 let Um=add(sq(X[0]),sq(X[1]))[1],Zm=sq(X[2])[1],zabs=Math.max(Math.abs(X[2][0]),Math.abs(X[2][1])),wabs=Math.max(Math.abs(WX[0]),Math.abs(WX[1]));
 let cu=add(UW,I(0));for(let [coef,t] of [[U2,Um],[UZ,Zm],[XY,Um/4],[I(wabs),zabs/2]])if(coef[1]>0)cu=add(cu,mul(I(coef[1]),I(t)));
 let cz=add(ZW,mul(I(Math.max(0,Z2[1])),I(Zm)));
 if(cu[1]>=0||cz[1]>=0)return false;
 // Reference identity at same x,y must itself have the supporting triangulation.
 GRAD=false;let P=shape(C(X[3]),C(X[4]));
 for(let i=0;i<F.length;i++){let f=F[i],p=P[f[0]],n=crossD(subD(P[f[1]],p),subD(P[f[2]],p)).map(v=>M(cc(sg[i]),v));
  if(dotD(n,p).v[0]<=0)return false;
  for(let j=0;j<8;j++)if(!f.includes(j)&&dotD(n,subD(P[j],p)).v[1]>0)return false;
 }
 return true;
}

function jensen2Q(k,X,grad=false){
 GRAD=grad;let mat=rotation(k,X),x=V(X[3],3),y=V(X[4],4),xx=Q(x),yy=Q(y),v=D(B(c1(),xx),A(c1(),xx)),s=D(M(cc(2),x),A(c1(),xx)),u=D(B(c1(),yy),A(c1(),yy)),r=D(M(cc(2),y),A(c1(),yy)),sr=M(s,r),uv=M(u,v),r2=Q(r),u2=Q(u);
 let mx=D(A(B(c1(),M(sr,mat[0][0])),M(uv,mat[2][2])),cc(2)),my=D(A(B(c1(),M(sr,mat[1][1])),M(uv,mat[2][2])),cc(2)),mo=D(A(c1(),M(u2,mat[2][2])),cc(2)),d=D(B(c1(),uv),cc(2));
 let ar=D(B(M(M(s,u),mat[0][2]),M(M(v,r),mat[2][0])),cc(2)),ac=D(B(M(M(r,v),mat[1][2]),M(M(u,s),mat[2][1])),cc(2)),or=N(D(M(M(r,u),mat[2][0]),cc(2))),oc=D(M(M(r,u),mat[1][2]),cc(2)),orc=N(D(M(r2,mat[1][0]),cc(2)));
 function group(m,a,b){
  let D0=B(m,mo),Da=B(a,or),Db=B(b,oc),Dab=N(orc),T0=B(B(M(cc(2),M(d,A(m,mo))),Q(d)),sum([Q(D0),Q(Da),Q(Db),Q(Dab)]));
  let Ta=M(cc(2),B(M(d,A(a,or)),A(M(D0,Da),M(Db,Dab))));
  let Tb=M(cc(2),B(M(d,A(b,oc)),A(M(D0,Db),M(Da,Dab))));
  let Tab=M(cc(2),B(M(d,orc),A(M(D0,Dab),M(Da,Db))));
  return{T0,V:sum([Q(Ta),Q(Tb),Q(Tab)])}
 }
 let g1=group(mx,ar,cc(0)),g2=group(my,cc(0),ac),T=D(A(g1.T0,g2.T0),cc(2)),Vg=A(D(Q(B(g1.T0,g2.T0)),cc(4)),D(A(g1.V,g2.V),cc(2))),AI=M(s,SQ(A(Q(r),Q(B(v,u)))));
 if(T.v[1]<0)return null;
 function upper(t,varr,n){let m=SQ(t);if(m.v[0]<=0)return M(cc(n),m);return B(M(cc(n),m),D(M(cc(n/2),varr),M(m,Q(A(cr(13,10),m)))))}
 let z=A(M(cc(4),AI),upper(T,Vg,8));
 return{score:z}
}
function centered(d,p,X,mid){if(!d.d)return d.v[1];let u=p.v[1];for(let j=0;j<X.length;j++)u=up(u+mul(d.d[j],sub(X[j],I(mid[j])))[1]);return Math.min(u,d.v[1])}

const shapeBoundCache=new Map();
function polynomialShapeData(X){
 let key=X.slice(3,5).flat().join(',');if(shapeBoundCache.has(key))return shapeBoundCache.get(key);
 let x=X[3],y=X[4],xx=sq(x),yy=sq(y),v=div(sub(one,xx),add(one,xx)),s=div(mul(two,x),add(one,xx)),u=div(sub(one,yy),add(one,yy)),r=div(mul(two,y),add(one,yy)),b=mul(s,r),c=sq(u),a=div(sub(b,mul(two,mul(u,v))),two),p=add(mul(s,u),mul(r,sub(u,v))),q=sub(mul(s,u),mul(r,sub(u,v))),d=div(sub(one,mul(u,v)),two),S=div(add(sub(one,b),mul(u,v)),two),O=div(add(one,c),two),BS=add(d,sub(O,S)),BO=add(d,sub(S,O)),lU=mul(two,sub(mul(BS,a),mul(BO,c))),lZ=mul(two,mul(BS,b)),r4=sq(sq(r)),r2u2=mul(sq(r),c),apc=add(a,c);
 let U2=sub(sub(lU,sq(apc)),div(sq(b),I(4))),UZ=sub(sub(add(lU,lZ),mul(two,mul(apc,b))),div(add(sq(p),r2u2),two)),UW=sub(lU,div(add(sq(q),r2u2),two)),Z2=sub(lZ,sq(b)),ZW=sub(lZ,r4),XY=sub(sq(b),r4),WX=neg(mul(two,add(sub(mul(p,q),r2u2),r4)));
 let T0=sub(sub(mul(two,mul(d,add(S,O))),sq(d)),sq(sub(S,O))),AI=mul(s,sqrtI(add(sq(r),sq(sub(v,u))))),id=add(mul(I(4),AI),mul(I(8),sqrtI(T0)))[1];
 // Refined two-coordinate centered symmetric identity area bound
 function symEval(X,grad){GRAD=grad;DIM=5;let x=V(X[0],3),y=V(X[1],4),xx=Q(x),yy=Q(y),v=D(B(c1(),xx),A(c1(),xx)),s=D(M(cc(2),x),A(c1(),xx)),u=D(B(c1(),yy),A(c1(),yy)),r=D(M(cc(2),y),A(c1(),yy)),b=M(s,r),c=Q(u),d=D(B(c1(),M(u,v)),cc(2)),S=D(A(B(c1(),b),M(u,v)),cc(2)),O=D(A(c1(),c),cc(2)),T=B(B(M(cc(2),M(d,A(S,O))),Q(d)),Q(B(S,O))),AI=M(s,SQ(A(Q(r),Q(B(v,u)))));if(T.v[1]<0)return null;return A(M(cc(4),AI),M(cc(8),SQ(T)))}
 let mid=[(x[0]+x[1])/2,(y[0]+y[1])/2],g=symEval([x,y],true),m=symEval(mid.map(I),false);if(g?.d&&m){let u=m.v[1];for(let j=0;j<2;j++)u=up(u+mul(g.d[j+3],sub([x,y][j],I(mid[j])))[1]);id=Math.min(id,u)}
 let out={U2,UZ,UW,Z2,ZW,XY,WX,T0,AI,id};shapeBoundCache.set(key,out);return out
}
function polynomialJensen(k,X){
 let v=polynomialShapeData(X),q=[],j=0;for(let i=0;i<4;i++)q.push(i===k?one:X[j++]);let [w,x,y,z]=q,U=add(sq(x),sq(y)),Z=sq(z),W=sq(w),T=add(add(U,Z),W),xy=sq(mul(x,y)),wx=mul(mul(w,z),mul(x,y));
 let P=[mul(v.U2,sq(U)),mul(v.UZ,mul(U,Z)),mul(v.UW,mul(U,W)),mul(v.Z2,sq(Z)),mul(v.ZW,mul(Z,W)),mul(v.XY,xy),mul(v.WX,wx)].reduce(add,I(0));
 let dt=div(P,sq(T)),M=add(v.T0,dt);if(M[1]<0)return{cut:true};
 let upA=add(mul(I(4),v.AI),mul(I(8),sqrtI(M)))[1];
 if(v.T0[0]>0){let corr=div(mul(I(4),dt),sqrtI(v.T0));upA=Math.min(upA,up(v.id+corr[1]));}
 return{upper:upA,deltaUpper:dt[1]}
}
function check(chart,limit=5000000){
 let k=[0,1,3,3][chart],Qinit=[[[0,1],[0,1],[-1,1]],[[0,1],[0,1],[-1,1]],[[0,1],[0,1],[0,1]],[[-1,0],[-1,0],[-1,0]]][chart],stack=[[...Qinit,[R(24,100)[0],R(47,100)[1]],[R(57,100)[0],R(98,100)[1]]]],nodes=0,cut=0,local=0,dom=0,accept=0,highest=-Infinity,depth=0;
 while(stack.length){let X=stack.pop();if(++nodes>limit)return{fail:'budget',k,X,nodes,cut,local,accept};if(nodes%100000===0)console.error(JSON.stringify({k,nodes,cut,local,dom,accept,X}));
 if(chart===1&&add(sq(X[0]),sq(X[1]))[1]<=add(one,sq(X[2]))[0]){cut++;continue}
 if((chart===0&&X[0][1]<X[1][0])||(chart===2&&X[1][1]<X[2][0])||(chart===3&&X[1][0]>X[2][1])){cut++;continue}
 if(shapeDef(X.slice(3,5)).cut||fastSupport(k,X)){cut++;continue}
 if(k===0&&domIdentity(X)){dom++;continue}
 let pol=polynomialJensen(k,X);if(pol.cut){cut++;continue}if(pol.upper<target){accept++;highest=Math.max(highest,pol.upper);continue}
 let J2=jensen2Q(k,X,false);if(!J2){cut++;continue}if(J2.score.v[1]<target){accept++;highest=Math.max(highest,J2.score.v[1]);continue}
 let r=evalBox(k,X,false,true);if(r.cut){cut++;continue}if(r.local){local++;continue}
 if(r.score.v[1]<target){accept++;highest=Math.max(highest,r.score.v[1]);continue}
 let J=jensenQ(k,X,false);if(!J){cut++;continue}if(J.score.v[1]<target){accept++;highest=Math.max(highest,J.score.v[1]);continue}
 let mid=X.map(v=>(v[0]+v[1])/2),p=evalBox(k,mid.map(I),false,false),d=evalBox(k,X,true,false),u=Infinity;
 if(p&&d){u=centered(d.score,p.score,X,mid);if(u<target){accept++;highest=Math.max(highest,u);continue}}
 let j2p=jensen2Q(k,mid.map(I),false),j2g=jensen2Q(k,X,true);if(j2p&&j2g){u=Math.min(u,centered(j2g.score,j2p.score,X,mid));if(u<target){accept++;highest=Math.max(highest,u);continue}}
 let jp=jensenQ(k,mid.map(I),false),jg=jensenQ(k,X,true);if(jp&&jg){u=Math.min(u,centered(jg.score,jp.score,X,mid));if(u<target){accept++;highest=Math.max(highest,u);continue}}
 if(X.every(a=>a[1]-a[0]<1e-11))return{fail:'tiny',k,X,nodes,cut,local,accept,u,p:p?.score.v,target};
 let w=X.map((a,j)=>(a[1]-a[0])*(d?.score.d?Math.max(.05,Math.abs(d.score.d[j][0]),Math.abs(d.score.d[j][1])):1)),j=w.indexOf(Math.max(...w)),m=mid[j],a=X.map(v=>v.slice()),b=X.map(v=>v.slice());a[j][1]=m;b[j][0]=m;stack.push(a,b);
 }return{chart,k,nodes,cut,local,dom,accept,highest,target};
}
if(process.argv.length>2)console.log(JSON.stringify(check(+process.argv[2])));
