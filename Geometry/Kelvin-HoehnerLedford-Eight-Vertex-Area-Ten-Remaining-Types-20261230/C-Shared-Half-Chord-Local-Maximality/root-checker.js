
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

function sqrtI(a){let l=Math.max(0,a[0]),h=Math.max(0,a[1]);let lo=Math.sqrt(l),hi=Math.sqrt(h);while(sq(I(lo))[1]>l&&lo>0)lo=dn(lo);while(sq(I(hi))[0]<h)hi=up(hi);return[Math.max(0,lo),hi]}
let AD=false;const ZV=()=>[I(0),I(0)];const ZH=()=>[I(0),I(0),I(0)];
function C(v){return {v,d:AD?ZV():null,h:AD?ZH():null}}
function V(v,k){let a=C(v);if(a.d)a.d[k]=one;return a}
function A(a,b){return {v:add(a.v,b.v),d:a.d&&b.d?a.d.map((x,i)=>add(x,b.d[i])):null,h:a.h&&b.h?a.h.map((x,i)=>add(x,b.h[i])):null}}
function N(a){return {v:neg(a.v),d:a.d?a.d.map(neg):null,h:a.h?a.h.map(neg):null}}
function B(a,b){return A(a,N(b))}
const pairs=[[0,0],[0,1],[1,1]];
function M(a,b){let d=a.d&&b.d?a.d.map((x,i)=>add(mul(x,b.v),mul(a.v,b.d[i]))):null;return {v:mul(a.v,b.v),d,h:a.h&&b.h&&d?pairs.map(([i,j],k)=>add(add(mul(a.h[k],b.v),mul(a.v,b.h[k])),add(mul(a.d[i],b.d[j]),mul(a.d[j],b.d[i])))):null}}
function chain(a,v,d1,d2){return {v,d:a.d?a.d.map(x=>mul(d1,x)):null,h:a.h?pairs.map(([i,j],k)=>add(mul(d1,a.h[k]),mul(d2,mul(a.d[i],a.d[j])))):null}}
function inv(a){let v=div(one,a.v),d1=neg(sq(v)),d2=mul(two,mul(sq(v),v));return chain(a,v,d1,d2)}
function D(a,b){return M(a,inv(b))}
function Q(a){return chain(a,sq(a.v),mul(two,a.v),two)}
function SQ(a){let v=sqrtI(a.v);if(v[0]===0)return {v,d:null,h:null};return chain(a,v,div(one,mul(two,v)),neg(div(one,mul(I(4),mul(sq(v),v)))))}
const cc=x=>C(I(x)),ct=()=>cc(1);
function score(X,ad=false){
 AD=ad;let x=V(X[0],0),y=V(X[1],1);let xx=Q(x),yy=Q(y),v=D(B(ct(),xx),A(ct(),xx)),s=D(M(cc(2),x),A(ct(),xx)),u=D(B(ct(),yy),A(ct(),yy)),r=D(M(cc(2),y),A(ct(),yy));
 let f=M(Q(s),A(B(ct(),M(cc(2),M(u,v))),Q(v))); // stable near boundaries
 let g=A(A(M(Q(r),Q(A(u,v))),Q(B(M(r,B(u,v)),M(cc(2),M(s,u))))),M(Q(r),Q(B(r,s))));
 return A(SQ(f),SQ(g))
}
const BOX=[[5/16,23/64],[23/32,25/32]], T=R(812223,400000)[0]; 
function inside(X){return X.every((v,i)=>v[0]>=BOX[i][0]&&v[1]<=BOX[i][1])}
function split(X,j){let m=(X[j][0]+X[j][1])/2;if(m===X[j][0]||m===X[j][1])throw Error("no split");let a=X.map(v=>v.slice()),b=X.map(v=>v.slice());a[j][1]=m;b[j][0]=m;return[a,b]}
function centered(X,r,p,mid){if(!r.d)return r.v[1];let u=p.v[1];for(let i=0;i<2;i++)u=up(u+mul(r.d[i],sub(X[i],I(mid[i])))[1]);return Math.min(u,r.v[1])}
function outer(){let st=[[[0,1],[0,1]]],nodes=0,cut=0,local=0,accept=0,high=-Infinity;
while(st.length){let X=st.pop();++nodes;if(nodes>2000000)return{fail:"budget",nodes};if(X[0][0]>X[1][1]){cut++;continue}if(inside(X)){local++;continue}
let r=score(X);if(r.v[1]<T){accept++;high=Math.max(high,r.v[1]);continue}
let mid=X.map(v=>(v[0]+v[1])/2),d=score(X,true),p=score(mid.map(I));let z=centered(X,d,p,mid);if(z<T){accept++;high=Math.max(high,z);continue}
let w=X.map((v,i)=>(v[1]-v[0])*(d.d?Math.max(.001,Math.abs(d.d[i][0]),Math.abs(d.d[i][1])):1)),j=w[0]>w[1]?0:1;
if(X.every(v=>v[1]-v[0]<1e-10))return{fail:"unresolved",X,z,nodes};
st.push(...split(X,j));}
return{nodes,cut,local,accept,high,T}}
function local(){let st=[BOX],nodes=0,accept=0,low=Infinity,highest=-Infinity,trace=0;while(st.length){let X=st.pop();++nodes;let a=score(X,true);if(a.h){let [aa,ab,bb]=a.h,det=sub(mul(aa,bb),sq(ab));if(aa[1]<0&&det[0]>0){accept++;low=Math.min(low,det[0]);highest=Math.max(highest,aa[1]);trace=Math.max(trace,-add(aa,bb)[0]);continue}}
if(nodes>2000000||X.every(v=>v[1]-v[0]<1e-10))return{fail:"unresolved",nodes,X,h:a.h};st.push(...split(X,X[0][1]-X[0][0]>X[1][1]-X[1][0]?0:1))}
return {nodes,accept,lowerDet:low,upperHxx:highest,trace}}
console.log(JSON.stringify({outer:outer(),local:local()}));

const QX=[R(33300857386,1e11),R(74866569232,1e11)],QF=score(QX,true);
let upper=QF.v;for(let j=0;j<2;j++)upper=add(upper,mul(QF.d[j],sub(BOX[j],QX[j])));
console.log(JSON.stringify({rationalPoint:QX,grad:QF.d,areaLower:mul(I(4),QF.v)[0],areaUpper:mul(I(4),upper)[1]}));

let small=QX.map(a=>add(a,[-2e-8,2e-8])),hh=score(small,true).h,det=sub(mul(hh[0],hh[2]),sq(hh[1])),tr=neg(add(hh[0],hh[2]));console.log(JSON.stringify({small,hh,det,tr}))
