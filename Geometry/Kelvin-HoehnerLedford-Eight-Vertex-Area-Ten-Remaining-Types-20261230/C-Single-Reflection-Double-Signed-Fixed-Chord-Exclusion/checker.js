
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
const signedCap=R(237,100000)[1];if(fixedCap(I(.5),sc,roots)>=signedCap)throw Error('signed C high-d cap');
const signedCL=mul(two,sub(UC,I(signedCap)))[0];


const BT=R(6,1000)[1],G=R(288,175),Mcap=R(1,100)[1];
function dim(A){return div(sq(A),add(one,sq(A)))}

const w1=[R(roots[0][0],1e8)[0],R(roots[0][1],1e8)[1]],w2=[R(roots[1][0],1e8)[0],R(roots[1][1],1e8)[1]];
const Apeak=sub(one,div(add(w2,L),two)),Bpeak=sub(one,div(add(w1,L),two));
const p0=sub(mul(sq(Apeak),w2),mul(sq(Bpeak),w1)),p1=add(sub(sq(Bpeak),sq(Apeak)),mul(two,sub(mul(Bpeak,w1),mul(Apeak,w2))));
if(Apeak[0]<=w1[1]||Bpeak[0]<=w1[1]||add(p0,mul(I(Math.min(0,p1[0])),I(w1[1])))[0]<=0)throw Error('C unimodality');
const ta=sqrtI(div(Apeak,sub(one,Apeak)));if(ta[1]>=1||div(mul(two,ta),sub(one,sq(ta)))[0]<=G[1])throw Error('peak sum');

function certBridge(which,limit=2000000){
 let stack=which===0?[[[0,G[1]]]]:which===1?[[[sub(one,w2)[0],.5]]]:[[[DM,sq(div(mul(two,R(28,100)),add(one,sq(R(28,100)))))[1]]]],nodes=0,cuts=0,accepted=0,min=Infinity,max=-Infinity;
 while(stack.length){let X=stack.pop();if(++nodes>limit)return{fail:'budget',which,nodes,cuts,accepted,min,max,pending:stack.length+1,X};
 if(nodes%100000===0)console.error(JSON.stringify({which,nodes,cuts,accepted,min,max,X}));
 let lower;
 if(which===0){
   let aa=X[0],bhalf=div(sub(G,aa),add(one,mul(G,aa)));bhalf=[Math.max(0,bhalf[0]),Math.max(0,bhalf[1])];
   let a=clipI(dim(aa),DM,1),b=clipI(dim(bhalf),DM,1);if(!a||!b){cuts++;continue}
   lower=sub(mul(two,UC),add(I(fixedCap(a,sc,roots)),I(fixedCap(b,sc,roots))))[0];
 }else if(which===1){
   let a=X[0],b=sub(one,a);lower=sub(mul(two,UC),add(I(fixedCap(a,sc,roots)),I(fixedCap(b,sc,roots))))[0];
 }else{
   let u=fixedCap(X[0],si,rootsII);if(u<Mcap){accepted++;max=Math.max(max,u);continue}
 }
 if(which!==2&&lower>(which===1?UC[1]:BT)){accepted++;min=Math.min(min,lower);continue}
 let w=X.map(x=>x[1]-x[0]),j=w.indexOf(Math.max(...w)),m=(X[j][0]+X[j][1])/2;if(w[j]<1e-10)return{fail:'tiny',which,nodes,cuts,accepted,min,max,X,lower};let A=X.slice(),B=X.slice();A[j]=[X[j][0],m];B[j]=[m,X[j][1]];stack.push(B,A)
 }
 return{which,nodes,cuts,accepted,min,max,target:which===2?Mcap:which===1?UC[1]:BT}
}
if(typeof process!=='undefined'){let a=process.argv.slice(2);if(a.length)console.log(JSON.stringify(certBridge(+a[0],a[1]?+a[1]:2000000)))}
