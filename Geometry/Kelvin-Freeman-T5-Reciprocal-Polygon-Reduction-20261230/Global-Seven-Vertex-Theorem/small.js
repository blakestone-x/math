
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
const AW=[2932481,3433313,3259528,4022556,3414294],POT=[[-1395840,356816,0,-3659325,-291568,-135886,2307846,-2246728,0,765942,0,0],[-3627441,3091684,0,-2842081,-136318,-551430,4381950,-4412945,0,675261,0,0],[-1881554,2175885,0,-3606485,147163,-49932,1818025,-1653057,0,-312885,0,0],[-2511004,1973605,0,-3103024,-7950,-470419,4328005,-3959080,0,247395,0,0],[-505397,497708,0,-3145660,569738,-716688,3695791,-3604327,0,-352430,0,0],[-3206293,2405363,0,-3737237,153974,-344364,4575555,-3494054,0,94605,0,0],[1445718,-1244944,0,-3562409,89816,-28132,1228254,-997756,0,-11786,0,0],[-3305126,2908205,0,-4147357,45089,-288981,4760602,-3947295,0,412277,0,0],[-908373,1155892,0,-3995666,649023,-158597,4748401,-3674026,0,-352346,0,0],[-1893548,1512832,0,-4087338,220089,-126867,4465327,-3297640,0,145992,0,0],[1843796,-1425951,0,-3110331,1594057,-988592,3166234,-2562089,0,-1726531,0,0],[-2586925,2117947,0,-3384355,117805,-326345,4438865,-3900371,0,166020,0,0],[-2220349,1871305,0,-4222092,258836,-246786,4535734,-3564210,0,96181,0,0],[-2039636,1705684,0,-3686486,69819,-275774,2729600,-1987509,0,429775,0,0],[-1254213,863300,0,-3405734,113731,-332579,3704442,-2881232,0,-33178,0,0],[-2254688,2035032,0,-3556057,227552,-212001,4571705,-4005545,0,-19585,0,0]],CAPS=[4644664,821518,1605365,2381644,1275895,1491096,207659,2544979,2134404,-10953946,-11318529,-4500735,-10304039,-11459025,-5425087],DELTA=100;

const SCALE=10000000, HMAX=R(983,1000)[1],ELL2=R(1,100)[0], CUTS=[2785,27615].map(n=>R(n-28600,1e6)[0]),SPECIALCUT=R(-27813,1e6)[0],HMIN=R(22,1000)[0], SS=[720608,690506].map(n=>R(n,1e6)), L=R(526704,1e6);
const NEDGE=[2,1,1,2,2,2,1,2,2],NFACE=[2,2,1,2,2,1],VT=[[0,1],[0,3],[0,4],[1,2],[1,3],[1,4],[2,2],[2,3],[2,4]],EP=[[0,1],[2,2],[3,3],[4,5],[6,7],[8,9],[10,11],[12,13],[14,15]],FP=[[0,2,6],[4,7,12],[10,13,13],[1,3,8],[5,9,14],[11,15,15]],TYPE=[1,0,0,1,0,0,1,0,0],SPECIAL=1,NE=9,NF=6;
const rat=n=>C(R(n,SCALE)),K2=C0=>M(C0,C0),K3=C0=>M(K2(C0),C0);
function poly(h,s,p){let a=POT[p].map(rat),h2=Q(h);return [A(M(a[0],h),M(a[1],h2)),A(A(a[3],M(a[6],h)),M(a[7],h2)),A(a[4],M(a[9],h)),a[5]]}
function eScore(i,X,rec,grad=false,feasible=false){
 GRAD=grad;let [H,V1,V2]=X.map((x,k)=>V(x,k)),small=rec==='small',J=small?N(M(V1,V2)):V1,y=small?M(H,V1):V2,HJ=M(H,J),a=cc(0),d=cc(0),h1=D(A(H,J),A(c1(),HJ)),h2=D(B(H,J),B(c1(),HJ)),s1=A(a,d),s2=B(a,d);
 let K=M(B(c1(),Q(H)),B(c1(),Q(J))),Rprod=D(K,B(c1(),Q(HJ))),G=M(Rprod,D(y,A(c1(),Q(y)))),b=small?AT(y):rec?B(cpi(),AT(y)):AT(y),theta=small?AT(V1):rec?B(cpi(),AT(M(H,y))):AT2(y,H),m=small?AT(V2):rec?N(AT(M(HJ,y))):AT2(N(HJ),y);
 if(feasible&&!rec){let ku=K.v[1],rr=Math.max(0,sub(div(I(ku),I(ELL2)),one)[1]),ub=Math.sqrt(rr);while(sq(I(ub))[0]<rr)ub=up(ub);let mb=atanPos(ub)[1];m.v=[Math.max(m.v[0],-mb),Math.min(m.v[1],mb)]}
 if(!small&&X[1][0]>=0)m.v[1]=Math.min(0,m.v[1]);if(!small&&X[1][1]<=0)m.v[0]=Math.max(0,m.v[0]);if(feasible&&m.v[0]>m.v[1])return{empty:true};
 let q=A(B(G,M(C(SS[TYPE[i]]),theta)),M(C(L),b)),ell=null;
 if(small)ell=D(K,M(A(c1(),Q(y)),A(c1(),Q(V2))));
 else if(rec)ell=D(M(K,Q(y)),M(A(c1(),Q(y)),A(c1(),Q(M(HJ,y)))));
 else{let den=M(A(c1(),Q(y)),A(Q(y),Q(HJ)));if(den.v[0]>0)ell=D(M(K,Q(y)),den)}
 let p=poly(h1,s1,EP[i][0]),r=poly(h2,s2,EP[i][1]),b2=Q(b),m2=Q(m),bm=M(b,m);
 let sum=A(A(p[0],r[0]),A(M(A(p[1],r[1]),b),M(B(p[1],r[1]),m)));
 sum=A(sum,A(M(A(p[2],r[2]),A(b2,m2)),M(B(p[2],r[2]),M(cc(2),bm))));
 sum=A(sum,A(M(A(p[3],r[3]),M(b,A(b2,M(cc(3),m2)))),M(B(p[3],r[3]),M(m,A(m2,M(cc(3),b2))))));
 let score=M(cc(NEDGE[i]),B(B(G,M(rat(AW[VT[i][0]]+AW[VT[i][1]]),theta)),sum));
 return {score,q,ell,h1,h2,K,J,y,b,tau:[A(b,m),B(b,m)]}
}
function sqrtLower(x){if(x<=0)return 0;let y=Math.sqrt(x);while(sq(I(y))[1]>x){y=dn(y);if(y<=0)return 0}return y}
function altitudeCut(r){if(!r.ell)return false;for(let j=0;j<2;j++){if(r.tau[j].v[1]<0){let h=j?r.h2.v:r.h1.v,Rlo=sqrtLower(sub(one,sq(h))[0]),Rhi=sub(one,sq(h))[1];if(Rhi<R(1,25)[0])return true;let need=sub(mul(R(2,5),I(Rlo)),R(1,25))[0];if(r.ell.v[1]<need)return true}}return false}
function cosUpper(x){if(x<0||x>PI2[1])throw Error("cos domain");let p=one,xx=sq(I(x)),s=one;for(let j=1;j<=12;j++){p=div(mul(p,xx),I((2*j-1)*(2*j)));s=add(s,j%2?neg(p):p)}return Math.min(1,s[1]);}
function abslo(x){if(x[0]>=0)return x[0];if(x[1]<=0)return -x[1];return 0}
function faceScore(i,X,grad=false){
 GRAD=grad;let [h,u,d]=X.map((x,k)=>V(x,k)),ids=FP[i],p=poly(h,cc(0),ids[0]),r=poly(h,cc(0),ids[1]),w=poly(h,cc(0),ids[2]);
 let tau,score;
 if(ids[1]===ids[2]){
  let v=D(B(cpi(),u),cc(2)),v2=Q(v),d2=Q(d);tau=[u,A(v,d),B(v,d)];
  score=A(p[0],M(cc(2),r[0]));
  score=A(score,A(M(p[1],u),M(r[1],B(cpi(),u))));
  score=A(score,A(M(p[2],Q(u)),M(r[2],M(cc(2),A(v2,d2)))));
  score=A(score,A(M(p[3],M(Q(u),u)),M(r[3],M(cc(2),M(v,A(v2,M(cc(3),d2)))))));
 }else{
  let z=B(B(cpi(),u),d);tau=[u,d,z];
  score=A(A(p[0],r[0]),w[0]);
  score=A(score,A(M(w[1],cpi()),A(M(B(p[1],w[1]),u),M(B(r[1],w[1]),d))));
  score=A(score,A(A(M(p[2],Q(u)),M(r[2],Q(d))),M(w[2],Q(z))));
  score=A(score,A(A(M(p[3],M(Q(u),u)),M(r[3],M(Q(d),d))),M(w[3],M(Q(z),z))));
 }
 return{score:M(cc(NFACE[i]),score),tau,R:B(c1(),Q(h))}
}
function centered(a,X,mid,point){if(!a.d)return a.v[1];let u=point.v[1];for(let j=0;j<3;j++)u=up(u+mul(a.d[j],sub(X[j],I(mid[j])))[1]);return Math.min(u,a.v[1])}
function check(i,rec,limit=2000000){
 let face=i>=NE,small=rec==='small',k=face?i-NE:i,CAP=R(CAPS[i],SCALE)[0],stack=[face?[[HMIN,HMAX],[-PI2[1],PI2[1]],[FP[k][1]===FP[k][2]?0:-PI2[1],PI2[1]]]:small?[[HMIN,HMAX],[0,R(1,10)[1]],[-10,10]]:[[HMIN,HMAX],[-HMAX,HMAX],[rec?0:R(1,100)[0],1]]],nodes=0,cut=0,accept=0,highest=-Infinity;
 while(stack.length){let X=stack.pop();if(++nodes%25000===0)progress({i,rec,nodes,cut,accept,stack:stack.length});if(nodes>limit)return{fail:"node budget",nodes,cut,accept};
 let r;
 if(face){
  r=faceScore(k,X);
  if(r.tau.some(t=>t.v[0]>PI2[1]||t.v[1]<-PI2[1]||abslo(t.v)>PI2[1])){cut++;continue}
  let cu=r.tau.map(t=>sq(I(cosUpper(Math.min(PI2[1],abslo(t.v)))))[1]);if(cu.some(z=>up(r.R.v[1]*z)<ELL2)){cut++;continue}
 let ac=false;for(let j=0;j<3;j++){let j1=(j+1)%3,j2=(j+2)%3;if(r.tau[j1].v[0]>=0&&r.tau[j2].v[0]>=0&&up(up(r.R.v[1]*cu[j1])*cu[j2])<ELL2)ac=true}if(ac){cut++;continue}
 }else{
  if(!small&&(X[1][0]>X[0][1]||X[1][1]<-X[0][1]||mul(sub(one,sq(X[0])),sub(one,sq(X[1])))[1]<ELL2)){cut++;continue}
  r=eScore(k,X,rec,false,true);if(r.empty||k===SPECIAL&&r.b.v[0]>R(DELTA,1000)[1]||altitudeCut(r)||small&&(r.y.v[0]>R(1,100)[1]||r.J.v[0]>X[0][1]||r.J.v[1]<-X[0][1]||r.K.v[1]<ELL2)||r.h1.v[0]>HMAX||r.h2.v[0]>HMAX||r.h1.v[1]<HMIN||r.h2.v[1]<HMIN||r.q.v[1]<(k===SPECIAL?SPECIALCUT:CUTS[TYPE[k]])||r.ell&&r.ell.v[1]<ELL2){cut++;continue}
 }
 if(r.score.v[1]<=CAP){accept++;highest=Math.max(highest,r.score.v[1]);continue}
 let mid=X.map(x=>(x[0]+x[1])/2),p=face?faceScore(k,mid.map(I)):eScore(k,mid.map(I),rec),d=face?faceScore(k,X,true):eScore(k,X,rec,true);
 if(!face&&centered(d.q,X,mid,p.q)<(k===SPECIAL?SPECIALCUT:CUTS[TYPE[k]])){cut++;continue}
 let u=centered(d.score,X,mid,p.score);if(u<=CAP){accept++;highest=Math.max(highest,u);continue}
 if(X.every(x=>x[1]-x[0]<1e-10))return{fail:"unresolved local state",nodes,cut,accept,X,score:u,p:p.score.v[0],cap:CAP};
 let j=0, widths=X.map((a,j)=>{let w=a[1]-a[0];if(!d.score.d)return w;let g=d.score.d[j];return w*Math.max(.1,g[1],-g[0])});for(let k=1;k<3;k++)if(widths[k]>widths[j])j=k;
 let m0=mid[j],a=X.map(a=>a.slice()),b=X.map(a=>a.slice());if(m0===X[j][0]||m0===X[j][1])throw Error("no split");a[j][1]=m0;b[j][0]=m0;stack.push(a,b)
 }
 return{nodes,cut,accept,highest,cap:CAP}
}
function progress(x){if(typeof process!=='undefined')console.error(JSON.stringify(x))}
if(typeof process!=='undefined'&&process.argv&&process.argv.length>2){let i=Number(process.argv[2]),rec=process.argv[3]==='small'?'small':process.argv[3]==='true';if(i<0||i>=NE+NF||!Number.isInteger(i))throw Error('usage: node checker.js GROUP false|true|small');console.log(JSON.stringify(check(i,rec,2000000)))}
