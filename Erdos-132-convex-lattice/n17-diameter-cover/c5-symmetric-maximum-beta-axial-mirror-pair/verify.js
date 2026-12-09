"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,zero,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,zero,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

const CM=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],
 cj=a=>[a[0],neg(a[1])];
const H0=div(sub(sqrt(K(5)),K(1)),K(4));
function trunk(T){
 const C=sqrt(sub(K(1),sq(T))),w=sqrt(sub(K(1),sq(add(ratI(1,2),T))));
 if(!C||!w)return 0;
 const h=sub(C,w),old=[times(sq(T),4),add(sq(h),ratI(1,4)),sub(K(1),times(T,2)),K(1)],theta=[C,T];
 const s=div(sqrt(old[1]),K(2)),c=sqrt(sub(K(1),sq(s))), half=[c,s];
 const F=[[K(0),K(0)],[C,T],[h,ratI(-1,2)],[h,ratI(1,2)],[C,neg(T)]];
 return {old,theta,half,gamma:CM(half,half),F};
}


const A0box=band(39303749n,0n,2n)[0],A1box=band(43040293n,0n,2n)[0];
function axbase(T){
 const z=trunk(T),{old,theta,half,gamma,F}=z,
  k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),beta=[k,w],
  c=sqrt(div(add(K(1),k),K(2))),s=div(w,times(c,2)), hp=[c,s];
 const M=[add(F[2][0],s),sub(c,ratI(1,2))],N=[M[0],neg(M[1])];
 const R=ds(M,F[0]),long=ds(M,F[4]),D=ds(M,N), sh=times(sub(K(1),c),2);
 return {...z,k,w,beta,hp,M,N,R,long,D,sh};
}
function testPhase(){
 let ret=[];
 for(const [j,B] of [[0,A0box],[1,A1box]]){
  function f(e){
   const {old,beta,hp}=axbase([e,e]), b=CM(beta,j?beta:hp);
   return sub(old[1],times(sub(K(1),b[0]),2));
  }
  if(f(B[0])[1]>=0n||f(B[1])[0]<=0n)throw Error("axial monotone threshold brackets");
  ret.push(B.map(String));
 }
 return ret;
}
function axPhase(T,j,b){
 const {old,half,gamma,w,beta,hp,M,N,F,R,long,D,sh}=axbase(T);
 const zc=F[1][0], h=F[2][0];
 const fs=sub(add(mul(w,add(div(add(times(T,6),K(4)),add(ratI(3,2),T)), div(K(1),times(mul(add(K(1),hp[0]),add(ratI(3,2),T)),2)))),div(h,hp[0])),times(zc,2));
 let eta,E;
 const pal=old.concat([sh,long,D]);
 if(j<2){eta=j===0&&b===0?hp:beta;pal.push(R);}
 else {
  if(!zero(fs))return false;
  E=j===2?hp:j===3?beta:half;
  const other=CM(gamma,cj(E));
  if(!pos(other[1]))return false;
  pal.push(times(sub(K(1),other[0]),2));
  eta=b?other:E;
 }
 const G=plus(F[1],CM(eta,[neg(F[1][0]),neg(F[1][1])]));
 const d=F.concat([M,N]).map(Q=>ds(G,Q));
 return d.every(r=>r[0]<=S&&pal.some(z=>meets(z,r)));
}
function axCover(j,b,lim=36){
 const root=j===0?A0box:j===1?A1box:[H0[0],ratI(1,2)[1]], todo=[[root,0]];
 let n=0,d=0;
 while(todo.length){
  const [T,k]=todo.pop();n++;d=Math.max(d,k);
  if(!axPhase(T,j,b))continue;
  if(k>=lim)return [n,d,T.map(String),num(T)];
  const m=(T[0]+T[1])/2n;todo.push([[T[0],m],k+1],[[m,T[1]],k+1]);
 }
 return [n,d];
}

const boxes=testPhase(), rows=[[0,0,1,0],[0,1,1,0],[1,0,1,0],[2,0,21,5],[2,1,25,6],[3,0,19,4],[3,1,21,5],[4,0,15,4]];
console.log(JSON.stringify(["both phase brackets 2^55",boxes]));
for(const [j,b,n,d] of rows){
 const r=axCover(j,b,25);
 if(JSON.stringify(r)!==JSON.stringify([n,d]))throw Error("unresolved or changed cover "+JSON.stringify([j,b,r]));
 console.log(JSON.stringify([j,b,...r]));
}
