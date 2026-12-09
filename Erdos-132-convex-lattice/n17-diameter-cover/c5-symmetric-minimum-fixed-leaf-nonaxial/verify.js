"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,zero}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,zero})",{console:{log(){}}});

const CM=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],
 cj=a=>[a[0],neg(a[1])];
const L0=ratI(1,8),H0=div(sub(sqrt(K(5)),K(1)),K(4)),S0=band(13791710n,0n,2n)[0];
function trunk(T){
 const C=sqrt(sub(K(1),sq(T))),w=sqrt(sub(K(1),sq(add(ratI(1,2),T))));
 if(!C||!w)return 0;
 const h=sub(C,w),old=[times(sq(T),4),add(sq(h),ratI(1,4)),sub(K(1),times(T,2)),K(1)],theta=[C,T];
 const s=div(sqrt(old[1]),K(2)),c=sqrt(sub(K(1),sq(s))), half=[c,s];
 const F=[[K(0),K(0)],[C,T],[h,ratI(-1,2)],[h,ratI(1,2)],[C,neg(T)]];
 return {old,theta,half,gamma:CM(half,half),F};
}
function certifySpecial(){
 function f(t){
  const z=trunk(t);return sub(z.old[1],times(mul(sq(t),sub(K(1),sq(t))),16));
 }
 if(f([S0[0],S0[0]])[0]<=0n||f([S0[1],S0[1]])[1]>=0n)throw Error("T special bracket");
 return S0.map(String);
}
const E381=[[ratI(376966,1000000)[0],ratI(386966,1000000)[1]],
 [ratI(995,1000)[0],ratI(1005,1000)[1]]];
function posLeaf(X,mode,b,flip,param){
 const {old,theta,half,gamma,F}=X;
 let phi; const thr=CM(theta,CM(theta,theta));
 if(mode===0)phi=CM(half,cj(theta));
 else if(mode===1)phi=CM(thr,cj(gamma));
 else if(mode===2)phi=CM(gamma,cj(thr));
 else phi=[sqrt(sub(K(1),sq(param))),param];
 if(!pos(phi[1])||!pos(sub(theta[1],phi[1])))return 0;
 const L=flip?cj(phi):phi, F6=F.concat([L]), pal=old.concat(F.slice(1).map(x=>ds(L,x)));
 // All eight labels occur on these six references. Near the regular boundary
 // with a near-anchor fixed leaf, only the nearer spoke incidence is short.
 const near=flip?7:4;
 if(pal[near][1]<S/100n&&pal.every((r,i)=>i===near||E381.some(a=>inside(r,a))))return 2;
 const angle=mode===0?half:mode===3||!b?CM(theta,theta):CM(gamma,cj(CM(theta,theta)));
 const M=plus(F[1],CM(angle,[neg(F[1][0]),neg(F[1][1])]));
 if(F6.some(Q=>{const r=ds(M,Q);return r[0]>S||pal.every(a=>!meets(a,r));}))return 0;
 return 1;
}
function coverC5(mode,b,flip){
 const stack=[[mode===3?[0n,S0[1]]:[L0[0],H0[1]],0]];
 let tests=0,depth=0,gates=0;
 while(stack.length){
  const [x,k]=stack.pop();tests++;depth=Math.max(depth,k);
  const z=trunk(mode===3?S0:x);
  const w=posLeaf(z,mode,b,flip,x);
  if(!w)continue;
  if(w===2){gates++;continue;}
  if(k>=25)throw Error("uncovered symmetric C5 phase: "+JSON.stringify([mode,b,flip,x.map(String)]));
  const m=(x[0]+x[1])/2n;
  stack.push([[x[0],m],k+1],[[m,x[1]],k+1]);
 }
 return [tests,depth,gates];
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

function receipt(){
 const X=[["regular-near two-band Gram",certifyTwoBands()],["gamma=4theta bracket at grid 2^55",certifySpecial()]],sums=[0,0,0,0];
 for(const flip of [0,1])for(let mode=0;mode<4;mode++)for(let b=0;b<(mode===0||mode===3?1:2);b++){
  const [n,d,c]=coverC5(mode,b,flip);
  X.push([flip,mode,b,n,d,c]);sums[0]++;sums[1]+=n;sums[2]=Math.max(sums[2],d);sums[3]+=c;
 }
 X.push(["totals",...sums]);return X;
}
const expected=[["regular-near two-band Gram",[21,[4,6,5,0]]],["gamma=4theta bracket at grid 2^55",["4968986480768215","4968987921920096"]],[0,0,0,19,4,0],[0,1,0,5577,19,13],[0,1,1,87,10,4],[0,2,0,31,6,0],[0,2,1,19,4,0],[0,3,0,1,0,0],[1,0,0,21,4,0],[1,1,0,185,11,4],[1,1,1,87,10,4],[1,2,0,31,6,0],[1,2,1,19,4,0],[1,3,0,1,0,0],["totals",12,6078,19,25]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
