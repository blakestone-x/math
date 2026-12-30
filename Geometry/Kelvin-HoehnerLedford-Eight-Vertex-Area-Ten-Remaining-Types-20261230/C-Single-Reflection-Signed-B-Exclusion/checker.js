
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

let GRAD=false,DIM=7;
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
const si=R(81707298,1e8),sc=R(82784992,1e8),L=R(68207023,1e8),UI=R(1613160,1e8),UC=R(731264,1e8),DEF=R(35095770984,1e12);
const roots=[[32721074,32721077],[54437760,54437763]];
function crit(w){return sub(add(w,L),div(sc,sqrtI(sub(one,w))))}
if(crit(R(32721074,1e8))[1]>=0||crit(R(32721077,1e8))[0]<=0||crit(R(54437760,1e8))[0]<=0||crit(R(54437763,1e8))[1]>=0)throw Error('roots')
const dm=R(79,10000)[0],amin=mul(two,mul(I(dm),sqrtI(I(dm))))[0];
function clipI(a,lo,hi){let l=Math.max(a[0],lo),u=Math.min(a[1],hi);return l<=u?[l,u]:null}
function phi(d,t,h,ss){return div(add(sub(mul(d,t),mul(ss,atan2I(t,h))),mul(L,atanSigned(t))),two)}

const HI=R(2,100)[0],DM=R(79,10000)[0],DMAX=sub(one,sq(I(HI)))[1],AMIN=mul(two,mul(I(DM),sqrtI(I(DM))))[0],TARG=R(8122235502137,1e12)[0];
function tight(a,r){return{v:[Math.max(a.v[0],r[0]),Math.min(a.v[1],r[1])],d:a.d}}
function sineT(x){let q=Q(x),d=A(c1(),q),a=D(M(cc(2),x),d),f=x=>div(mul(two,I(x)),add(one,sq(I(x))));return tight(a,[f(x.v[0])[0],f(x.v[1])[1]])}
function cosT(x){let q=Q(x),d=A(c1(),q),a=D(B(c1(),q),d),f=x=>div(sub(one,sq(I(x))),add(one,sq(I(x)))),lo=Math.max(Math.abs(x.v[0]),Math.abs(x.v[1])),hi=x.v[0]<=0&&x.v[1]>=0?0:Math.min(Math.abs(x.v[0]),Math.abs(x.v[1]));return tight(a,[f(lo)[0],f(hi)[1]])}
function lor(a){let z=[];for(let i=0;i<3;i++){let j=(i+1)%3,k=(i+2)%3;z.push(B(M(cc(4),M(a[i],a[j])),Q(B(B(a[k],a[i]),a[j]))))}
 let l=Math.max(...z.map(x=>x.v[0])),h=Math.min(...z.map(x=>x.v[1]));let r=z.sort((a,b)=>(a.v[1]-a.v[0])-(b.v[1]-b.v[0]))[0];return{v:[l,h],d:r.d}}

const rootsII=[[28260872,28260873],[58255853,58255854]],rootsOO=[[40655909,40655910],[47143502,47143503]];
function checkCrit(s,rs){const f=w=>sub(add(w,L),div(s,sqrtI(sub(one,w))));if(f(R(rs[0][0],1e8))[1]>=0||f(R(rs[0][1],1e8))[0]<=0||f(R(rs[1][0],1e8))[0]<=0||f(R(rs[1][1],1e8))[1]>=0)throw Error('crit roots')}
checkCrit(si,rootsII);checkCrit(R(83862686,1e8),rootsOO);
function fixedCap(d,s,rs){
 const w1=[R(rs[0][0],1e8)[0],R(rs[0][1],1e8)[1]],w2=[R(rs[1][0],1e8)[0],R(rs[1][1],1e8)[1]];
 if(d[0]>w2[1])return 0;
 let d2=[d[0],Math.min(d[1],w2[1])],F=(w,d)=>mul(two,phi(d,sqrtI(sub(div(w,d),one)),sqrtI(sub(one,w)),s)),v2=F(w2,d2),u=Math.max(0,v2[1]);
 if(d[0]<=w1[1]){let d1=[d[0],Math.min(d[1],w1[1])],v1=F(w1,d1);u=Math.max(u,div(sub(F(w2,d1),v1),two)[1])}
 return u;
}
const dotD=(a,b)=>sum(a.map((v,i)=>M(v,b[i]))),crossD=(a,b)=>[B(M(a[1],b[2]),M(a[2],b[1])),B(M(a[2],b[0]),M(a[0],b[2])),B(M(a[0],b[1]),M(a[1],b[0]))],subD=(a,b)=>a.map((x,i)=>B(x,b[i]));

const so=R(83862686,1e8),UO=R(36954,1e8),T=R(20470490984,1e12)[1];
function clip(a,l,u){return clipI(a,l,u)}
function sn(x){return sineT(C(x)).v}function cs(x){return cosT(C(x)).v}
const addv=(a,b)=>a.map((x,i)=>add(x,b[i])),subv=(a,b)=>a.map((x,i)=>sub(x,b[i])),dot=(a,b)=>a.map((x,i)=>mul(x,b[i])).reduce(add,I(0)),cross=(a,b)=>[sub(mul(a[1],b[2]),mul(a[2],b[1])),sub(mul(a[2],b[0]),mul(a[0],b[2])),sub(mul(a[0],b[1]),mul(a[1],b[0]))],scale=(a,b)=>a.map(x=>mul(x,b));

const SS=[si,sc,so],RS=[rootsII,roots,rootsOO],UU=[UI,UC,UO],PEAK=RS.map(rs=>{let w1=[R(rs[0][0],1e8)[0],R(rs[0][1],1e8)[1]],w2=[R(rs[1][0],1e8)[0],R(rs[1][1],1e8)[1]], A=sub(one,div(add(w2,L),two)),B=sub(one,div(add(w1,L),two)),p0=sub(mul(sq(A),w2),mul(sq(B),w1)),p1=add(sub(sq(B),sq(A)),mul(two,sub(mul(B,w1),mul(A,w2))));if(!(A[0]>w1[1]&&B[0]>w1[1]&&add(p0,mul(I(Math.min(0,p1[0])),I(w1[1])))[0]>0))throw Error('peak');return A;});
function capFast(d,k){let a=PEAK[k];if(d[1]<a[0])return Math.min(UU[k][1],fixedCap(I(d[1]),SS[k],RS[k]));if(d[0]>a[1])return Math.min(UU[k][1],fixedCap(I(d[0]),SS[k],RS[k]));return UU[k][1];}
function params(X){
let [x,y,z,a,d]=X,g0=R(269,1000),gm=div(sub(one,x),add(one,x));let g=add(g0,mul(sub(gm,g0),z));g=[Math.max(g0[0],g[0]),Math.min(gm[1],g[1])];let yb=div(add(x,g),sub(one,mul(x,g)));yb=[Math.max(x[0],yb[0]),Math.min(1,yb[1])];
let dt=mul(div(sub(g,g0),add(one,mul(g,g0))),d);dt=[Math.max(-1,dt[0]),Math.min(1,dt[1])];
let s=sn(x),v=cs(x),r=sn(y),u=cs(y),rb=sn(yb),ub=neg(cs(yb)),alS=sn(a),alC=cs(a),deS=sn(dt),deC=cs(dt),zz=I(0);
return {g,dt,P:[[sub(mul(rb,deC),mul(ub,deS)),zz,neg(add(mul(rb,deS),mul(ub,deC)))],[s,zz,v],[neg(s),zz,v],[neg(add(mul(rb,deC),mul(ub,deS))),zz,sub(mul(rb,deS),mul(ub,deC))],[mul(u,alS),neg(r),mul(u,alC)],null,null,[mul(u,alS),r,mul(u,alC)]]};
}
const fs=[[0,1,4],[1,2,4],[2,3,4]];
function calc(X){
let {P,g,dt}=params(X),ds={};
for(let i of [0,1,2,3,4,7])for(let j of [0,1,2,3,4,7])if(i<j){let d=clip(div(sub(one,dot(P[i],P[j])),two),R(i===1||i===2||j===1||j===2?70:56,1000)[0],1);if(!d)return null;ds[i+','+j]=d;}
let areaSum=I(0);let bridge=(v)=>{let t=div(add(g,v),sub(one,mul(g,v)));return div(sq(t),add(one,sq(t)));};for(let [key,val] of [['0,1',bridge(dt)],['2,3',bridge(neg(dt))],['1,2',sq(sn(X[0]))]]){let old=ds[key];ds[key]=clip(old,val[0],val[1]);if(!ds[key])return null;}let prod0=mul(ds['0,1'],ds['1,2']),prod1=mul(ds['2,3'],ds['1,2']);if(prod0[1]<DM||prod1[1]<DM)return null;for(let key of ['0,1','2,3']){ds[key]=clip(ds[key],div(I(DM),ds['1,2'])[0],1);if(!ds[key])return null;}let D=(i,j)=>ds[[i,j].sort((a,b)=>a-b).join(',')],out={};
let pre=I(0);for(let [key,k,m] of [['1,2',0,1],['0,1',1,1],['2,3',1,1],['1,4',1,2],['2,4',1,2],['0,4',2,2],['3,4',2,2]])pre=add(pre,mul(I(m),I(Math.max(0,sub(UU[k],I(capFast(ds[key],k)))[0]))));if(pre[0]>T)return pre[0];

for(let [i,j,k] of fs){let p=P[i],n=cross(subv(P[j],p),subv(P[k],p)),H=dot(n,p); // actual oriented sign from determinant anchor
// first sorted014 negative? use anchor sign below
let sgn=1;
n=scale(n,I(sgn));H=mul(H,I(sgn));let dd0=D(i,j),H0=mul(two,mul(sqrtI(mul(dd0,sub(one,dd0))),sn(X[1])));H=clip(H,H0[0],H0[1]);if(!H)return null;
if(H[1]<=0)return null;
for(let l of [0,1,2,3,4,7])if(![i,j,k].includes(l)&&dot(n,subv(P[l],p))[0]>0)return null;
let area=clip(div(sqrtI(n.map(sq).reduce(add,I(0))),two),AMIN,2);if(!area)return null;
let dd=[D(j,k),D(i,k),D(i,j)],rr=lor(dd.map(C)).v;
area=clip(area,sqrtI(rr)[0],sqrtI(rr)[1]);if(!area)return null;
areaSum=add(areaSum,area);let pp=dd[2],n0=sub(add(dd[0],dd[1]),pp);if(pp[1]<1){let explicit=sqrtI(mul(pp,add(sq(sn(X[1])),div(sq(n0),sub(one,pp)))));area=clip(area,explicit[0],explicit[1]);if(!area)return null;}let h=clip(div(H,mul(two,area)),HI,1);if(!h)return null;
let edges=[[j,k],[i,k],[i,j]]; for(let l=0;l<3;l++){
let num=sub(add(dd[(l+1)%3],dd[(l+2)%3]),dd[l]),t=div(num,area),psi=atan2I(mul(two,num),[Math.max(H[0],mul(two,mul(area,I(HI)))[0]),H[1]]);
let typ=(edges[l][0]===1&&edges[l][1]===2)?0:(edges[l].every(v=>[0,3,4,7].includes(v))?2:1);
let key=edges[l].join(',');(out[key]??=[]).push({t,h,d:dd[l],typ,psi});
}}


let q7=add(sub(areaSum,mul(two,mul(PI,sc))),mul(sub(mul(two,sc),si),out['1,2'][0].psi));q7=add(q7,mul(L,div(mul(I(3),PI),two)));
for(let key of ['0,4','3,4']){let {d,t}=out[key][0];q7=sub(q7,add(mul(d,t),mul(L,atanSigned(t))))}
let low7=sub(add(UI,mul(I(6),UC)),q7)[0];if(low7>T)return low7;
let ssn=sn(X[0]),cv=cs(X[0]);
for(let [i,j,k,tan] of [[1,0,2,[cv,I(0),neg(ssn)]],[2,3,1,[neg(cv),I(0),neg(ssn)]]]){
let e0=out[[i,j].sort((a,b)=>a-b).join(',')][0].t,e1=out['1,2'][0].t,e2=out[[i,4].sort((a,b)=>a-b).join(',')].map(a=>a.t).reduce(add,I(0));
let sineGap=d=>mul(two,sqrtI(mul(d,sub(one,d)))),f=add(sub(mul(e0,sineGap(ds[[i,j].sort((a,b)=>a-b).join(',')])),mul(e1,sineGap(ds['1,2']))),mul(e2,dot(tan,P[4])));
if(f[0]>0||f[1]<0)return null;let wi=mul(two,add(add(mul(e0,ds[[i,j].sort((a,b)=>a-b).join(',')]),mul(e1,ds['1,2'])),mul(e2,ds[[i,4].sort((a,b)=>a-b).join(',')])));wi=[wi[0],Math.min(wi[1],mul(two,add(sqrtI(ds[[j,4].sort((a,b)=>a-b).join(',')]),sqrtI(ds[[k,4].sort((a,b)=>a-b).join(',')])))[1])];if(wi[1]<=0)return null;for(let a of [0,1,2,3,4,7])if(a!==i&&mul(two,mul(wi,ds[[i,a].sort((a,b)=>a-b).join(',')]))[1]<=R(561,1000)[0])return null;
}
let score=I(0),other=I(0);
for(let [key,arr] of Object.entries(out)){let {t,h,d,typ}=arr[0],s=[si,sc,so][typ],U=[UI,UC,UO][typ];
let val;
if(arr.length===2)val=add(phi(d,t,h,s),phi(d,arr[1].t,arr[1].h,s));
else if(key==='1,2'||key==='0,1'||key==='2,3')val=mul(two,phi(d,t,h,s));
else if(typ===2){let own=phi(d,t,h,s),T=sqrtI(sub(div(one,d),one)),m=Math.max(0,add(own,div(add(sub(mul(d,T),mul(s,PI2)),mul(L,atanSigned(T))),two))[1]);
for(let [a,b] of rootsOO){let w=[R(a,1e8)[0],R(b,1e8)[1]];if(d[0]>w[1])continue;let tt=sqrtI(sub(div(w,d),one)),hh=sqrtI(sub(one,w));for(let z of [tt,neg(tt)])if(z[1]>=-t[1])m=Math.max(m,add(own,phi(d,z,hh,s))[1]);}
val=I(Math.min(m,capFast(d,2)));
}else throw Error(key);
let cap=capFast(d,typ);
score=add(score,mul(I(key==='1,2'||key==='0,1'||key==='2,3'?1:2),I(Math.max(0,sub(U,I(Math.min(val[1],cap)))[0]))));
} 
let th=out['1,2'][0].psi;
let q=add(sub(areaSum,mul(two,mul(PI,sc))),mul(sub(mul(two,sc),si),th));
q=add(q,mul(L,div(mul(I(3),PI),two)));
for(let key of ['0,4','3,4']){
 let {d,t,h}=out[key][0]; q=sub(q,mul(so,out[key][0].psi));
 let own=phi(d,t,h,so),T=sqrtI(sub(div(one,d),one)),m=Math.max(neg(own)[1],div(add(sub(mul(d,T),mul(so,PI2)),mul(L,atanSigned(T))),two)[1]);
 for(let [a,b] of rootsOO){let w=[R(a,1e8)[0],R(b,1e8)[1]];if(d[0]>w[1])continue;let tt=sqrtI(sub(div(w,d),one)),hh=sqrtI(sub(one,w));for(let z of [tt,neg(tt)])if(z[1]>=-t[1])m=Math.max(m,phi(d,z,hh,so)[1]);}
 m=Math.min(m,sub(UO,own)[1]); q=add(q,mul(two,I(m)));
}
let total=add(UI,add(mul(I(6),UC),mul(I(4),UO)));
return Math.max(pre[0],low7,score[0],sub(total,q)[0]);
}

function grad7(X,grad){
 GRAD=grad;DIM=5;
 let [x,y,z,a,d]=X.map(V),g0=cr(269,1000),gm=D(B(c1(),x),A(c1(),x)),g=A(g0,M(B(gm,g0),z)),yb=D(A(x,g),B(c1(),M(x,g))),dt=M(D(B(g,g0),A(c1(),M(g,g0))),d);
 const snD=x=>D(M(cc(2),x),A(c1(),Q(x))),csD=x=>D(B(c1(),Q(x)),A(c1(),Q(x)));let s=snD(x),v=csD(x),r=snD(y),u=csD(y),rb=snD(yb),ub=N(csD(yb)),alS=snD(a),alC=csD(a),deS=snD(dt),deC=csD(dt),zz=cc(0);
 let P=[[B(M(rb,deC),M(ub,deS)),zz,N(A(M(rb,deS),M(ub,deC)))],[s,zz,v],[N(s),zz,v],[N(A(M(rb,deC),M(ub,deS))),zz,B(M(rb,deS),M(ub,deC))],[M(u,alS),N(r),M(u,alC)]];
 let TAPS={};let dd=(i,j)=>D(B(c1(),dotD(P[i],P[j])),cc(2)),as=cc(0),ring=cc(0),th;
 for(let [i,j,k] of fs){
 let dp;
 if(i===1)dp=Q(s);
 else{let t0=i===0?dt:N(dt),tf=D(A(g,t0),B(c1(),M(g,t0)));dp=D(Q(tf),A(c1(),Q(tf)))}
 if(dp.v[0]<=0||dp.v[1]>=1)return null;
 let d0=dd(j,k),d1=dd(i,k),num=B(A(d0,d1),dp),rad=M(dp,A(Q(r),D(Q(num),B(c1(),dp))));if(rad.v[0]<=0)return null;
 let ar=SQ(rad),H=M(cc(2),M(r,SQ(M(dp,B(c1(),dp)))));if(H.v[0]<=0)return null;
 as=A(as,ar);TAPS[i]=[D(B(A(dp,d1),d0),ar),D(B(A(dp,d0),d1),ar),D(num,ar),dp,d0,d1];
 if(i===1)th=AT(D(M(cc(2),num),H));
 else {let db=i===0?d1:d0,nn=i===0?B(A(dp,d0),d1):B(A(dp,d1),d0),t=D(nn,ar);ring=A(ring,A(M(db,t),M(C(L),AT(t))))}
 }
 let q=A(B(as,M(cc(2),M(cpi(),C(sc)))),M(C(sub(mul(two,sc),si)),th));q=A(q,M(C(L),M(cr(3,2),cpi())));q=B(q,ring);
 let ssn=s,cv=v,sineGap=d=>M(cc(2),SQ(M(d,B(c1(),d)))),stat=[];for(let [i,mi,ix,tan] of [[1,0,0,[cv,cc(0),N(ssn)]],[2,2,1,[N(cv),cc(0),N(ssn)]]]){let e0=TAPS[mi][2],e1=TAPS[1][2],e2=A(TAPS[mi][i===1?0:1],TAPS[1][i===1?1:0]);stat.push(A(B(M(e0,sineGap(TAPS[mi][3])),M(e1,sineGap(TAPS[1][3]))),M(e2,dotD(tan,P[4]))));}return [B(C(add(UI,mul(I(6),UC))),q),...stat];
}
function centered7(X){
 let mid=X.map(v=>(v[0]+v[1])/2),p,g;
 try{g=grad7(X,true);p=grad7(mid.map(I),false)}catch(e){return {lo:-Infinity}}finally{GRAD=false;DIM=7}
 if(!g||!p||g.some(a=>!a.d))return {lo:-Infinity};let range=g.map((a,j)=>{let r=p[j].v;for(let i=0;i<X.length;i++)r=add(r,mul(a.d[i],sub(X[i],I(mid[i]))));return [Math.max(r[0],a.v[0]),Math.min(r[1],a.v[1])];});if(range.slice(1).some(a=>a[0]>0||a[1]<0))return {lo:Infinity,stat:true};let Y=X.map(v=>v.slice());for(let k=1;k<=2;k++)for(let j=0;j<5;j++){let dj=g[k].d[j];if(dj[0]<=0&&dj[1]>=0)continue;let R0=p[k].v;for(let i=0;i<5;i++)if(i!==j)R0=add(R0,mul(g[k].d[i],sub(Y[i],I(mid[i]))));let sol=dj[0]>0?div(neg(R0),dj):div(R0,neg(dj));let yy=clip(Y[j],add(I(mid[j]),sol)[0],add(I(mid[j]),sol)[1]);if(!yy)return {lo:Infinity,stat:true};Y[j]=yy;}return {box:Y,lo:range[0][0],imp:g[0].d.map((a,i)=>Math.max(Math.abs(a[0]),Math.abs(a[1]))*(X[i][1]-X[i][0]))};
}
function run(limit=100000){let init=[[R(134,1000)[0],R(731,1269)[1]],[R(119,1000)[0],1],[0,1],[0,1],[-1,1]],stack=[init],nodes=0,cut=0,pass=0,min=Infinity;
while(stack.length){let X=stack.pop();if(++nodes>limit)return {fail:'budget',nodes,cut,pass,min,X,pending:stack.length+1};if(nodes%10000===0)console.error(JSON.stringify({nodes,cut,pass,min,X,pending:stack.length}));let z=calc(X);if(z===null){cut++;continue}if(z>T){pass++;min=Math.min(min,z);continue}let cen;if(X.every(v=>v[1]-v[0]<.2)){cen=centered7(X);if(cen.stat){cut++;continue}if(cen.lo>T){pass++;min=Math.min(min,cen.lo);continue}if(cen.box&&cen.box.some((v,i)=>v[1]-v[0]<(X[i][1]-X[i][0])*.8)){X=cen.box;let zz=calc(X);if(zz===null){cut++;continue}if(zz>T){pass++;min=Math.min(min,zz);continue}}}let w=X.map((v,i)=>(v[1]-v[0])*(i<2?2:1)),j=w.indexOf(Math.max(...w));if(cen?.imp){let j2=cen.imp.indexOf(Math.max(...cen.imp));if(w[j2]>=w[j]/4&&Number.isFinite(cen.imp[j2])&&cen.imp[j2]>0)j=j2;}let m=(X[j][0]+X[j][1])/2;if(w[j]<1e-9)return{fail:'tiny',nodes,cut,pass,min,X,z};let A=X.slice(),B=X.slice();A[j]=[X[j][0],m];B[j]=[m,X[j][1]];stack.push(B,A)}
return {nodes,cut,pass,min};}

if(typeof process!=='undefined')console.log(JSON.stringify(run(+process.argv[2]||100000)));