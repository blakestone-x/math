"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,zero,min,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,zero,min,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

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




function fit(F,P,Q){const d=ds(P,Q);return d[0]<=S&&F.some(p=>meets(d,p));}
function countSupport(F,P,L){
 const lo=min(...P.map(a=>a[0]));if(lo<=0n)return false;
 const heap=[];
 function push(a){
  for(let i=0;i<heap.length;i++){
   const U=a.map((x,j)=>hull(x,heap[i][j]));
   if(U.reduce((z,s)=>z+(s[1]-s[0])**2n,0n)<lo*S){heap[i]=U;return;}
  }heap.push(a);
 }
 for(const r of P)for(const s of P){
  const x=div(add(K(1),sub(r,s)),K(2)), v=sqrt(sub(r,sq(x)));
  if(!v)continue;
  for(const y of [v,neg(v)]){
   const q=CM(L,[x,y]);
   if(F.every(z=>fit(P,q,z)))push(q);
   if(heap.length>=9)return false;
  }
 }
 return true;
}

function bandGuard(P){
 const Smin=ratI(1,100)[0], bd=[[ratI(376966,1000000)[0],ratI(386966,1000000)[1]],[ratI(995,1000)[0],ratI(1005,1000)[1]]];
 const small=P.filter(x=>x[1]<Smin);
 return small.length===1&&P.every(x=>x===small[0]||bd.some(b=>inside(x,b)));
}
function classSupport(F,P,L){
 const levels=P.slice().sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0),a=levels[0];
 const lo=min(...levels.slice(1).map(x=>x[0]));
 if(lo<=4n*a[1]||lo<=0n)return false;
 const heap=[];
 function push(q){
  for(let i=0;i<heap.length;i++){
   const U=q.map((x,j)=>hull(x,heap[i][j]));
   if(U.reduce((z,t)=>z+(t[1]-t[0])**2n,0n)<lo*S){heap[i]=U;return;}
  }heap.push(q);
 }
 for(const q of F)push(q);
 if(heap.length>=6)return false;
 for(const r of P)for(const s of P){
  const x=div(add(K(1),sub(r,s)),K(2)), v=sqrt(sub(r,sq(x)));
  if(!v)continue;
  for(const y of [v,neg(v)]){
   const q=CM(L,[x,y]);
   if(F.every(z=>fit(P,q,z)))push(q);
   if(heap.length>=6)return false;
  }
 }
 return true;
}


function upperBoth(T,F,L,old,gamma,P){
 if(T[0]<ratI(4999,10000)[1])return false;
 const C=F[1][0],e=sub(ratI(1,2),T),k=add(ratI(1,2),T), k1=add(K(1),k), w=sqrt(mul(e,k1)),r=div(w,k1);
 const u=CM([C,T],cj(L)), v=div(u[1],add(K(1),u[0])), A=sub(times(C,2),mul(r,add(K(1),times(k,2)))),J=times(mul(k,r),4);
 if(u[1][1]>=ratI(1,20)[0])return false;
 const fro=times(sub(K(1),sqrt(sub(K(1),div(old[1],K(4))))),2);
 if([P[2],P[4],P[6]].some(p=>times(p,4)[1]>=old[1][0]))return false;
 if([P[5],P[7]].some(p=>p[0]<=fro[1]))return false;
 const Z=mul(ratI(99,100),add(K(1),div(sub(A,J),K(2)))), 
  B=CM(gamma,cj([k,w])), q=sub(B[1],mul(v,sub(K(1),B[0])));
 return times(u[1],2)[1]<A[0]&&times(mul(Z,sub(K(1),mul(v,r))),2)[0]>div(times(k,4),k1)[1]&&times(mul(Z,q),2)[0]>A[1];
}

function qNonax(T,v){
 const {F,old,gamma}=trunk(T), L=[COS(v),SIN(v)];
 // The nonaxial phase phi is in (0,theta), angle stays in first quadrant.
 if(!pos(v)||!pos(sub(T,L[1])))return false;
 const k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),h=F[2][0], C=F[1][0];
 const P=old.concat(F.slice(1).map(p=>ds(L,p))); const M=F.concat([L]);
 if(bandGuard(P)||upperBoth(T,F,L,old,gamma,P))return false;
 // Candidate radii for the gap to the X0 spoke, as it is strictly below gamma.

 const candidates=[P[2],...P.slice(4)];
 const ang=candidates.map(p=>{
  if(!pos(sub(old[1],p)))return null;
  const c=sub(K(1),div(p,K(2))),s=sqrt(sub(K(1),sq(c)));
  return s&&pos(s)?[c,s]:null;
 });
 const possible=ang.map((a,i)=>a&&ang.some(b=>b&&CM(a,b).every((x,k)=>meets(x,gamma[k])))?a:null);
 const goals=[1,4].map((a,i)=>possible.flatMap((f,j)=>{
  if(!f)return [];
  const U=F[a].map(neg),G=plus(F[a],CM([f[0],i?neg(f[1]):f[1]],U));
  if(!M.every(q=>fit(P,G,q)))return [];
  return [G];
 }));

 for(const A of goals[0])for(const B of goals[1]){
  if(fit(P,A,B)&&!countSupport(M.concat([A,B]),P,L)&&!classSupport(M.concat([A,B]),P,L))return true;
 }
 return false;
}
function nCover(T0,T1,phi0,phi1,lim,stop=25000){
 const todo=[[[T0,T1],[phi0,phi1],0]], left=[];let n=0,d=0;
 while(todo.length){
  const [T,p,z]=todo.pop();n++;d=Math.max(d,z);if(!qNonax(T,p))continue;
  if(z>=lim){if(left.push([T,p])>=stop)break;continue;}
  const m=x=>(x[0]+x[1])/2n;
  if(T[1]-T[0]>=p[1]-p[0]){const a=m(T);todo.push([[T[0],a],p,z+1],[[a,T[1]],p,z+1]);}
  else{const a=m(p);todo.push([T,[p[0],a],z+1],[T,[a,p[1]],z+1]);}
 }return [n,d,left];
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

const gram=certifyTwoBands();
if(JSON.stringify(gram)!=="[21,[4,6,5,0]]")throw Error("Gram ledger");
console.log(JSON.stringify(["two-band Gram",gram]));
const [n,d,L]=nCover(H0[0],S/2n,0n,ratI(27,100)[1],29,1);
if(n!==4089||d!==24||L.length)throw Error("unresolved or changed chart");
console.log(JSON.stringify([n,d,L.length]));
