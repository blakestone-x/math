"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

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



function nonaxF(T,j){
 const {F,old}=trunk(T), C=F[1][0],h=F[2][0], k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),
  p=sqrt(div(add(K(1),k),K(2))),s=div(w,times(p,2)),z=CM([C,T],[p,neg(s)]), P=[add(h,s),times(sub(p,ratI(1,2)),j===0?1:-1)];
 const pales=old.concat([ds(z,F[1]),ds(z,F[4]),ds(z,F[2]),ds(z,F[3])]);
 return {F,z,P,pales, keep: F.concat([z]).every(Q=>{
 const d=ds(P,Q);return d[0]<=S&&pales.some(r=>meets(r,d));})};
}

function regularHigh(T,F){
 if(T[0]<ratI(4999,10000)[1])return false;
 const C=F[1][0], e=sub(ratI(1,2),T),k=add(ratI(1,2),T),
   w=sqrt(mul(e,add(K(1),k))),p=sqrt(div(add(K(1),k),K(2))),s=div(w,times(p,2)),v=div(s,add(K(1),p)),
   X=sub(T,mul(v,C)),Y=neg(add(C,mul(v,T))),
   delta=times(add(add(mul(X,w),mul(Y,k)),v),2),
   J=times(div(mul(k,w),add(K(1),k)),4);
 return sub(div(neg(delta),times(p,2)),J)[0]>0n;
}

function nonaxSub(j,dmax){
 const todo=[[[H0[0],S/2n],0]],left=[];let n=0,d=0;
 while(todo.length){
  const [T,z]=todo.pop();n++;d=Math.max(d,z);
  const s=nonaxF(T,j);
  if(regularHigh(T,s.F)||!s.keep)continue;
  if(z>=dmax){left.push(T);continue;}
  const m=(T[0]+T[1])/2n;todo.push([[T[0],m],z+1],[[m,T[1]],z+1]);
 }
 return [n,d,left];
}
const expect=[[63,12],[71,12]];
for(let j=0;j<2;j++){
 const [n,d,L]=nonaxSub(j,23);
 if(L.length||JSON.stringify([n,d])!==JSON.stringify(expect[j]))throw Error("unresolved or changed chart "+j);
 console.log(JSON.stringify([j,n,d,L.length]));
}
