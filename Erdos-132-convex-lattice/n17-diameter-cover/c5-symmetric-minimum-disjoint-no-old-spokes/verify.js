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




const perp=(x,side)=>[times(neg(x[1]),side),times(x[0],side)];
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




const mnSq=ratI(1,16384),rels=[];
for(let i=0;i<5;i++)for(let j=i;j<5;j++)if(!((i===1&&j===2)||(i===3&&j===4)))rels.push([i,j]);
const dsq=a=>times(sub(K(1),a[0]),2),hp=a=>{const c=sqrt(div(add(K(1),a[0]),K(2)));return c?[c,div(a[1],times(c,2))]:null;},
 midT=band(13791710n,0n,2n)[0];
function noGap(A){
 if(A.some(p=>p[1]<mnSq[0]))return false;
 const P=A.slice().sort((p,q)=>p[0]<q[0]?-1:p[0]>q[0]?1:0);
 let r=P[0][1];
 for(let j=1;j<P.length;j++){if(P[j][0]>4n*r)return false;r=max(r,P[j][1]);}
 return true;
}
function completed(F,M,P){
 const Q=[];
 function push(S0){
  for(let i=0;i<Q.length;i++){
   const h=S0.map((p,j)=>hull(p,Q[i][j]));
   if(h.reduce((s,p)=>s+(p[1]-p[0])**2n,0n)<mnSq[0]*S){Q[i]=h;return;}
  }Q.push(S0);
 }
 for(const r of P)for(const s of P){
  const y=div(add(K(1),sub(r,s)),K(2)),h=sqrt(sub(r,sq(y)));if(!h)continue;
  for(const x of [h,neg(h)]){
   const A=plus(F[2],[x,y]);
   if(M.every(X=>{const d=ds(A,X);return d[1]>=mnSq[0]&&d[0]<=S&&P.some(q=>meets(q,d));}))push(A);
   if(Q.length>=9)return false;
  }
 }
 return true;
}
function disjointCore(T,t,k,dbg=false){
 const pin=k===0,[i,j]=rels[k],Z=pin?midT:T,{F,old,theta}=trunk(Z),K0=add(ratI(1,2),Z),β=[K0,sqrt(sub(K(1),sq(K0)))],
 p=CM(theta,β),γ=[p[1],p[0]],θ2=CM(theta,theta),free=[COS(t),SIN(t)];
 let x,y;
 if(pin){x=free;y=[COS(T),SIN(T)];}
 else if(i===0||i===j){
  const b=i===0?j:i,g=i===0?CM(γ,cj(θ2)):hp(γ);if(!g)return false;
  const a=b%2===1?g:CM(β,cj(g));
  if(b<3){x=a;y=free;}else{x=free;y=a;}
 }
 else{x=free;const w=i===1?x:CM(β,cj(x)),g=CM(γ,cj(w));y=j===3?g:CM(β,cj(g));}
 const cx=CM(β,cj(x)),cy=CM(β,cj(y)),V=[θ2,x,cx,y,cy];
 if([x,cx,y,cy].some(a=>!pos(a[1])||!pos(a[0])))return false;
 const P=old.concat([x,cx,y,cy].map(dsq));if(!noGap(P))return false;
 const M=[add(F[2][0],x[1]),sub(x[0],ratI(1,2))],N=[add(F[3][0],y[1]),sub(ratI(1,2),y[0])];
 function fit2(a,b){const d=ds(a,b);return d[0]<=S&&d[1]>=mnSq[0]&&P.some(q=>meets(d,q));}
 const base=F.concat([M,N]);
 if(!fit2(M,N)||[M,N].some((u,i)=>F.some((v,j)=>j!==i+2&&!fit2(u,v))))return false;
 for(const a of [V[i],V[j]]){
  if(!pos(a[1])||!pos(CM(γ,cj(a))[1]))continue;
  const G=plus(F[1],CM(a,F[1].map(neg)));
  if(base.some((q,i)=>i!==1&&!fit2(G,q)))continue;
  if(completed(F,base.concat([G]),P))continue;
  if(dbg)text({k,T:num(T),t:num(t),G:G.map(num),P:P.map(num)});
  return true;
 }return false;
}
function disjointCover(k,lim,cap=1000){
 const top=ratI(58,100)[1],init=k===0?[[0n,top],[0n,top]]:[[ratI(1,256)[0],ratI(23130,100000)[1]],[0n,top]];
 const todo=[[...init,0]],L=[];let n=0,d=0;
 while(todo.length){
  const [T,p,x]=todo.pop();n++;d=Math.max(d,x);
  if(!disjointCore(T,p,k))continue;
  if(x>=lim){if(L.push([T,p])>=cap)break;continue;}
  const m=v=>(v[0]+v[1])/2n;
  if(T[1]-T[0]>=p[1]-p[0]){const t=m(T);todo.push([[T[0],t],p,x+1],[[t,T[1]],p,x+1]);}
  else{const t=m(p);todo.push([T,[p[0],t],x+1],[T,[t,p[1]],x+1]);}
 }return [n,d,L];
}
{
 function phase(t){const {theta,old}=trunk([t,t]),q=CM(theta,theta),z=CM(q,q);return sub(old[1],times(sub(K(1),z[0]),2));}
 if(phase(midT[0])[0]<=0n||phase(midT[1])[1]>=0n)throw Error("gamma=4theta isolating signs");
 const expect=[[39,5],[609,11],[1103,13],[609,11],[1103,13],[191,9],[571,14],[1013,16],[437,11],[1229,14],[1899,14],[187,8],[437,11]];
 for(let j=0;j<rels.length;j++){
  const [n,d,L]=disjointCover(j,22,1);
  if(JSON.stringify([n,d])!==JSON.stringify(expect[j])||L.length)throw Error("unresolved disjoint chart "+j);
  console.log(JSON.stringify([j,rels[j],n,d,L.length]));
 }
}
