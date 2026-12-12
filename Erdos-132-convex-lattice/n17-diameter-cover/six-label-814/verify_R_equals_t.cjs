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
function test(B,T){
 const lam=[B,T], xx=sq(lam), a2=sub(Z(4),xx), el3=mul(lam,sub(xx,Z(3))), P=mul(xx,a2);
 let rt=sroot(add(sq(el3),mul(Z(4),sub(P,one))));if(!rt)return [true,'disc'];
 let ratio=inter(mul(half,sub(rt,el3)),[W/256,W]);if(!nonempty(ratio))return [true,'ratio'];
 let sp=sroot(a2);if(!sp)return [true,'angle'];
 let x=divQ(sp,add(mul(two,ratio),lam)), y=divQ(mul(ratio,sp),add(two,mul(ratio,lam)));
 let z=cis(x), w=cis(y), A=[[one,zero],[zero,zero],z],st=z
 for(let i=0;i<3;i++){st=n(complex(st,[w,z][i%2]));A.push(cadd(A[A.length-1],st))}
 let pal=[one,delta(A[0],A[2]),delta(A[1],A[3]),delta(A[0],A[3]),delta(A[1],A[5]),delta(A[0],A[5])]
 if(pal.some(g=>g[0]>W)||[1,2,4,5].some(i=>pal[i][0]>pal[3][1]&&!hit(pal[i],one)))return [true,'order'];
 if(Math.min(pal[1][0],pal[5][0])>35*35*pal[4][1])return [true,'two-small'];
 let minOld=Math.min(...pal.map(v=>v[0])),min=Math.floor(minOld/9),C=[],tooMany=false;
 function scaleOK(U){
 let v=[...pal,U];let l=v.map(w=>w[0]).sort((a,b)=>a-b),h=v.map(w=>w[1]).sort((a,b)=>a-b);
 return [[1,3],[2,5],[3,7],[4,9],[5,12],[6,13]].every(([k,g])=>l[k]<=g*g*h[k-1])
 }
 if(!scaleOK([min,W]))return [true,'scale'];
 function save(pt,old=[],eq=[]){
  pt=pt.map(t=>inter(t,[-W,W]));if(pt.some(t=>!nonempty(t)))return;
  let U=[min,W],ds=[];for(let j=0;j<6;j++){
   let d=inter(delta(pt,A[j]),[min,W]);if(!nonempty(d))return;ds[j]=d;
   if(!pal.some(l=>hit(d,l))||eq.includes(j)){U=inter(U,d);if(!nonempty(U))return}
  }
  for(let [j,v] of old)if(!hit(ds[j],v))return;
  if(!scaleOK(U))return;C.push([pt,U]);if(C.length>160)tooMany=true
 }
 function solve(rows,eq){
  let [i,j,k]=rows,ac=cm(A[j],A[i]),ad=cm(A[k],A[i])
  let det=mul(two,sub(mul(ac[0],ad[1]),mul(ac[1],ad[0])));if(hit(det,zero))return false;
  let p=delta(A[i],A[1]),q=delta(A[j],A[1]),r=delta(A[k],A[1]);
  function pick(a,b,c){
   let U=add(sub(a,b),sub(q,p)),V=add(sub(a,c),sub(r,p))
   let X=divQ(sub(mul(U,ad[1]),mul(V,ac[1])),det),Y=divQ(sub(mul(ac[0],V),mul(ad[0],U)),det);
   save([X,Y],eq?[]:[[i,a],[j,b],[k,c]],eq?rows:[])
  }
  if(eq)pick(zero,zero,zero);else for(let a of pal)for(let b of pal)for(let c of pal){pick(a,b,c);if(tooMany)return true}
  return true
 }
 for(let row of cover){if(!solve(row,false))return [false,'det'];if(tooMany)return [false,'count']}
 let O=[divQ(y,add(x,y)),divQ(mul(x,y),add(x,y))]
 for(let row of all){
  if(row.every(i=>i%2===row[0]%2))save(O,[],row);
  else if(!solve(row,true))return [false,'det'];
  if(tooMany)return [false,'count']
 }
 if(C.length<7)return [true,'points']
 let E=C.map(([a,A],i)=>C.map(([b,B],j)=>{if(j<=i||!hit(A,B))return false;let d=delta(a,b);return d[1]>=min&&(d[1]>W||pal.some(v=>hit(d,v))||nonempty(inter(inter(A,B),d)))}))
 function go(k,Can){if(k===7)return true;for(let i=0;k+Can.length-i>=7;i++)if(go(k+1,Can.slice(i+1).filter(j=>E[Can[i]][j])))return true;return false}
 return go(0,C.map((_,i)=>i))?[false,'clique']:[true,'graph']
}
function run(lo,hi,depth){
 let cnt=0,left=0,types={},examples=[],max=0
 function rec(l,r,j){cnt++;let [ok,k]=test(l,r);types[k]=(types[k]||0)+1;if(ok)return;max=Math.max(max,j);if(j===depth){left++;if(examples.length<8)examples.push([l/W,r/W,k]);return}let m=(l+r)/2;if(!Number.isInteger(m))throw Error('grid');rec(l,m,j+1);rec(m,r,j+1)}
 for(let i=lo;i<hi;i++)rec(i*W/32,(i+1)*W/32,0)
 return {cnt,left,types,max,examples}
}

for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
 if(!cover.some(row=>!row.includes(i)&&!row.includes(j)))throw Error("cover misses omitted pair");
}
let total=0,remaining=0;
for(let i=57;i<62;i++){let ans=run(i,i+1,22);total+=ans.cnt;remaining+=ans.left;console.log(i,JSON.stringify(ans))}
if(remaining||total!==22349)throw Error("unexpected replay");
console.log('total intervals',total,'unresolved',remaining);
