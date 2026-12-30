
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


const si=R(81707298,1e8),sc=R(82784992,1e8),L=R(68207023,1e8),UI=R(1613160,1e8),UC=R(731264,1e8),D=R(35095770984,1e12);
const roots=[[32721074,32721077],[54437760,54437763]];
function crit(w){return sub(add(w,L),div(sc,sqrtI(sub(one,w))))}
if(crit(R(32721074,1e8))[1]>=0||crit(R(32721077,1e8))[0]<=0||crit(R(54437760,1e8))[0]<=0||crit(R(54437763,1e8))[1]>=0)throw Error('roots')
const dm=R(79,10000)[0],amin=mul(two,mul(I(dm),sqrtI(I(dm))))[0];
function clip(a,lo,hi){let l=Math.max(a[0],lo),u=Math.min(a[1],hi);return l<=u?[l,u]:null}
function phi(d,t,h,ss){return div(add(sub(mul(d,t),mul(ss,atan2I(t,h))),mul(L,atanSigned(t))),two)}

function point(t,isin){let z=I(t),zz=sq(z);return div(isin?mul(two,z):sub(one,zz),add(one,zz))}
function unit(a,isin){a=[Math.max(0,a[0]),Math.min(1,a[1])];return[point(a[isin?0:1],isin)[0],point(a[isin?1:0],isin)[1]]}
function shapeDef(X){
 let x=X[0],y=X[1],v=unit(x,false),s=unit(x,true),u=unit(y,false),r=unit(y,true);
 if(sub(x,y)[0]>0||sq(r)[1]<dm)return{cut:true};
 let dI=clip(sq(s),dm,1),dC=clip(div(sub(one,mul(u,v)),two),dm,1);if(!dI||!dC)return{cut:true};
 let delta=sub(v,u);delta[0]=Math.max(0,delta[0]);if(delta[1]<0)return{cut:true};
 let L2a=add(sq(r),sq(delta)),L2b=sub(add(one,sq(v)),mul(two,mul(u,v))),L2=[Math.max(L2a[0],L2b[0]),Math.min(L2a[1],L2b[1])],alt=sqrtI(L2);
 if(alt[0]<=0)return{lower:0};let A=clip(mul(s,alt),amin,2);if(!A)return{cut:true};
 let h=clip(div(mul(v,r),alt),0,1);if(!h)return{cut:true};
 let tI=clip(div(mul(v,delta),A),0,20),tC=clip(div(s,alt),0,20);if(!tI||!tC)return{cut:true};
 let qi=mul(two,phi(dI,tI,h,si)),own=phi(dC,tC,h,sc);
 let T=sqrtI(sub(div(one,dC),one)),m=Math.max(0,add(own,div(add(sub(mul(dC,T),mul(sc,PI2)),mul(L,atanSigned(T))),two))[1]);
 for(let [a,b] of roots){let w=[R(a,1e8)[0],R(b,1e8)[1]];if(dC[0]>w[1])continue;let tt=sqrtI(sub(div(w,dC),one)),hh=sqrtI(sub(one,w));for(let z of [tt,neg(tt)])if(z[1]>=-tC[1])m=Math.max(m,add(own,phi(dC,z,hh,sc))[1])}
 let def=add(mul(two,I(Math.max(0,sub(UI,qi)[0]))),mul(I(8),I(Math.max(0,sub(UC,I(m))[0]))));
 return{cut:def[0]>mul(two,D)[1],lower:def[0]};
}
function box(a,b){return[R(a,1000)[0],R(b,1000)[1]]}
const jobs=[{axis:'B',lo:220,hi:400,target:74},{axis:'A',lo:400,hi:560,target:7},{axis:'B',lo:220,hi:450,target:67},{axis:'A',lo:450,hi:560,target:26},{axis:'B',lo:220,hi:500,target:52},{axis:'A',lo:500,hi:560,target:48},{axis:'B',lo:220,hi:560,target:39}];
function cert(k,limit=2000000){let j=jobs[k],X0=j.axis==='A'?[box(j.lo,j.hi),box(220,1000)]:[box(220,560),box(j.lo,j.hi)],stack=[X0],nodes=0,cut=0,min=Infinity,target=R(j.target,1000)[1];
 while(stack.length){let X=stack.pop();if(++nodes>limit)return{fail:'budget',k,nodes,cut,X,pending:[X,...stack]};let z=shapeDef(X);if(z.cut&&z.lower===undefined){cut++;continue}if(z.lower!==undefined&&z.lower>target){min=Math.min(min,z.lower);cut++;continue}
 if(X.every(a=>a[1]-a[0]<1e-11))return{fail:'tiny',k,nodes,cut,X,z,target};
 let W=X.map(z=>z[1]-z[0]),i=W.indexOf(Math.max(...W)),t=(X[i][0]+X[i][1])/2,l=X.map(z=>z.slice()),r=X.map(z=>z.slice());l[i][1]=t;r[i][0]=t;stack.push(l,r)
 }return{k,j,nodes,cut,min,target}
}
if(process.argv.length>2)console.log(JSON.stringify(cert(+process.argv[2])));else for(let k=0;k<jobs.length;k++)console.log(JSON.stringify(cert(k)));
