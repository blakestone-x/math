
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

const vecsub=(a,b)=>a.map((x,i)=>sub(x,b[i])),dot=(a,b)=>a.map((x,i)=>mul(x,b[i])).reduce(add,I(0)),cross=(a,b)=>[sub(mul(a[1],b[2]),mul(a[2],b[1])),sub(mul(a[2],b[0]),mul(a[0],b[2])),sub(mul(a[0],b[1]),mul(a[1],b[0]))],norm=a=>sqrtI(a.map(sq).reduce(add,I(0)));
function metrics(X){
 let [x,y]=X,xx=sq(x),yy=sq(y),v=div(sub(one,xx),add(one,xx)),s=div(mul(two,x),add(one,xx)),u=div(sub(one,yy),add(one,yy)),r=div(mul(two,y),add(one,yy)),z=I(0);
 let P=[[r,z,neg(u)],[s,z,v],[neg(s),z,v],[neg(r),z,neg(u)],[z,neg(r),u],[z,neg(s),neg(v)],[z,s,neg(v)],[z,r,u]];
 function face(F){let p=F.map(i=>P[i]),n=cross(vecsub(p[1],p[0]),vecsub(p[2],p[0])),nn=norm(n),h=div(dot(n,p[0]),nn);if(h[1]<=0)h=neg(h);
 let E=[];for(let j=0;j<3;j++){let [k,l]=[0,1,2].filter(i=>i!==j),a=vecsub(p[k],p[j]),b=vecsub(p[l],p[j]),den=mul(norm(a),norm(b));let S=div(dot(a,b),den),C=div(nn,den),dd=add(mul(sq(h),sq(C)),sq(S));E.push({ph:neg(div(mul(S,C),dd)),pt:div(h,dd),ch:neg(mul(two,mul(h,sq(C)))),ct:neg(mul(two,mul(sub(one,sq(h)),mul(S,C)))),S,C,h});}return E}
 let a=face([1,2,4]),b=face([0,1,4]),CI=a[0],II=a[2],CM=b[0],OO=b[1],SM=b[2];
 let J=[[add(II.ph,CI.ph),add(SM.ph,CM.ph),neg(CM.pt)],[CI.ph,add(add(mul(two,OO.ph),SM.ph),CM.ph),sub(mul(two,OO.pt),CM.pt)],[CI.ch,neg(CM.ch),CM.ct]];
 let det=dot(J[0],cross(J[1],J[2]));return det
}
let st=[[[5/16,23/64],[23/32,25/32]]],nodes=0,accept=0,lowest=Infinity;
while(st.length){let X=st.pop();++nodes;let d=metrics(X);if(d[0]>0){accept++;lowest=Math.min(lowest,d[0]);continue}if(nodes>100000)throw Error("budget");let j=X[0][1]-X[0][0]>X[1][1]-X[1][0]?0:1,m=(X[j][0]+X[j][1])/2,a=X.map(x=>x.slice()),b=X.map(x=>x.slice());a[j][1]=m;b[j][0]=m;st.push(a,b)}
console.log(JSON.stringify({nodes,accept,lowest}));
