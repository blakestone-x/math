"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

const C5lo=div(sub(sqrt(K(5)),K(1)),K(4));
function complement(T){
 const one=K(1),half=ratI(1,2),quarter=ratI(1,4),
   C=sqrt(sub(one,sq(T))), k=add(half,T),w=sqrt(sub(one,sq(k)));
 if(!C||!w)return false;
 const h=sub(C,w),d0=times(sq(T),4),dc=add(sq(h),quarter),b=sub(one,times(T,2)),p=sqrt(div(add(one,k),K(2)));
 // (R(beta/2)-D0)/sin(beta), algebraically cancelled.
 const v=add(ratI(3,2),T),
  z=add(mul(w,add(div(add(times(T,6),K(4)),v),div(one,times(mul(add(one,p),v),2)))),
        sub(div(h,p),times(C,2)));
 if(z[1]<=0n)return false;
 const H=times(h,2),D=add(one,sq(H)),K0=sub(add(dc,one),d0),J=sqrt(sub(D,sq(K0)));
 if(!J)return false;
 const sx=div(sub(J,mul(H,K0)),D),cx=div(add(K0,mul(H,J)),D),
      sy=sub(mul(w,cx),mul(k,sx)),cy=add(mul(k,cx),mul(w,sx));
 if(!pos(sx)||!pos(sub(sy,sx))||!pos(sub(w,sy)))return false;
 const R=add(sub(add(dc,one),cy),mul(H,sy));
 const L=(s,c)=>sub(sub(add(one,b),times(mul(w,s),2)),mul(b,c));
 const Ly=L(sy,cy);
 if(!meets(R,Ly))return false;
 const Dmn=add(sq(sub(sx,sy)),sq(sub(add(cx,cy),one)));
 const pal=[d0,dc,b,one,times(sub(one,cx),2),times(sub(one,cy),2),L(sx,cx),Ly];
 return pal.some(r=>meets(r,Dmn));
}
function runComplement(){
 const todo=[[[C5lo[0],S/2n],0]];let n=0,d=0;
 while(todo.length){
  const [T,k]=todo.pop();n++;d=Math.max(d,k);
  if(!complement(T))continue;
  if(k>=25)throw Error('uncovered complementary beta phase: '+JSON.stringify(T.map(String)));
  const m=(T[0]+T[1])/2n;todo.push([[T[0],m],k+1],[[m,T[1]],k+1]);
 }
 return [n,d];
}

const expected=[125,8],actual=runComplement();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
console.log(JSON.stringify(["complementary beta mate cells, depth",...actual]));
