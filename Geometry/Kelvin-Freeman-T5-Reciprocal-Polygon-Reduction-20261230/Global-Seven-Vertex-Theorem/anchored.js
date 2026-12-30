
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
const zgrad=()=>[I(0),I(0),I(0)];
let GRAD=false;
function C(a){return{v:a,d:GRAD?zgrad():null}}
function V(a,j){let d=GRAD?zgrad():null;if(d)d[j]=one;return{v:a,d}}
function A(a,b){return{v:add(a.v,b.v),d:a.d&&b.d?a.d.map((x,j)=>add(x,b.d[j])):null}}
function N(a){return{v:neg(a.v),d:a.d?a.d.map(neg):null}}
function B(a,b){return A(a,N(b))}
function M(a,b){return{v:mul(a.v,b.v),d:a.d&&b.d?a.d.map((x,j)=>add(mul(x,b.v),mul(a.v,b.d[j]))):null}}
function D(a,b){return{v:div(a.v,b.v),d:a.d&&b.d&&sq(b.v)[0]>0?a.d.map((x,j)=>div(sub(mul(x,b.v),mul(a.v,b.d[j])),sq(b.v))):null}}
function Q(a){return{v:sq(a.v),d:a.d?a.d.map(x=>mul(mul(two,a.v),x)):null}}
function AT(a){return{v:atanSigned(a.v),d:a.d?a.d.map(x=>div(x,add(one,sq(a.v)))):null}}
function AT2(y,x){let den=add(sq(x.v),sq(y.v));return{v:atan2I(y.v,x.v),d:y.d&&x.d&&den[0]>0?y.d.map((d,j)=>div(sub(mul(x.v,d),mul(y.v,x.d[j])),den)):null}}
function athSigned(x){return x>=0?atanhPos(x):neg(atanhPos(-x))}
function ATH(a){return{v:[athSigned(a.v[0])[0],athSigned(a.v[1])[1]],d:a.d?a.d.map(x=>div(x,sub(one,sq(a.v)))):null}}
const cc=x=>C(I(x)),c1=()=>C(one),cpi=()=>C(PI2);

const SCALE=100000000,CF=[[6322415,-7569920,-748233,-11734426,-60000000,-12912986,-11857736,-60000000,-60000000,-60000000,-46200887,-7219227],[-23472826,-9569563,-12071111,-60000000,-40735473,10078260,-8713803,-60000000,60000000,44226183,-22950260,1326830]],RADIUS_NUM=1,RADIUS_DEN=30;
const HMIN=R(22,1000)[0],HMAX=R(983,1000)[1],ELL2=R(1,100)[0],CUTS=[2785,27615].map(n=>R(n-30700,1e6)[0]),SS=[720608,690506].map(n=>R(n,1e6)),L=R(526704,1e6);
function sqrtLo(x){if(x<=0)return 0;let y=Math.sqrt(x);while(sq(I(y))[1]>x){y=dn(y);if(y<=0)return 0}return y}
function sqrtHi(x){if(x<0)throw Error('sqrt');if(x===0)return 0;let y=Math.sqrt(x);while(sq(I(y))[0]<x)y=up(y);return y}
function sqrtI(x){if(x[0]<0)throw Error('sqrt negative');return [sqrtLo(x[0]),sqrtHi(x[1])]}
const Z0=sub(I(5),mul(two,sqrtI(I(5)))),SZ0=sqrtI(Z0),H0=div(one,sqrtI(add(Z0,two))),S0=[div(mul(H0,add(Z0,I(3))),mul(two,add(Z0,one))),H0],P0=[div(mul(SZ0,sub(one,Z0)),mul(I(4),sq(add(one,Z0)))),null];
P0[1]=mul(I(-2),P0[0]);const Q0=neg(div(one,mul(add(Z0,one),add(Z0,two)))),Y0=[mul(H0,SZ0),div(H0,SZ0)],B0=Y0.map(atanSigned),TH0=[div(PI,I(5)),div(mul(I(3),PI),I(10))],G0=Y0.map(y=>div(mul(sub(one,sq(H0)),y),add(one,sq(y)))),RAD=R(RADIUS_NUM,RADIUS_DEN)[0];
const rat=n=>C(R(n,SCALE)); 
function free(a,t,i){let c=CF[i].map(rat),a2=Q(a),t2=Q(t);return A(A(M(a2,A(A(A(c[0],M(a,A(c[3],M(a,c[7])))),M(t,A(c[4],M(a,c[8])))),M(t2,c[9]))),M(M(a,t),A(c[1],M(t,A(c[5],M(t,c[10])))))),M(t2,A(c[2],M(t,A(c[6],M(t,c[11]))))))}
function eScore(i,X,rec,grad=false,feasible=false){
 GRAD=grad;let [H,V1,V2]=X.map((x,k)=>V(x,k)),small=rec==='small',J=small?N(M(V1,V2)):V1,y=small?M(H,V1):V2,HJ=M(H,J),h1=D(A(H,J),A(c1(),HJ)),h2=D(B(H,J),B(c1(),HJ));
 let K=M(B(c1(),Q(H)),B(c1(),Q(J))),Rprod=D(K,B(c1(),Q(HJ))),G=M(Rprod,D(y,A(c1(),Q(y)))),b=small?AT(y):rec?B(cpi(),AT(y)):AT(y),theta=small?AT(V1):rec?B(cpi(),AT(M(H,y))):AT2(y,H),m=small?AT(V2):rec?N(AT(M(HJ,y))):AT2(N(HJ),y);
 if(feasible&&!rec){let ku=K.v[1],rr=Math.max(0,sub(div(I(ku),I(ELL2)),one)[1]),ub=sqrtHi(rr),mb=atanPos(ub)[1];m.v=[Math.max(m.v[0],-mb),Math.min(m.v[1],mb)]}
 if(!small&&X[1][0]>=0)m.v[1]=Math.min(0,m.v[1]);if(!small&&X[1][1]<=0)m.v[0]=Math.max(0,m.v[0]);if(feasible&&m.v[0]>m.v[1])return{empty:true};
 let q=A(B(G,M(C(SS[i]),theta)),M(C(L),b)),ell=null;
 if(small)ell=D(K,M(A(c1(),Q(y)),A(c1(),Q(V2))));
 else if(rec)ell=D(M(K,Q(y)),M(A(c1(),Q(y)),A(c1(),Q(M(HJ,y)))));
 else{let den=M(A(c1(),Q(y)),A(Q(y),Q(HJ)));if(den.v[0]>0)ell=D(M(K,Q(y)),den)}
 let bd=B(b,C(B0[i])),a1=B(h1,C(H0)),a2=B(h2,C(H0)),t1=A(bd,m),t2=B(bd,m),hs=B(D(M(M(cc(2),H),B(c1(),Q(J))),B(c1(),Q(HJ))),M(cc(2),C(H0)));
 let score=B(B(B(B(B(G,C(G0[i])),M(C(S0[i]),B(theta,C(TH0[i])))),M(C(P0[i]),hs)),M(M(cc(2),C(Q0)),bd)),A(free(a1,t1,i),free(a2,t2,i)));
 return {score,q,ell,h1,h2,K,J,y,b,tau:[A(b,m),B(b,m)],local:[a1,t1,a2,t2]}
}
function altitudeCut(r){if(!r.ell)return false;for(let j=0;j<2;j++){if(r.tau[j].v[1]<0){let h=j?r.h2.v:r.h1.v,Rlo=sqrtLo(sub(one,sq(h))[0]),Rhi=sub(one,sq(h))[1];if(Rhi<R(1,25)[0])return true;let need=sub(mul(R(2,5),I(Rlo)),R(1,25))[0];if(r.ell.v[1]<need)return true}}return false}
function cosUpper(x){if(x<0||x>PI2[1])throw Error("cos domain");let p=one,xx=sq(I(x)),s=one;for(let j=1;j<=12;j++){p=div(mul(p,xx),I((2*j-1)*(2*j)));s=add(s,j%2?neg(p):p)}return Math.min(1,s[1]);}
function abslo(x){if(x[0]>=0)return x[0];if(x[1]<=0)return -x[1];return 0}
function faceScore(X,grad=false){
 GRAD=grad;let [h,u,d]=X.map((x,k)=>V(x,k)),a=B(h,C(H0)),v=N(D(u,cc(2))),t1=A(v,d),t2=B(v,d),score=A(A(free(a,t1,0),free(a,t2,0)),free(a,u,1));
 return{score,tau:[A(C(B0[0]),t1),A(C(B0[0]),t2),A(C(B0[1]),u)],R:B(c1(),Q(h)),local:[a,t1,t2]}
}
function centered(a,X,mid,point){if(!a.d)return a.v[1];let u=point.v[1];for(let j=0;j<3;j++)u=up(u+mul(a.d[j],sub(X[j],I(mid[j])))[1]);return Math.min(u,a.v[1])}
function check(i,rec,limit=2000000){
 let face=i===2,small=rec==='small',stack=[face?[[HMIN,HMAX],[sub(neg(PI2),B0[1])[0],sub(PI2,B0[1])[1]],[0,PI2[1]]]:small?[[HMIN,HMAX],[0,R(1,10)[1]],[-10,10]]:[[HMIN,HMAX],[-HMAX,HMAX],[rec?0:R(1,100)[0],1]]],nodes=0,cut=0,accept=0,local=0,highest=-Infinity;
 while(stack.length){let X=stack.pop();if(++nodes%25000===0)progress({i,rec,nodes,cut,accept,local,stack:stack.length});if(nodes>limit)return{fail:"node budget",nodes,cut,accept,local,highest};
 let r;
 if(face){
  r=faceScore(X);
  if(r.tau.some(t=>t.v[0]>PI2[1]||t.v[1]<-PI2[1]||abslo(t.v)>PI2[1])){cut++;continue}
  let cu=r.tau.map(t=>sq(I(cosUpper(Math.min(PI2[1],abslo(t.v)))))[1]);if(cu.some(z=>up(r.R.v[1]*z)<ELL2)){cut++;continue}
  let ac=false;for(let j=0;j<3;j++){let j1=(j+1)%3,j2=(j+2)%3;if(r.tau[j1].v[0]>=0&&r.tau[j2].v[0]>=0&&up(up(r.R.v[1]*cu[j1])*cu[j2])<ELL2)ac=true}if(ac){cut++;continue}
 }else{
  if(!small&&(X[1][0]>X[0][1]||X[1][1]<-X[0][1]||mul(sub(one,sq(X[0])),sub(one,sq(X[1])))[1]<ELL2)){cut++;continue}
  r=eScore(i,X,rec,false,true);if(r.empty||i===0&&r.b.v[1]<R(1,10)[0]||altitudeCut(r)||small&&(r.y.v[0]>R(1,100)[1]||r.J.v[0]>X[0][1]||r.J.v[1]<-X[0][1]||r.K.v[1]<ELL2)||r.h1.v[0]>HMAX||r.h2.v[0]>HMAX||r.h1.v[1]<HMIN||r.h2.v[1]<HMIN||r.q.v[1]<CUTS[i]||r.ell&&r.ell.v[1]<ELL2){cut++;continue}
 }
 if(r.local.every(a=>a.v[0]>=-RAD&&a.v[1]<=RAD)){local++;continue}
 if(r.score.v[1]<0){accept++;highest=Math.max(highest,r.score.v[1]);continue}
 let mid=X.map(x=>(x[0]+x[1])/2),p=face?faceScore(mid.map(I)):eScore(i,mid.map(I),rec),d=face?faceScore(X,true):eScore(i,X,rec,true);
 if(!face&&centered(d.q,X,mid,p.q)<CUTS[i]){cut++;continue}
 let u=centered(d.score,X,mid,p.score);if(u<0){accept++;highest=Math.max(highest,u);continue}
 if(X.every(x=>x[1]-x[0]<1e-10))return{fail:"unresolved local state",nodes,cut,accept,local,X,score:u,p:p.score.v[0],highest};
 let j=0,widths=X.map((a,j)=>{let w=a[1]-a[0];if(!d.score.d)return w;let g=d.score.d[j];return w*Math.max(.02,g[1],-g[0])});for(let k=1;k<3;k++)if(widths[k]>widths[j])j=k;
 let m0=mid[j],a=X.map(a=>a.slice()),b=X.map(a=>a.slice());if(m0===X[j][0]||m0===X[j][1])throw Error("no split");a[j][1]=m0;b[j][0]=m0;stack.push(a,b)
 }
 return{nodes,cut,accept,local,highest}
}
function progress(x){if(typeof process!=='undefined')console.error(JSON.stringify(x))}
if(typeof process!=='undefined'&&process.argv&&process.argv.length>2){let i=Number(process.argv[2]),rec=process.argv[3]==='small'?'small':process.argv[3]==='true';if(i<0||i>2||!Number.isInteger(i))throw Error('usage: node checker.js GROUP false|true|small');console.log(JSON.stringify(check(i,rec,10000000)))}
