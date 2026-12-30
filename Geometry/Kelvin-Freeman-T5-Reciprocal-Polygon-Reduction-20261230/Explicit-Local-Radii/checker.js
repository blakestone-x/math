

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
function verifyRadius(num,den){let rad=R(num,den),dh=[-rad[1],rad[1]],H=add(h,dh),U=add(as,dh),V=U,W=sub(PI2,add(U,V));let A=endpoint(H,U,wSp),B=endpoint(H,V,wSp),C=endpoint(H,W,wR),hh=add(add(A.hh,B.hh),C.hh),hs=div(sub(add(A.ht,B.ht),mul(two,C.ht)),rt),ha=div(sub(A.ht,B.ht),rt),ss=add(div(add(A.tt,B.tt),two),mul(two,C.tt)),aa=div(add(A.tt,B.tt),two),sa=div(sub(A.tt,B.tt),two),abs=a=>[0,Math.max(Math.abs(a[0]),Math.abs(a[1]))];return{num,den,rows:[add(hh,add(abs(hs),abs(ha)))[1],add(ss,add(abs(hs),abs(sa)))[1],add(aa,add(abs(ha),abs(sa)))[1]],matrix:[hh,hs,ha,ss,sa,aa]}}

function testBox(H,U,V){let W=sub(PI2,add(U,V)),A=endpoint(H,U,wSp),B=endpoint(H,V,wSp),C=endpoint(H,W,wR),hh=add(add(A.hh,B.hh),C.hh),hs=div(sub(add(A.ht,B.ht),mul(two,C.ht)),rt),ha=div(sub(A.ht,B.ht),rt),ss=add(div(add(A.tt,B.tt),two),mul(two,C.tt)),aa=div(add(A.tt,B.tt),two),sa=div(sub(A.tt,B.tt),two),abs=a=>[0,Math.max(Math.abs(a[0]),Math.abs(a[1]))];let p=neg(hh),q=neg(ss),r=neg(aa),u=neg(hs),v=neg(ha),w=neg(sa);let minor=sub(mul(p,q),sq(u));let det=add(sub(mul(p,sub(mul(q,r),sq(w))),mul(q,sq(v))),sub(mul(two,mul(u,mul(v,w))),mul(r,sq(u))));return[-p[0],-minor[0],-det[0]]}
function branch(num,den){let rad=R(num,den),dr=[-rad[1],rad[1]],stack=[[add(h,dr),add(as,dr),add(as,dr)]],nodes=0,accept=0,high=-Infinity;while(stack.length){let X=stack.pop();if(++nodes>2000000)return{num,den,fail:'budget',nodes,accept};let rr=testBox(...X),u=Math.max(...rr);if(u<0){accept++;high=Math.max(high,u);continue}let j=0;for(let k=1;k<3;k++)if(X[k][1]-X[k][0]>X[j][1]-X[j][0])j=k;let mid=(X[j][0]+X[j][1])/2;if(X[j][1]-X[j][0]<1e-8)return{num,den,fail:'unresolved',nodes,accept,rr,X};let a=X.map(v=>v.slice()),b=X.map(v=>v.slice());a[j][1]=mid;b[j][0]=mid;stack.push(a,b)}return{num,den,nodes,accept,high}}
const checks=[branch(1,100),branch(1,75)];
for(const c of checks)if(c.fail)throw Error(JSON.stringify(c));
if(checks[0].nodes!==67||checks[1].nodes!==197)throw Error('unexpected branch counts');
console.log(JSON.stringify({z,h,as,ar,wSp,wR,checks}));