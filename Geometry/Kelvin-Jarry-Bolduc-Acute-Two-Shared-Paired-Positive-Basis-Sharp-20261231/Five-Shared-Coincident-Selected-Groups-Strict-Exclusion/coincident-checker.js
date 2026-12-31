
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


const r=5, beta=R(15001,1000), rr=I(r), rrminus=I((r-1)**2);
function bounds(sizes,lo,hi){
 let m=sizes.length,Rr=[lo[m],hi[m]],hs=lo.slice(0,m).map((x,i)=>[x,hi[i]]);
 for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)if(sizes[i]===sizes[j]){
    if(hs[i][0]>hs[j][1])return 1;
    hs[j][0]=maxi(hs[j][0],hs[i][0]);hs[i][1]=min(hs[i][1],hs[j][1]);
 }
 if(hs.some(x=>x[0]>=D))return 2;
 let P=sum(hs),tau=minI(one,inv(P)),off=sub(one,mul(two,tau));
 let ms=[],rg=[],slopes=[],tang=[],phis=[],basepieces=[];
 for(let i=0;i<m;i++){
   const h=hs[i],g=sizes[i];
   let TT=lower(div(lower(h),sub(one,lower(h)))),CC=lower(div(sq(TT),Rr));
   if(CC[0]>=D)return 2;
   let mp=pos(TT,CC),mm=div(mul(two,lower(h)),sub(I(g),mul(two,lower(h))));
   if(mm)mp=maxI(mp,lower(mm));ms.push(mp);
   basepieces.push(div(I(g*g),h));
   if(g>1){
      let B0=lower(div(sub(one,mul(upper(tau),lower(h))),sq(sub(one,lower(h)))));
      let rg0=sub(div(B0,sub(one,CC)),one);
      rg.push(rg0);phis.push(rg0);tang.push(rg0);slopes.push(div(tau,h));
   }else{
      let K=sq(div(h,sub(one,h))),B=div(sub(one,mul(tau,h)),sq(sub(one,h))),D0=div(tau,h);
      if(K[1]>=D||!B||!D0)return 0;
      let dd=sub(D0,div(mul(B,K),sq(sub(one,K))));let at=sub(div(B,sub(one,K)),one);
      let general=sum([mul(D0,sub(K,one)),sub(B,one),mul(two,sqrtI(mul(mul(D0,B),K)))]);
      phis.push(dd[0]>=0?at:general);slopes.push(dd);tang.push(at);
   }
 }
 if(sum([Rr,...ms])[0]>=beta[1])return 3;
 let base=add(mul(tau,sum(basepieces)),mul(off,Rr));
 let tri=sum([base,...phis]);if(tri[0]>=beta[1])return 4;
 let ds=slopes.reduce(minI);if(ds[0]>=0){
   let den=sub(rr,div(rr,upper(Rr)));if(den[1]<=0)return 2;
   let Tr=maxI(rr,add(div(lower(Rr),rr),div(rrminus,upper(den))));
   let tr=sum([base,...tang,mul(ds,sub(Tr,rr))]);if(tr[0]>=beta[1])return 5;
 }
 return 0;
}
function run(sizes,cap=3000000){let m=sizes.length,n=0,counts=Array(6).fill(0),depth=0,l=sizes.map(g=>R(g,17)[0]).concat([D]),h=sizes.map(g=>min(D,R(15*g,32)[1])).concat([beta[1]]),stack=[[l,h,0]];
 while(stack.length){let [lo,hi,d]=stack.pop();n++;depth=Math.max(depth,d);let ok=bounds(sizes,lo,hi);if(ok){counts[ok]++;continue}
 if(n%100000===0)console.log(JSON.stringify({sizes,n,counts,depth,pending:stack.length}));
 if(n>=cap||d>=100){console.log(JSON.stringify({sizes,n,counts,depth,lo:lo.map(x=>x/D),hi:hi.map(x=>x/D),status:"UNRESOLVED",fallbacks}));return false}
 let j=0;for(let i=1;i<=m;i++)if((hi[i]-lo[i])*(i===m?.08:1)>(hi[j]-lo[j])*(j===m?.08:1))j=i;let mid=Math.floor((lo[j]+hi[j])/2);if(mid<=lo[j]||mid>=hi[j]){console.log(JSON.stringify({sizes,n,counts,depth,lo,hi,status:"UNRESOLVED_RESOLUTION",fallbacks}));return false}let v=hi.slice(),w=lo.slice();v[j]=mid;w[j]=mid;stack.push([w,hi,d+1],[lo,v,d+1])}
 let leaves=counts.reduce((s,x)=>s+x,0);if(n!==2*leaves-1)throw Error("tree");console.log(JSON.stringify({sizes,n,counts,depth,leaves,status:"PASS",fallbacks}));return true}
const parts=[[4,1],[3,2],[3,1,1],[2,2,1],[2,1,1,1]];
for(let idx of (process.argv.length>2?process.argv.slice(2).map(Number):[0,1,2,3,4]))run(parts[idx]);
