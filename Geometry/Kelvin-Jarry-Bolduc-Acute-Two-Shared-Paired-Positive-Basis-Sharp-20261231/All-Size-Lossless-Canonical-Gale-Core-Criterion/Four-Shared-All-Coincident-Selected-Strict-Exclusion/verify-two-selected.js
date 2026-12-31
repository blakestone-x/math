
"use strict";
const D=2**20, safe=x=>{if(!Number.isSafeInteger(x))throw Error("unsafe endpoint "+x);return x};
function flB(a,b){let q=a/b;if(a<0n&&a%b)q--;return q}
let fallbacks=0;
function prodFloor(a,b,d){safe(a);safe(b);safe(d);if(d<=0)throw Error("den");let c=a*b;if(Number.isSafeInteger(c)){let q=Math.floor(c/d);for(let r of [q,q-1,q+1])if(Number.isSafeInteger(r*d)&&Number.isSafeInteger((r+1)*d)&&r*d<=c&&(r+1)*d>c)return safe(r);}fallbacks++;return safe(Number(flB(BigInt(a)*BigInt(b),BigInt(d))))}
const prodCeil=(a,b,d)=>-prodFloor(-a,b,d), min=(...a)=>Math.min(...a), maxi=(...a)=>Math.max(...a);
const I=(a,b=a)=>[safe(a*D),safe(b*D)], R=(a,b=1)=>[prodFloor(a,D,b),prodCeil(a,D,b)];
const add=(a,b)=>[safe(a[0]+b[0]),safe(a[1]+b[1])], neg=a=>[-a[1],-a[0]], sub=(a,b)=>add(a,neg(b));
function mul(a,b){let l=[prodFloor(a[0],b[0],D),prodFloor(a[0],b[1],D),prodFloor(a[1],b[0],D),prodFloor(a[1],b[1],D)],h=[prodCeil(a[0],b[0],D),prodCeil(a[0],b[1],D),prodCeil(a[1],b[0],D),prodCeil(a[1],b[1],D)];return [min(...l),maxi(...h)]}
function sq(a){return [a[0]<=0&&a[1]>=0?0:min(prodFloor(a[0],a[0],D),prodFloor(a[1],a[1],D)),maxi(prodCeil(a[0],a[0],D),prodCeil(a[1],a[1],D))]}
function div(a,b){if(b[0]<=0)return null;let p=[prodFloor(a[0],D,b[0]),prodFloor(a[0],D,b[1]),prodFloor(a[1],D,b[0]),prodFloor(a[1],D,b[1])],q=[prodCeil(a[0],D,b[0]),prodCeil(a[0],D,b[1]),prodCeil(a[1],D,b[0]),prodCeil(a[1],D,b[1])];return [min(...p),maxi(...q)]}
const one=I(1),two=I(2),zero=I(0),nine=R(12001,1000),inv=a=>div(one,a),sum=a=>a.reduce(add,zero);
function maxI(a,b){return [maxi(a[0],b[0]),maxi(a[1],b[1])]}
function minI(a,b){return [min(a[0],b[0]),min(a[1],b[1])]}
function clamp(a,l,h){let v=[maxi(a[0],l[0]),min(a[1],h[1])];return v[0]<=v[1]?v:null}
function lower(a){return [a[0],a[0]]}function upper(a){return [a[1],a[1]]}

const pos=(T,C)=>{let den=sub(one,C);return den[0]<=0?null:sub(div(sq(add(one,T)),den),one)};

function rtFloor(a){
 safe(a);if(a<0)throw Error("sqrt");let n=a*D;
 if(Number.isSafeInteger(n)){let q=Math.floor(Math.sqrt(n));for(let r of [q,q-1,q+1])if(r>=0&&Number.isSafeInteger(r*r)&&Number.isSafeInteger((r+1)*(r+1))&&r*r<=n&&(r+1)*(r+1)>n)return r;}
 let m=BigInt(a)*BigInt(D);if(m===0n)return 0;let v=1n<<BigInt(Math.ceil(m.toString(2).length/2));while(true){let w=(v+m/v)>>1n;if(w>=v)break;v=w}return safe(Number(v));
}
function sqrtI(a){if(a[0]<0)throw Error("sqrt");return [rtFloor(a[0]),safe(rtFloor(a[1])+1)]}
function Tbound(U,R,Aj,qj){
 if(U[0]<=0)return 0;
 if(Aj){let sqx=div(add(one,U),add(one,div(mul(add(one,U),qj),sq(add(one,Aj)))));return maxi(0,sub(sqrtI(sqx),one)[1]);}
 let den=add(one,sqrtI(add(one,mul(U,add(one,div(add(one,U),R))))));return div(U,den)[1];
}

const four=I(4),nine2=I(9);
function bounds(lo,hi,parts){
 let A=[0,1,2,3].map(i=>[lo[i],hi[i]]),Rr=[lo[4],hi[4]];
 for(const g of parts)for(let j=1;j<g.length;j++){let i=g[j-1],k=g[j];if(A[i][0]>A[k][1])return 1;A[k][0]=maxi(A[k][0],A[i][0]);A[i][1]=min(A[i][1],A[k][1]);}
 for(let j=1;j<parts.length;j++)if(parts[j].length===parts[j-1].length&&A[parts[j-1][0]][0]>A[parts[j][0]][1])return 1;
 let pp=A.map(x=>inv(add(one,x))),P=sum(pp),t=minI(one,inv(P)),mu=sub(one,t),off=sub(one,mul(two,t)),hh=parts.map(g=>sum(g.map(i=>pp[i])));
 if(hh.some(h=>h[0]>=D))return 2;
 let TT=hh.map(h=>lower(div(lower(h),sub(one,lower(h))))),CC=TT.map(T=>div(sq(T),Rr));if(CC.some(x=>x[0]>=D))return 2;
 let m0=A.map(a=>div(two,sub(a,one))),mm=parts.map((g,j)=>maxI(g.map(i=>m0[i]).reduce(maxI),pos(lower(TT[j]),lower(CC[j]))));
 if(add(Rr,sum(mm))[0]>=nine[1])return 3;
 let base=add(mul(t,sum(A.map(x=>add(one,x)))),mul(off,Rr));
 let qq=A.map(()=>lower(inv(upper(nine)))),rr,cl;
 function update(){
 cl=parts.map((g,j)=>{let v=lower(CC[j]);for(let i of g){let aa=div(add(one,lower(TT[j])),upper(add(one,A[i])));v=maxI(v,lower(mul(qq[i],sq(aa))))}return v});
 if(cl.some(c=>c[0]>=D))return 2;
 mm=parts.map((g,j)=>maxI(g.map(i=>m0[i]).reduce(maxI),pos(lower(TT[j]),cl[j])));
 if(add(Rr,sum(mm))[0]>=nine[1])return 3;
 rr=parts.map((g,j)=>{let den=mul(upper(sub(one,mul(lower(t),lower(hh[j])))),sub(one,cl[j]));return den[0]<=0?null:sub(div(sq(add(one,mul(lower(mu),TT[j]))),den),one)});
 if(rr.some(x=>x===null))return -1;return 0;
 }
 for(let it=0;it<5;it++){let f=update();if(f>0)return f;if(f<0)return 0;let W=sub(nine,add(base,sum(rr)));if(W[1]<=0)return 4;qq=qq.map((q,i)=>maxI(q,lower(inv(add(one,div(upper(W),lower(mul(t,add(one,A[i])))))))));}
 let f=update();if(f>0)return f;if(f<0)return 0;
 let den=sub(four,div(four,upper(Rr)));if(den[1]<=0)return 2;
 let Tr=maxI(four,add(div(lower(Rr),four),div(nine2,upper(den))));
 let tri=sum([base,sum(rr),mul(mul(t,add(one,A.reduce(minI))),sub(Tr,four))]);if(tri[0]>=nine[1])return 4;
 let total=sum(mm.map(lower)),Tmax=0;
 for(let j=0;j<=parts.length;j++){let others=j<parts.length?sub(total,lower(mm[j])):total;let U=upper(sub(nine,add(lower(Rr),others)));let Tb=Tbound(U,upper(Rr),null,null);if(j<parts.length)for(const i of parts[j])Tb=min(Tb,Tbound(U,upper(Rr),upper(A[i]),qq[i]));Tmax=maxi(Tmax,Tb)}
 if(Tmax===0)return 2;let L=inv([Tmax,Tmax]),diag=add(mul(L,Rr),sum(TT.map((T,j)=>div(add(cl[j],mul(L,sq(T))),sub(one,cl[j])))));if(diag[0]>=nine[1])return 5;return 0;
}
function run(parts,cap=2000000){let n=0,counts=Array(6).fill(0),depth=0,l=[...Array(4).fill(R(7,6)[0]),D],h=Array(5).fill(nine[1]),stack=[[l,h,0]];while(stack.length){let [lo,hi,d]=stack.pop();n++;depth=Math.max(depth,d);let ok=bounds(lo,hi,parts);if(ok){counts[ok]++;continue}if(n>=cap||d>=120){console.log(JSON.stringify({parts,n,counts,depth,lo:lo.map(x=>x/D),hi:hi.map(x=>x/D),pending:stack.length,status:"UNRESOLVED",fallbacks}));return}let j=0;for(let i=1;i<5;i++)if(hi[i]-lo[i]>hi[j]-lo[j])j=i;let m=Math.floor((lo[j]+hi[j])/2);if(m<=lo[j]||m>=hi[j])throw Error("no progress");let v=hi.slice(),w=lo.slice();v[j]=m;w[j]=m;stack.push([w,hi,d+1],[lo,v,d+1])}let leaves=counts.reduce((s,x)=>s+x,0);if(n!==2*leaves-1)throw Error("tree");console.log(JSON.stringify({parts,n,counts,depth,leaves,status:"PASS",fallbacks}))}
run([[0,1,2],[3]]);run([[0,1],[2,3]]);
