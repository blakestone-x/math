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

const Tlim=band(43040293n,0n,2n)[0], T0H=ratI(312,1000);
const Lband=[[ratI(376966,1000000)[0],ratI(386966,1000000)[1]],
 [ratI(995,1000)[0],ratI(1005,1000)[1]]];
function limTest(){
 function f(t){const z=trunk(t),w=sqrt(sub(K(1),sq(add(ratI(1,2),t))));return sub(z.old[1],times(sq(w),4));}
 if(f([Tlim[0],Tlim[0]])[1]>=0n||f([Tlim[1],Tlim[1]])[0]<=0n)throw Error("gamma=2beta bracket");
 return Tlim.map(String);
}
function mirrorPh(T,j,b,p){
 const z=trunk(T),{old,theta,half,gamma,F}=z,
  kb=add(ratI(1,2),T),wb=sqrt(sub(K(1),sq(kb))),beta=[kb,wb];
 if(j<4&&!pos(sub(times(sq(wb),4),old[1])))return 0;
 const X=j===0?half:j===1?CM(beta,cj(half)):j===2?CM(gamma,cj(beta)):j===3?CM(CM(beta,beta),cj(gamma)):[sqrt(sub(K(1),sq(p))),p], Y=CM(beta,cj(X));
 const [c,s]=X;
 if(!pos(s)||!pos(Y[1]))return 0;
 const H=F[2][0],M=[add(H,s),sub(c,ratI(1,2))],N=[M[0],neg(M[1])],
 D2=ds(M,N),L=ds(M,F[4]),R=ds(M,F[0]),pal=old.concat([times(sub(K(1),c),2),times(sub(K(1),Y[0]),2),L,D2]);
 if((j===2||j===3)&&pal[j===2?4:5][1]<S/100n&&pal.every((r,i)=>i===(j===2?4:5)||Lband.some(B=>inside(r,B))))return 2;
 const may0=meets(R,old[0]),mayL=meets(R,L),mayD=meets(R,D2);
 if(!may0&&!(j!==1&&mayL&&!(j===0&&T[1]<=T0H[0]))&&!(j!==1&&mayD))return 0;
 const eta=j===4?beta:j<2?half:b?beta:CM(gamma,cj(beta));
 const G=plus(F[1],CM(eta,[neg(F[1][0]),neg(F[1][1])]));
 if(F.concat([M,N]).some(Q=>{const r=ds(G,Q);return r[0]>S||pal.every(z=>!meets(z,r));}))return 0;
 return 1;
}
function coverMirror(j,b,lim=33){
 const root=j===4?[0n,sqrt(sub(K(1),sq(add(ratI(1,2),[Tlim[0],Tlim[0]]))))[1]]:[H0[0],Tlim[1]];
 const todo=[[root,0]],left=[];let n=0,d=0,g=0;
 while(todo.length){
  const [U,k]=todo.pop();n++;d=Math.max(d,k);
  const w=mirrorPh(j<4?U:Tlim,j,b,U);if(!w)continue;
  if(w===2){g++;continue;}
  if(k>=lim){left.push(U);if(left.length>0)break;continue;}
  const m=(U[0]+U[1])/2n;todo.push([[U[0],m],k+1],[[m,U[1]],k+1]);
 }
 return [n,d,g,left];
}

const Jk=x=>[x,K(0)], Ja=(x,y)=>[add(x[0],y[0]),add(x[1],y[1])],
 Jn=x=>[neg(x[0]),neg(x[1])], Js=(x,y)=>Ja(x,Jn(y)),
 Jm=(x,y)=>[mul(x[0],y[0]),add(mul(x[1],y[0]),mul(x[0],y[1]))];
const Jq=x=>Jm(x,x);
function Jr(x){const u=sqrt(x[0]);if(!u||u[0]<=0n)throw Error("AD sqrt enclosure touches zero");return [u,div(x[1],times(u,2))];}
const Jcm=(x,y)=>[Js(Jm(x[0],y[0]),Jm(x[1],y[1])),Ja(Jm(x[0],y[1]),Jm(x[1],y[0]))];

function mirrorDerivative(T){
 const one=Jk(K(1)),half=Jk(ratI(1,2)),quarter=Jk(ratI(1,4)),t=[T,K(1)],k=Ja(half,t);
 const C=Jr(Js(one,Jq(t))),w=Jr(Js(one,Jq(k))),h=Js(C,w),Dc=Ja(Jq(h),quarter),
 s=Jm(half,Jr(Dc)),c=Jr(Js(one,Jq(s))),B=Js(one,Jm(Jk(K(2)),t));
 const R=Js(Ja(Ja(Dc,one),Jm(Jk(K(2)),Jm(h,s))),c),L=Js(Js(Ja(one,B),Jm(Jk(K(2)),Jm(w,s))),Jm(B,c));
 return Js(R,L)[1];
}

function certifyTwoBands(){
 const bd=[381966n,1000000n].map(x=>[x-5000n,x+5000n]);
 const m=bd.length;
 const mulP=(a,b)=>{const q=a.flatMap(x=>b.map(y=>x*y));return [q.reduce((x,y)=>x<y?x:y),q.reduce((x,y)=>x>y?x:y)];};
 const sqP=a=>{const q=abs(a);return [q[0]**2n,q[1]**2n];};
 const dbl=a=>a.map(x=>2n*x);
 const tri=(a,b,c,d,e,f)=>{
  const [x,y,z]=[a,b,c].map(dbl),u=sub(add(a,b),d),v=sub(add(a,c),e),w=sub(add(b,c),f);
  return sub(sub(sub(add(mulP(mulP(x,y),z),dbl(mulP(mulP(u,v),w))),mulP(x,sqP(w))),mulP(y,sqP(v))),mulP(z,sqP(u)));
 };
 const cube=(n)=>Array.from({length:m**n},(_,i)=>Array.from({length:n},(_,k)=>Math.floor(i/m**k)%m));
 const keep=new Set();
 for(const r of cube(6))if(zero(tri(...r.map(x=>bd[x]))))keep.add(r.join(""));
 const E=Array.from({length:6},()=>Array(6)), tot=[0,0,0,0,0,0,0];
 function dfs(k){
  if(k===6){tot[6]++;return;}
  for(const z of cube(k)){
   let pass=true;
   for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let l=j+1;l<k;l++)
    if(!keep.has([E[i][j],E[i][l],z[i],E[j][l],z[j],z[l]].join("")))pass=false;
   if(!pass)continue;
   for(let i=0;i<k;i++)E[i][k]=z[i];
   tot[k+1]++;
   dfs(k+1);
  }
 }
 for(let a=0;a<m;a++)for(let b=a;b<m;b++)for(let c=b;c<m;c++){
  E[0][1]=a;E[0][2]=b;E[1][2]=c;tot[3]++;dfs(3);
 }
 if(tot[6])throw Error("two-band Gram certificate failed");
 return [keep.size,tot.slice(3)];
}

const expected=[[17,4,0],[13,4,0],[91,10,4],[55,9,2],[55,7,0],[21,4,0],[1,0,0]];
const tab=[[0,0],[1,0],[2,0],[2,1],[3,0],[3,1],[4,0]];
const lim=limTest(), deriv=mirrorDerivative([H0[0],T0H[1]]);
if(deriv[0]<=0n)throw Error("R minus L derivative not positive");
const gram=certifyTwoBands();
if(JSON.stringify(gram)!=="[21,[4,6,5,0]]")throw Error("Gram ledger");
console.log(JSON.stringify(["phase threshold box 2^55",lim]));
console.log(JSON.stringify(["R-L derivative enclosure 2^55",deriv.map(String)]));
console.log(JSON.stringify(["two-band Gram",gram]));
for(const [i,[j,b]] of tab.entries()){
 const [n,d,g,L]=coverMirror(j,b,27);
 if(L.length||JSON.stringify([n,d,g])!==JSON.stringify(expected[i]))throw Error("unresolved or altered cover "+i);
 console.log(JSON.stringify([j,b,n,d,g,L.length]));
}
