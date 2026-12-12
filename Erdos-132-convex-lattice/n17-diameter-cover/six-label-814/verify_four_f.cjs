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
function shape(X,Y){
 let x=X,y=Y;let z=cis(x),w=cis(y), A=[[one,zero],[zero,zero],z],st=z
 for(let i=0;i<3;i++){st=n(complex(st,[w,z][i%2]));A.push(cadd(A[A.length-1],st))}
 let pal=[one,delta(A[0],A[2]),delta(A[1],A[3]),delta(A[0],A[3]),delta(A[0],A[4]),delta(A[1],A[5])]
 if(y[0]>x[1]||pal.some(g=>g[0]>W)||[1,2,4,5].some(i=>pal[i][0]>pal[3][1]&&!hit(pal[i],one)))return [true,'order'];
 let minOld=Math.min(...pal.map(v=>v[0])),min=Math.floor(minOld/9),C=[],tooMany=false;
 function scaleOK(U){
 let v=[...pal,U];let l=v.map(w=>w[0]).sort((a,b)=>a-b),h=v.map(w=>w[1]).sort((a,b)=>a-b);
 let g=[3,5,7,9,12,13];for(let i=0;i<6;i++){let M=1;for(let j=i+1;j<=6;j++){M*=g[j-1]; // Suppress tests whose exact integer multiplier might overflow; never reject on such a comparison.
 let H=M*M*h[i];if(Number.isSafeInteger(H)&&l[j]>H)return false}}
 return true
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
function test(B,T,idx){
 if(T<=W/1024||B>=W/2)return [true,'endpoint'];
 let l=[Math.max(B,W/1024),Math.min(T,W/2)],ch=cis(l),ct=ch[0],st=ch[1],lam=mul(two,ct),F=mul(lam,sub(sq(lam),one));
 let eta=idx>=2?sq(lam):one, eps=idx%2?-1:1;
 let A=sub(mul(two,mul(eta,ct)),mul(two,F)),BB=mul(Z(-2*eps),mul(eta,st)),C0=sub(sub(mul(two,eta),one),mul(two,mul(F,ct)));
 let a=add(A,C0),b=mul(Z(-2),BB),c=sub(C0,A),size=T-B;
 function go(K,K1){
  let q=[K,K1],res=add(mul(add(mul(a,q),b),q),c);if(!hit(res,zero))return [true,'curve'];
  if(K1-K>size){let m=Math.floor((K1+K)/2),r=go(K,m);if(!r[0])return r;return go(m,K1)}
  let x=divQ(add(l,q),sub(one,mul(l,q))),y=divQ(sub(l,q),add(one,mul(l,q)));
  y=inter(y,[0,W]);if(!nonempty(y)||x[0]>W*3/5)return [true,'domain'];
  return shape(x,y)
 }
 return go(0,l[1])
}
function run(lo,hi,depth,idx){
 let cnt=0,left=0,types={},examples=[],max=0
 function rec(l,r,j){cnt++;let [ok,k]=test(l,r,idx);types[k]=(types[k]||0)+1;if(ok)return;max=Math.max(max,j);if(j===depth){left++;if(examples.length<8)examples.push([l/W,r/W,k]);return}let m=(l+r)/2;if(!Number.isInteger(m))throw Error('grid');rec(l,m,j+1);rec(m,r,j+1)}
 for(let i=lo;i<hi;i++)rec(i*W/32,(i+1)*W/32,0)
 return {cnt,left,types,max,examples}
}

for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(!cover.some(r=>!r.includes(i)&&!r.includes(j)))throw Error("cover");
for(let k=0;k<4;k++){
 let total=0,left=0,deep=0;for(let j=0;j<16;j++){let a=run(j,j+1,16,k);total+=a.cnt;left+=a.left;deep=Math.max(deep,a.max)}
 if(left||total!==[276,312,2616,670][k])throw Error("unexpected recurrence");
 console.log(k,total,left,deep);
}
