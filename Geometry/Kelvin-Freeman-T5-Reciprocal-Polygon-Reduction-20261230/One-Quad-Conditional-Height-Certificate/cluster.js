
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
const ROWS=[{"cnt":2,"alpha":25402228,"end":[{"beta":-10236532,"ga":[-609776,-904500,12064],"eta":[2901716,-3290824,-400012],"deg":4},{"beta":-9372948,"ga":[1055516,4811420,-4735884],"eta":[7192256,-4883842,-1821984],"deg":3}]},{"cnt":1,"alpha":13106880,"end":[{"beta":-4686474,"ga":[527758,2405710,-2367942],"eta":[51329,-78226,-79673],"deg":3},{"beta":-4686474,"ga":[527758,2405710,-2367942],"eta":[51329,-78226,-79673],"deg":3}]},{"cnt":2,"alpha":27677632,"end":[{"beta":-9966196,"ga":[1545968,5260164,-4949984],"eta":[7521142,-4721400,-1495210],"deg":3},{"beta":-10132868,"ga":[3061452,1788944,-3822220],"eta":[10977922,-5496926,-2787472],"deg":3}]},{"cnt":2,"alpha":28607020,"end":[{"beta":-10236532,"ga":[-609776,-904500,12064],"eta":[-2901716,3290824,400012],"deg":4},{"beta":-9966196,"ga":[1545968,5260164,-4949984],"eta":[-3913200,2044292,1070440],"deg":3}]},{"cnt":2,"alpha":28552556,"end":[{"beta":-9372948,"ga":[1055516,4811420,-4735884],"eta":[-7294914,5040294,1981330],"deg":3},{"beta":-10132868,"ga":[3061452,1788944,-3822220],"eta":[-9163470,3320136,2841020],"deg":3}]},{"cnt":1,"alpha":13807120,"end":[{"beta":-5328224,"ga":[1401040,1025504,-1580204],"eta":[1577680,-921654,-492802],"deg":3},{"beta":-5049370,"ga":[260026,430438,-575046],"eta":[3784910,-1935636,-981942],"deg":3}]},{"cnt":2,"alpha":28543628,"end":[{"beta":-9966196,"ga":[1545968,5260164,-4949984],"eta":[-3607942,2677108,424770],"deg":3},{"beta":-10656448,"ga":[2802080,2051008,-3160408],"eta":[-1577680,921654,492802],"deg":3}]},{"cnt":2,"alpha":28489164,"end":[{"beta":-10132868,"ga":[3061452,1788944,-3822220],"eta":[-1814452,2176790,-53548],"deg":3},{"beta":-10098740,"ga":[520052,860876,-1150092],"eta":[-3784910,1935636,981942],"deg":3}]}],SS=[658480,675100,703370,711830,723660,699700,708160,719990].map(n=>R(n,1e6)),UU=[58879,41631,15090,8233,509,18265,11118,2520],CAPS=[37763,34213,-196777,42075,150600,-35798,61798,55967].map(n=>R(n,1e6)[0]);
const CUTS=UU.map(n=>R(n-13400,1e6)[0]),L=R(525199,1e6),HMAX=R(998,1000)[1],QMAX=R(994,1000)[1],ELL2=R(1,10000)[0];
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
function rat(a){return C(R(a,2e7))}
function endparts(z,h,log){let mean=C(div(PI,I(z.deg===4?4:6))),q=Q(h),phi=[h,q,log],u=rat(z.beta),v=cc(0);for(let j=0;j<3;j++){u=A(u,M(rat(z.ga[j]),phi[j]));v=A(v,M(rat(z.eta[j]),phi[j]))}return [u,B(v,M(B(u,rat(z.beta)),mean))]}
function evalbox(i,X,rec,grad=false,feasible=false){
 GRAD=grad;let [H,J,y]=X.map((x,k)=>V(x,k)),HJ=M(H,J),a=ATH(H),d=ATH(J),h1=D(A(H,J),A(c1(),HJ)),h2=D(B(H,J),B(c1(),HJ)),s1=A(a,d),s2=B(a,d);
 let Rprod=D(M(B(c1(),Q(H)),B(c1(),Q(J))),B(c1(),Q(HJ))),V0=D(y,A(c1(),Q(y))),G=M(Rprod,V0),b=rec?B(cpi(),AT(y)):AT(y),theta=rec?B(cpi(),AT(M(H,y))):AT2(y,H),m=rec?N(AT(M(HJ,y))):AT2(N(HJ),y);
 if(feasible&&!rec){let ku=mul(sub(one,sq(X[0])),sub(one,sq(X[1])))[1],rr=Math.max(0,sub(div(I(ku),I(ELL2)),one)[1]),ub=Math.sqrt(rr);while(sq(I(ub))[0]<rr)ub=up(ub);let mb=atanPos(ub)[1];m.v=[Math.max(m.v[0],-mb),Math.min(m.v[1],mb)]}if(X[1][0]>=0)m.v[1]=Math.min(0,m.v[1]);if(X[1][1]<=0)m.v[0]=Math.max(0,m.v[0]);if(feasible&&m.v[0]>m.v[1])return{empty:true};let q=A(B(G,M(C(SS[i]),theta)),M(C(L),b));
 let K=M(B(c1(),Q(H)),B(c1(),Q(J))),ell=null;
 if(rec)ell=D(M(K,Q(y)),M(A(c1(),Q(y)),A(c1(),Q(M(HJ,y)))));
 else{let den=M(A(c1(),Q(y)),A(Q(y),Q(HJ)));if(den.v[0]>0)ell=D(M(K,Q(y)),den)}
 let row=ROWS[i],p1=endparts(row.end[0],h1,s1),p2=endparts(row.end[1],h2,s2),score=B(B(B(B(M(cc(row.cnt),G),M(rat(row.alpha),theta)),M(A(p1[0],p2[0]),b)),M(B(p1[0],p2[0]),m)),A(p1[1],p2[1]));
 return{q,ell,score,h1,h2}
}
function centered(a,X,mid,point){if(!a.d)return a.v[1];let u=point.v[1];for(let j=0;j<3;j++)u=up(u+mul(a.d[j],sub(X[j],I(mid[j])))[1]);return Math.min(u,a.v[1])}
function check(i,rec,limit=2000000){let stack=[[[0,HMAX],[-HMAX,HMAX],[0,1]]],nodes=0,cut=0,accept=0,highest=-Infinity;while(stack.length){let X=stack.pop();if(++nodes%25000===0)progress({i,rec,nodes,cut,accept,stack:stack.length});if(nodes>limit)return{fail:"node budget",nodes,cut,accept};if(X[1][0]>X[0][1]||X[1][1]<-X[0][1]){cut++;continue}let kU=mul(sub(one,sq(X[0])),sub(one,sq(X[1])))[1];if(kU<ELL2){cut++;continue}let r=evalbox(i,X,rec,false,true);if(r.empty){cut++;continue}if(r.h1.v[0]>(ROWS[i].end[0].deg===4?QMAX:HMAX)||r.h2.v[0]>(ROWS[i].end[1].deg===4?QMAX:HMAX)||r.h1.v[1]<0||r.h2.v[1]<0||r.q.v[1]<CUTS[i]||r.ell&&r.ell.v[1]<ELL2){cut++;continue}if(r.score.v[1]<=CAPS[i]){accept++;highest=Math.max(highest,r.score.v[1]);continue}
 let mid=X.map(x=>(x[0]+x[1])/2),p=evalbox(i,mid.map(I),rec),d=evalbox(i,X,rec,true),qU=centered(d.q,X,mid,p.q);if(qU<CUTS[i]){cut++;continue}let u=centered(d.score,X,mid,p.score);if(u<=CAPS[i]){accept++;highest=Math.max(highest,u);continue}
 if(X.every(x=>x[1]-x[0]<1e-10))return {fail:"unresolved local state",nodes,cut,accept,X,score:u,q:qU,p:p.score.v[0]}
 let j=0;let widths=X.map((a,j)=>{let w=a[1]-a[0];if(!d.score.d)return w;let g=d.score.d[j],gAbs=Math.max(g[1],-g[0]);return w*Math.max(.1,gAbs)});
 for(let k=1;k<3;k++)if(widths[k]>widths[j])j=k;
 let m0=mid[j],a=X.map(a=>a.slice()),b=X.map(a=>a.slice());if(m0===X[j][0]||m0===X[j][1])throw Error("no split");a[j][1]=m0;b[j][0]=m0;stack.push(a,b)
 }return {nodes,cut,accept,highest,cap:CAPS[i]}}

if(typeof process!=='undefined'&&process.argv){let i=Number(process.argv[2]),rec=process.argv[3]==='true';if(!Number.isInteger(i)||i<0||i>7||!['false','true'].includes(process.argv[3]))throw Error('Usage: node checker.js GROUP false|true');console.log(JSON.stringify(check(i,rec,2000000)));}
function progress(x){if(typeof process!=='undefined')console.error(JSON.stringify(x));}