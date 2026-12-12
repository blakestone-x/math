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



const AA=[K(1),K(0)];
const basepairs=[[-1,3,1,1,3,3],[3,-1,3,2,0,4],[1,3,-1,3,2,5],[1,2,3,-1,3,5],[3,0,2,3,-1,4],[3,4,5,5,4,-1]];
const near=[[0,2],[0,3],[1,3]];
const qHost=[4,2];
const sigma=[[1,-1],[-1,1],[1,-1]];
function support(T){
 const {old,F}=trunk(T), A=F.concat([AA]);
 return {A,old:old.concat([times(sub(K(1),F[1][0]),2),add(sq(sub(K(1),F[2][0])),ratI(1,4))])};
}
const perp=(x,side)=>[times(neg(x[1]),side),times(x[0],side)];
const lowpos=v=>[max(v[0],0n),v[1]];
function le(s,kind,side,t){
 const {A,old}=s,H=[1,4,2][kind],P=near[kind][side],J=near[kind][1-side],
  E=minus(A[P],A[H]), W=minus(A[J],A[H]), sense=sigma[kind][side], O=perp(E,sense), L=minus(O,vscale(E,t)), sin=SIN(t), V=plus(A[P],vscale(L,sin));
 // Main tracked chart: the leaf lies on the near endpoint's half of its arc.
 const cross=times(area(minus(V,A[H]),W),sense);
 const hh=times(sub(K(1),dot(E,W)),2);
 if(!pos(t)||!pos(cross)||sub(hh,times(sq(SIN(t)),4))[1]<0n)return;
 const Aidx=A.map((_,i)=>basepairs[P][i]),
  delta=A.map(Q=>times(add(dot(L,minus(A[P],Q)),t),2));
 const levels=A.map((q,i)=>i===H?old[3]:add(Aidx[i]<0?K(0):old[Aidx[i]],mul(sin,delta[i])));
 if(levels.some(x=>x[0]>S))return;
 return {V,P,H,W,E,sense,t,Aidx,delta,levels};
}
function neq1(u,v){return !zero(sub(u,v));}
function neq(V,i,j){
 if(!meets(V[i].n,V[j].n))return true;
 const a=V[i],b=V[j];
 if(a.o&&b.o){const lo=Math.min(a.id,b.id),hi=Math.max(a.id,b.id); return hi<4||hi===5&&(lo===2||lo===3||lo===4)||hi===4&&(lo===0||lo===3);}
 if(a.id!==b.id)return false;
 if(a.o||b.o)return neq1((a.o?b:a).delta,K(0));
 if(a.le===b.le)return neq1(a.delta,b.delta);
 return false;
}
function findClique(V,sz){
 const N=V.length, ng=Array(N).fill(0);
 for(let i=0;i<N;i++)for(let k=i+1;k<N;k++)if(neq(V,i,k))ng[i]|=1<<k;
 const pop=L=>{let n=0;while(L){L&=L-1;n++;}return n;};
 function go(set,m){while(set){if(pop(set)<m)return null;const i=31-Math.clz32(set&(-set));if(m===1)return [i];set&=set-1;const next=go(set&ng[i],m-1);if(next)return [i,...next];}return null;}
 return go((1<<N)-1,sz);

}
const clique9=V=>Boolean(findClique(V,9));
function readLe(r,l){return r.levels.flatMap((n,i)=>i===r.H?[]:[{n,id:r.Aidx[i],delta:r.delta[i],le:l}]);}
function readSup(s){return s.old.map((n,id)=>({n,id,o:true}));}

function boundaryK(ss,G,j){
 if(j!==1)return false;
 const N=G.levels, B=ss.old;
 const bands=[[N[2]],[B[2],B[4],N[4]],[B[1],B[5],N[0],N[5]],[B[0]],[B[3],N[3]]];
 const U=bands.map(list=>list.reduce(hull));
 if(U.some((r,i)=>U.slice(i+1).some(q=>meets(q,r))))return false;
 const Q=G.delta;
 if(Q[0][1]>=0n||Q[3][1]>=0n||Q[4][0]<=0n||Q[5][0]<=0n||zero(add(Q[0],Q[5])))return false;
 return true;
}


function upperG0(T,t,s,G,gs){
 if(gs!==0||T[0]<ratI(4999,10000)[1]||t[1]>ratI(1,100)[0])return false;
 const {A,old}=s, C=A[1][0],e=sub(ratI(1,2),T),k=add(ratI(1,2),T), w=sqrt(mul(e,add(K(1),k))), w1=div(w,add(K(1),k)),
 X=add(T,mul(t,C)),Y=sub(mul(t,T),C),
 A0=sub(times(C,2),mul(w1,add(K(1),times(k,2)))),
 J=times(mul(k,w1),4),d=G.delta,g=G.levels;
 if(!(d[2][1]<0n && d[4][1]<d[5][0] && d[5][1]<0n))return false;
 if(sub(A0,times(mul(SIN(t),add(X,mul(w1,Y))),2))[0]<=0n)return false;
 if(sub(A0,mul(div(d[4],d[5]),J))[0]<=0n)return false;
 if(!(g[2][0]>old[5][1]&&g[2][0]>old[4][1]&&g[2][0]>old[2][1]&&g[0][1]<old[4][0]&&g[0][1]<old[5][0]))return false;
 // Necessarily u=beta after the two forced novel long squares. Compare two long
 // squares with Dc, D0 on that exact phase using divided positive factors.
 if(add(sub(sub(times(sq(T),4),K(1)),times(k,2)),times(mul(C,w),4))[1]>=0n)return false;
 const s5=add(neg(times(T,2)),times(mul(w1,sub(K(1),C)),2));
 return add(A0,s5)[0]>0n&&add(J,s5)[1]<0n;
}


function upperMid(T,s,G){
 if(T[0]<ratI(4999,10000)[1])return false;
 const {A,old}=s, e=sub(ratI(1,2),T),k=add(ratI(1,2),T),w=sqrt(mul(e,add(K(1),k))), w1=div(w,add(K(1),k)), C=A[1][0],
  [x,y]=G.V, a=sub(times(C,2),mul(w1,add(K(1),times(k,2)))),
  j=times(mul(k,w1),4), q=times(sub(x,mul(w1,y)),2), g=G.levels;
 if(sub(a,times(add(x,mul(w1,y)),2))[0]<=0n)return false; // (g4-g2)/w>0
 const midd=[old[4],old[5]], A0=[old[0],old[1],old[2],old[3]];
 if(g[2][1]<old[4][0]&&g[4][1]<old[4][0] &&
    [g[2],g[4],g[0]].every(r=>A0.concat(midd).every(z=>!meets(z,r))) &&
    !meets(g[0],g[2])&&!meets(g[0],g[4]))return true;
 // G3 lies strictly between Dc and D0; G5 away from all designated mid and long labels.
 if(q[0]<=0n || add(sub(q,a),j)[1]>=0n)return false;
 if(![g[0],g[2],g[4]].every(r=>A0.concat([g[3]]).every(z=>!meets(r,z))))return false;
 return A0.concat(midd,[g[0],g[2],g[4],g[3]]).every(z=>!meets(g[5],z));
}


function upperG1(T,t,s,G,gs){
 if(gs!==1||T[0]<ratI(4999,10000)[1]||t[1]>ratI(1,100)[0])return false;
 const {old}=s, d=G.delta,g=G.levels;
 // g4>B from delta4=4T(w+k*t), positive for every open T.
 return d[0][1]<0n&&d[5][0]>0n&&g[4][1]<old[4][0]&&g[4][1]<old[5][0]&&
  g[4][1]<g[5][0]&&g[5][1]<g[0][0]&&old[5][1]<g[0][0]&&old[4][1]<g[0][0]&&
  old[2][1]<g[5][0]&&g[5][1]<old[1][0];
}

function main(T,t,gs){
 const ss=support(T), G=le(ss,0,gs,t);
 if(!G||boundaryK(ss,G,gs)||upperG0(T,t,ss,G,gs)||upperMid(T,ss,G)||upperG1(T,t,ss,G,gs))return;
 const V=readSup(ss).concat(readLe(G,0));
 if(clique9(V))return;
 return {ss,G,V};
}


function compactExtension(F,V){
 const vals=V.slice().sort((a,b)=>a.n[1]<b.n[1]?-1:a.n[1]>b.n[1]?1:0);
 let end=0n; let P=[];
 for(const a of vals)if(a.n[0]>end){P.push(a.n);end=a.n[1];}
 if(P.length>8)return true;
 if(P.length!==8){
  const Q=findClique(vals.filter(a=>a.n[0]>0n),8);
  if(!Q)return false;
  const VV=vals.filter(a=>a.n[0]>0n);
  P=Q.map(i=>VV[i].n);
 }
 const lo=min(...P.map(a=>a[0])), heap=[];
 function push(x,y){
  for(let i=0;i<heap.length;i++){
   const [X,Y]=heap[i],U=hull(x,X),W=hull(y,Y);
   if((U[1]-U[0])**2n+(W[1]-W[0])**2n<lo*S){heap[i]=[U,W];return;}
  }
  heap.push([x,y]);
 }
 for(const r of P)for(const s of P){
  const x=div(add(K(1),sub(r,s)),K(2)), v=sqrt(sub(r,sq(x)));
  if(!v)continue;
  for(const y of [v,neg(v)]){
   if(F.every(Q=>{const d=ds([x,y],Q);return d[0]<=S&&P.some(p=>meets(d,p));}))push(x,y);
   if(heap.length>=9)return false;
  }
 }
 return true;
}
function trigAt(s,t,k,side){
 const {ss,G,V}=s, {A,old}=ss,host=qHost[k-1],QA=A[host],J=near[k][side],
  E=minus(A[J],QA),sign=sigma[k][side],W=minus(A[near[k][1-side]],QA), en=sub(K(1),dot(E,W));
 // Quartic-free circle-and-line intersection on the unit host circle.
 function cut(N,n,r,base,i,j){
  if(n[0]<=0n)return true; // overinclude until a lower norm bound is found
  const center=div(r,n),rem=div(sub(K(1),mul(sq(r),div(K(1),n))),n);
  const e=sqrt(rem);if(!e)return false;
  const f=vscale(N,center);
  for(const sign2 of [-1,1]){
   const P=plus(f,vscale(perp(N,sign2),e)),sin=times(area(E,P),sign),cos=dot(E,P),
    den=add(K(1),cos);
   if(!pos(sin)||!pos(cos)||!pos(times(area(P,W),sign)))continue;
   if(den[0]<=0n)return true;
   const a=lowpos(div(sin,den)),A0=ratI(27,100)[1];
   if(a[0]>A0)continue;
   const z=[a[0],min(a[1],A0)];
   const Q=le(ss,k,side,z);
   if(!Q)continue;
   if(j>=0){
    if(!meets(Q.levels[i],Q.levels[j])||
       Q.Aidx[i]===Q.Aidx[j]&&neq1(Q.delta[i],Q.delta[j]))continue;
   } else {
    const v=V[base];
    if(!meets(Q.levels[i],v.n)||v.o&&v.id===Q.Aidx[i]&&neq1(Q.delta[i],K(0)))continue;
   }
   const gq=ds(Q.V,G.V);
   const VV=V.concat(readLe(Q,1),[{n:gq,id:-3}]);
   if(gq[0]>S||clique9(VV)||compactExtension(A.concat([G.V,Q.V]),VV))continue;
   return true;
  }
  return false;
 }
 const refs=t[0]>=ratI(48,100)[1]?[0,1,5]:[0,1,2,3,4,5].filter(i=>i!==host);
 for(const i of refs){
  const U=minus(A[i],QA),n=old[basepairs[i][host]];
  for(let u=0;u<V.length;u++){
   const r=div(add(K(1),sub(n,V[u].n)),K(2));
   if(cut(U,n,r,u,i,-1))return true;
  }
  for(const j of refs)if(j>i){
   const W=minus(A[j],A[i]),n=old[basepairs[i][j]],rhs=div(sub(old[basepairs[j][host]],old[basepairs[i][host]]),K(2));
   if(cut(W,n,rhs,-1,i,j))return true;
  }
 }
 return false;
}
function both(T,t,j){
 const s=main(T,t,j);if(!s)return 0;
 for(let k=1;k<3;k++)for(let b=0;b<2;b++)if(trigAt(s,T,k,b))return 1;
 return 0;
}
function subPhase(B,j,lim,stop=5000){
 const todo=[[...B,0]],L=[];let n=0,d=0;
 while(todo.length){
  const [T,t,z]=todo.pop();n++;d=Math.max(d,z);
  if(!both(T,t,j))continue;
  if(z===lim){if(L.push([T,t])>=stop)break;continue;}
  const m=(v)=>(v[0]+v[1])/2n;
  if(T[1]-T[0]>=t[1]-t[0]){const a=m(T);todo.push([[T[0],a],t,z+1],[[a,T[1]],t,z+1]);}
  else{const a=m(t);todo.push([T,[t[0],a],z+1],[T,[a,t[1]],z+1]);}
 }
 return {n,d,L};
}

const expect=[[[1121,14],[2297,19]],[[2053,16],[6071,18]]];
const TI=[[H0[0],ratI(499,1000)[1]],[ratI(499,1000)[0],S/2n]];
for(let region=0;region<2;region++)for(let j=0;j<2;j++){
 const z=subPhase([TI[region],[0n,ratI(27,100)[1]]],j,32,1);
 if(z.L.length||JSON.stringify([z.n,z.d])!==JSON.stringify(expect[region][j]))throw Error("unresolved or changed chart "+region+","+j);
 console.log(JSON.stringify([region,j,z.n,z.d,z.L.length]));
}
