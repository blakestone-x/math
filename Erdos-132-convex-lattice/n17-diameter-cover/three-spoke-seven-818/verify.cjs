// Exact outward dyadic interval arithmetic with integer endpoints.
'use strict';
const W=2**30, MAX=2**53-1;
function ck(a){if(!Number.isSafeInteger(a))throw Error("unsafe integer");return a}
function Z(x){return [ck(x*W),ck(x*W)]}
function add(a,b){return [ck(a[0]+b[0]),ck(a[1]+b[1])]}
function sub(a,b){return [ck(a[0]-b[1]),ck(a[1]-b[0])]}
function neg(a){return [-a[1],-a[0]]}
function pad(x){if(!Number.isFinite(x)||Math.abs(x)>=2**42)throw Error("round bound");return x}
function mul(a,b){let v=[a[0]*b[0]/W,a[0]*b[1]/W,a[1]*b[0]/W,a[1]*b[1]/W];return [Math.floor(pad(Math.min(...v)))-1,Math.ceil(pad(Math.max(...v)))+1]}
function div(a,b){return divQ(a,b)}
function sq(a){let l=a[0],r=a[1],mn=l<=0&&0<=r?0:Math.min(l*l,r*r)/W;return [Math.max(0,Math.floor(pad(mn))-1),Math.ceil(pad(Math.max(l*l,r*r)/W))+1]}
function hit(a,b){return a[0]<=b[1]&&b[0]<=a[1]}
const zero=Z(0),one=Z(1),two=Z(2),half=Z(0.5);
function delta(A,B){return add(sq(sub(A[0],B[0])),sq(sub(A[1],B[1])))}
function cis(t){let f=sq(t),b=add(one,f);return [div(sub(one,f),b),div(mul(two,t),b)]}
function complex(a,b){return [sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))]}
function n(a){return [neg(a[0]),neg(a[1])]}
function cadd(a,b){return [add(a[0],b[0]),add(a[1],b[1])]}

function inter(a,b){return [Math.max(a[0],b[0]),Math.min(a[1],b[1])]}
function nonempty(a){return a[0]<=a[1]}
function divQ(a,b){if(b[1]<0)return divQ(neg(a),neg(b));if(b[0]<=0)throw Error("zero D");let v=[a[0]/b[0]*W,a[0]/b[1]*W,a[1]/b[0]*W,a[1]/b[1]*W];return [Math.floor(pad(Math.min(...v)))-1,Math.ceil(pad(Math.max(...v)))+1]}
function cm(a,b){return [sub(a[0],b[0]),sub(a[1],b[1])]}
const cover=[[0,1,2],[0,1,3],[0,4,5],[1,4,5],[2,3,4],[2,3,5]]
const all=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)for(let k=j+1;k<6;k++)all.push([i,j,k]);
function isqrt(n){if(n<0n)throw Error('negative sqrt');if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));for(;;){let y=(x+n/x)>>1n;if(y>=x)return x;x=y}}
function sroot(b){if(b[1]<0)return null;return [Number(isqrt(BigInt(Math.max(0,b[0]))*BigInt(W))),1+Number(isqrt(BigInt(b[1])*BigInt(W)))]}
const cross=(v,w)=>sub(mul(v[0],w[1]),mul(v[1],w[0]));
function check(A0,A1,B0,B1) {
 let a=[A0,A1],b=[B0,B1];if(a[0]>=W||b[1]<=W/256||a[1]<=W/32||b[0]>=a[1]||a[0]>10*b[1])return [true,'domain'];
 let g=add(a,b),g2=sq(g);if(g[0]>W||mul(g2,sub(Z(4),g2))[0]>2*W)return [true,'cap rank'];
 let k2=sub(Z(4),g2),k=sroot(k2);if(!k)return [true,'domain'];
 let A=sq(a),B=sq(b),t=sub(one,mul(a,b)),C=sub(one,mul(k2,mul(a,b))),G=mul(A,k2),H=mul(B,k2);
 if(G[0]>C[1]||H[0]>C[1])return [true,'cap rank'];
 let rad=[A,B,G,H,C,t],pal=[...rad,one],min=B[0];
 let sl=pal.map(v=>v[0]).sort((a,b)=>a-b),sh=pal.map(v=>v[1]).sort((a,b)=>a-b);
 if([3,5,7,9,12,13].some((v,i)=>sl[i+1]>v*v*sh[i]))return [true,'scale'];
 let left=[mul(half,mul(a,g)),mul(half,mul(a,k))],right=[sub(one,mul(half,mul(b,g))),mul(half,mul(b,k))];
 const lminus=[left[0],neg(left[1])],rminus=[right[0],neg(right[1])];
 let pts=[],bank=[];
 for(let L of rad)for(let R of rad) {
  const x=mul(half,add(one,sub(L,R)));const y=sroot(sub(L,sq(x)));if(!y)continue;
  for(let s of [y,neg(y)]){
   let z=[x,s],ds=[left,right,lminus,rminus].map(Q=>delta(Q,z));if(ds.some(d=>d[1]<min||!pal.some(g=>hit(d,g))))continue;
   pts.push(z);
   // Four upper cap points and the two end sites determine lengths <= C.
   if(ds[0][0]<=C[1]&&ds[1][0]<=C[1]&&cross(cm(right,left),cm(z,left))[1]>0)bank.push(z);
  }
 }
 if(pts.length<11)return [true,'site count'];if(bank.length<4)return [true,'cap count'];
 function clique(S,k,upper){
  let E=S.map((p,i)=>S.map((q,j)=>{if(i>=j)return false;let d=delta(p,q);return d[1]>=min&&(!upper||d[0]<=C[1])&&((!upper&&d[1]>W)||pal.some(v=>hit(d,v)))}));
  function go(h,ls){if(!h)return true;for(let j=0;j<=ls.length-h;j++)if(go(h-1,ls.slice(j+1).filter(z=>E[ls[j]][z])))return true;return false}
  return go(k,S.map((_,i)=>i))
 }
 if(!clique(bank,4,true))return [true,'cap clique'];
 if(!clique(pts,11,false))return [true,'all clique'];
 return [false,'pending']
}
function run(start,stop,maxdepth){
 let total=0,unc=0,hist={},max=0,ex=[];
 function rec(al,ah,bl,bh,dep){
  total++;let [ok,k]=check(al,ah,bl,bh);hist[k]=(hist[k]||0)+1;
  if(ok)return;
  max=Math.max(max,dep);if(dep>=maxdepth){unc++;if(ex.length<6)ex.push([al/W,ah/W,bl/W,bh/W]);return}
  let u=(al+ah)/2,v=(bl+bh)/2;
  if((ah-al)>=(bh-bl)){rec(al,u,bl,bh,dep+1);rec(u,ah,bl,bh,dep+1)}else{rec(al,ah,bl,v,dep+1);rec(al,ah,v,bh,dep+1)}
 }
 for(let i=start;i<stop;i++)for(let j=0;j<=i;j++)rec(i*W/32,(i+1)*W/32,j*W/32,(j+1)*W/32,0);
 return {total,unc,max,hist,ex}
}
let total=0,unc=0;
for(let i=0;i<25;i++){let T=run(i,i+1,17);console.log(i,JSON.stringify(T));total+=T.total;unc+=T.unc}
if(total!==941||unc!==0)throw Error('unexpected cover result');console.log({total,unc});
