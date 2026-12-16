"use strict";
function coarse(){
 let counts={},out=[];
 for(let n of [25,26])for(let R=8;R<=n;R++)for(let h=4;R+2*(h-1)<=n;h++)for(let B=0;B<h;B++){
  const T=h-B-1;
  for(let b=0;b<=B;b++)for(let i=0;i<=B;i++)for(let w=0;w<=B;w++)for(let q=w?1:0;q<=h;q++)for(let f=0;f<=Math.min(h-q,B-b-i-w-2);f++){
   const j=h-q-f,a0=R+2*(h-1)+T;
   for(let x=0;x<=n-a0-2*q-j-i&&(q>0||x===0);x++)for(let y=0;y<=n-a0-2*q-j-i-x&&(T>0||y===0);y++){
    const a=a0+y,e=n-a-2*q-x-j-i;
    const k=Math.min(e,T+2*b+w+1,Math.floor((e+2*b+w+2)/2)),u=w?(T===0?w:2*w-1):0;
    const E=e+j,L=i===0?+(E>0):b<2&&(w<2||e===0)?i+ +(E>0)-Math.min(i,i*(i-1)/2):0;
    const excess=k+b+2*i+u+1-(R-4)-L;
    const key=[w,b,i].join(","),s=counts[key]??[0,0,-Infinity];s[0]++;s[1]+=+(excess>0);s[2]=Math.max(s[2],excess);counts[key]=s;
    if(excess>0)out.push({n,R,h,B,T,w,b,i,q,f,j,a,x,y,e,k,u,L,excess});
   }
  }
 }
 return {counts,out};
}
function chart(P){
 const {n,R,h,B,T,w,b,i,q,f,j,x,e}=P;
 const ar=m=>Array.from({length:m},(_,i)=>i),choose=(A,k)=>k===0?[[]]:A.flatMap((u,l)=>choose(A.slice(l+1),k-1).map(S=>[u,...S]));
 const star=R, start=R+(T===1?3:0), N=start+2*B;
 const charts=[];let tested=0,graphs=0;
 for(const flip of T===1?[0,1]:[0])for(const slot of T===1?ar(B+1):[0]){
  const row=[ar(2).map(t=>ar(R).filter(u=>(u&1)===t))];
  const tail=ar(B).map(l=>[[start+2*l],[start+2*l+1]]);
  if(T===1)tail.splice(slot,0,flip?[[star+1],[star,star+2]]:[[star,star+2],[star+1]]);
  row.push(...tail);
  const O=[...row.flatMap(X=>X[0]),...row.flatMap(X=>X[1])];
  const J=ar(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]]));
  const Dmate=(u,v)=>(u<R&&v<R&&Math.abs(u-v)===1)||(T===1&&u>=R&&v>=R&&u<start&&v<start&&Math.abs(u-v)===1)||(u>=start&&v>=start&&u!==v&&((u-start)>>1)===((v-start)>>1));
  const key=(u,v)=>[u,v].sort((a,b)=>a-b).join("/"),W=new Map();
  J.forEach((A,g)=>A.forEach(([u,v],t)=>W.set(key(u,v),[g,t])));
  const strict=u=>u<R&&u>=2&&u<=R-3,longpivot=u=>u===1||u===R-2,ispivot=u=>(T===1&&u===star+1)||longpivot(u),terminal=u=>u>=start||ispivot(u);
  const stars=T===1?[star+1]:[];
  function ass(A,j,l,C){return j===A.length?l===0?[C]:[]:ar(l+1).flatMap(k=>ass(A,j+1,l-k,{...C,[A[j]]:k}));}
  for(const os of choose(ar(h),q)){
   const vac=ar(h).filter(g=>!os.includes(g));
   for(const arms of choose(os.flatMap(g=>[0,1].flatMap(s=>[0,1].map(t=>({g,s,t,u:J[g][t^1][s],v:J[g][t][s]})))),w)){
    const dj=new Set(arms.map(a=>a.g)).size,chi=arms.filter(a=>longpivot(a.u)&&!arms.some(z=>z.g===a.g&&z.s===a.s&&z.t!==a.t)).length;
    const strip=w-dj+chi;
    for(const flags of choose(vac.flatMap(g=>[2*g,2*g+1]),b)){
     const mapped=flags.map(z=>[J[z>>1][z&1][0],J[z>>1][(z&1)^1][1]]);
     for(let sw=0;sw<=R-4;sw++){
      const swd=[sw+1,sw+2].filter(u=>!strict(u));
      const damaged=[...new Set([...swd,...arms.map(a=>a.u),...mapped.flat()])], V=[...new Set([...damaged,...stars])];
      const counts=ass(V,0,e,{});
      for(const C of counts){
       const viable=V.filter(u=>C[u]>0&&(damaged.includes(u)||C[u]>=2)&&(!longpivot(u)||C[u]>=2||swd.includes(u)));
       for(let k=0;k<=viable.length;k++)for(const K of choose(viable,k)){
        if(k+b+strip+1+2*i-(R-4)<=0)continue;
        const sh=[];let bad=false;
        for(const u of K.filter(u=>C[u]===1)){
         const broken=[...flags.flatMap((a,j)=>mapped[j].includes(u)?[a>>1]:[]),...arms.filter(a=>a.u===u).map(a=>a.g),...(swd.includes(u)?[-1]:[])];
         if((u>=start||longpivot(u))&&broken.length>=2){bad=true;break;}
         if(u>=start&&broken.length===1){
          const other=J.findIndex((Q,g)=>g!==broken[0]&&Q.some(X=>X.includes(u)));
          if(other<0||flags.some(a=>(a>>1)===other)){bad=true;break;}
          if(vac.includes(other))sh.push([u,other,J[other].findIndex(X=>X.includes(u))]);
         }
         if(longpivot(u)&&broken.length===1&&broken[0]===-1){
          const other=J.findIndex(A=>A.some(X=>X.includes(u)));
          if(flags.some(a=>(a>>1)===other)){bad=true;break;}
          if(vac.includes(other))sh.push([u,other,J[other].findIndex(X=>X.includes(u))]);
         }
        }
        if(bad||sh.some(([u,g,t])=>sh.some(([v,h,s])=>g===h&&t!==s)))continue;
        for(const empty of choose(vac,f)){
         const full=vac.filter(g=>!empty.includes(g));
         for(const mask of ar(1<<full.length)){
          ++tested;
          const sel=g=>full.includes(g)?(mask>>full.indexOf(g))&1:-1;
          const idle=O.filter(u=>(u>=start||longpivot(u))&&!C[u]&&J.every((P,g)=>!P.some((X,t)=>X.includes(u)&&(os.includes(g)||sel(g)===t)))).length;
          let direct=0;
          for(const g of vac){
           const d=flags.flatMap((z,j)=>g===(z>>1)?[j]:[]);
           if(d.length===2&&([0,1].some(s=>K.includes(J[g][0][s])&&K.includes(J[g][1][s]))||sel(g)>=0&&J[g][sel(g)^1].some(u=>K.includes(u))))direct++;
           if(d.length===1&&sel(g)>=0&&mapped[d[0]].some(u=>K.includes(u)&&J[g][sel(g)^1].includes(u)))direct++;
          }
          const raw=k+b+strip+1+2*i-(R-4)-idle-direct;
          const E0=e+full.length;
          let pinLinks=0;
          if(i){
           const x=vac.find(g=>flags.filter(z=>(z>>1)===g).length===2);
           if(x!==undefined)pinLinks=empty.includes(x)?Math.min(e,2):1;
           if(w>=2)pinLinks=2;
          }
          if(raw<= +(E0>0)+i-pinLinks)continue;
          ++graphs;
          const F=[...V.flatMap(u=>ar(C[u]).map(() =>({u,sup:[u]}))),...full.map(g=>({g,sup:J[g][sel(g)]}))];
          const nom=(A,B)=>{
           if(A.g!==undefined)return B.sup.some(v=>J[A.g][sel(A.g)^1].includes(v));
           return [-1,1].some(s=>{
            const v=O[(O.indexOf(A.u)+s+N)%N],z=W.get(key(A.u,v));
            if(!z)return B.sup.some(p=>Dmate(A.u,p)&&Dmate(v,p));
            const [g,t]=z;
            return (os.includes(g)||sel(g)!==t)&&B.sup.some(p=>J[g][t^1].includes(p));
           });
          };
          const deleteShort=(A,B)=>B.g!==undefined&&A.u!==undefined&&sh.some(([u,g,t])=>A.u===u&&B.g===g&&sel(g)!==t);
          const edges=choose(ar(F.length),2).filter(([i,j])=>nom(F[i],F[j])&&nom(F[j],F[i])&&!deleteShort(F[i],F[j])&&!deleteShort(F[j],F[i]));
          const par=ar(F.length),root=u=>{while(par[u]!==u)u=par[u];return u;};for(const [u,v]of edges)par[root(u)]=root(v);
          const cc=new Set(par.map(root)).size;
          if(raw>cc+i-pinLinks)charts.push({P,flip,slot,os,arms,flags,sw,C,K,empty,mask,idle,direct,raw,cc,pinLinks,edges:edges.map(o=>o.map(k=>F[k].u??"D"+F[k].g))});
         }
        }
       }
      }
     }
    }
   }
  }
 }
 return {tested,graphs,charts};
}

function replay(){
 const {out}=coarse(), want=[[[25,5,8,0,2,0,0,1,0,3],1024,0,0],[[25,5,8,0,1,1,0,1,0,3],20672,0,0],[[25,5,8,0,0,1,1,0,0,3],22656,0,0],[[25,5,8,0,0,2,0,0,0,4],489792,208,0],[[25,5,8,0,0,2,0,1,0,3],238304,120,0],[[25,6,8,0,0,2,1,0,0,0],21120,0,0],[[26,5,8,1,0,1,0,0,0,4],27456,0,0],[[26,5,8,0,2,0,0,1,0,4],3328,8,0],[[26,5,8,0,2,0,0,1,1,3],1024,0,0],[[26,5,8,0,2,0,0,2,0,3],2208,0,0],[[26,5,8,0,1,1,0,1,0,4],81952,22,0],[[26,5,8,0,1,1,0,1,1,3],20672,0,0],[[26,5,8,0,1,1,0,2,0,3],32096,0,0],[[26,5,8,0,0,1,1,0,0,4],38464,0,0],[[26,5,8,0,0,1,1,1,0,3],45376,0,0],[[26,5,8,0,0,2,0,0,0,5],1221632,1240,0],[[26,5,8,0,0,2,0,1,0,4],783424,1184,2],[[26,5,8,0,0,2,0,1,1,3],238304,120,0],[[26,5,8,0,0,2,0,2,0,3],133712,210,0],[[26,6,8,0,0,2,0,0,0,3],1480704,128,0],[[26,6,8,0,0,2,1,0,0,1],158720,10,0],[[26,6,8,0,0,2,1,1,0,0],43200,0,0],[[26,6,8,0,0,3,0,0,0,2],2255616,408,0],[[26,5,9,0,0,2,0,0,0,4],94144,0,0]];
 const lines=[],flags=[];
 const seen=[];
 for(const [j,P] of out.entries()){
  const key=[P.n,P.h,P.R,P.T,P.w,P.b,P.i,P.q,P.x,P.e];
  if(P.i&&(P.i!==1||P.w||P.f||P.b<1||P.b>2))throw Error("pin budget");
  if(P.y||P.R<8||P.R>9||P.T>1)throw Error("active order");
  const z=chart(P);
  const line=[key,z.tested,z.graphs,z.charts.length];
  if(JSON.stringify(line)!==JSON.stringify(want[j]))throw Error("row replay "+JSON.stringify(line));
  lines.push([...key,z.tested,z.graphs,z.charts.length].join(" "));
  for(const a of z.charts){
   if(P.n!==26||P.R!==8||P.h!==5||P.T||P.w||P.b!==2||P.i||P.q!==1||P.x||P.e!==4||
       a.cc!==1||a.raw!==2||a.empty.length||a.os.length!==1)throw Error("residual scope");
   const g=a.os[0],left=g===4;
   if((!left&&g!==0)||a.sw!==(left?0:4)||a.flags.join(",")!==(left?"6,7":"2,3")||a.mask!==(left?10:5))throw Error("residual marks");
   const pivot=left?1:6,other=left?15:9;
   if(a.C[pivot]!==1||a.C[other]!==1||Object.values(a.C).some(c=>c>1))throw Error("residual sites");
   const hits=a.edges.filter(edge=>edge.includes(pivot));
   if(hits.length!==1||!hits[0].includes(other))throw Error("residual neighbor");
   const vertices=Array.from(new Set(a.edges.flat()));
   if(vertices.length!==P.e+P.j)throw Error("relaxed graph coverage");
   const filtered=a.edges.filter(edge=>!edge.includes(pivot)||!edge.includes(other));
   const seenGraph=new Set();let cc=0;
   for(const u of vertices)if(!seenGraph.has(u)){
    cc++;const todo=[u];seenGraph.add(u);
    while(todo.length){
     const t=todo.pop();
     for(const [i,j] of filtered){
      if(i!==t&&j!==t)continue;
      const v=i===t?j:i;
      if(!seenGraph.has(v)){seenGraph.add(v);todo.push(v);}
     }
    }
   }
   if(cc!==2||a.raw>cc)throw Error("post-arm-clip graph");
   flags.push([g,pivot,other,cc].join(" "));
   seen.push(g);
  }
 }
 if(lines.length!==24||seen.sort().join(",")!=="0,4")throw Error("scope");
 return ["n h R T w b i q x singles layouts graph-checked relaxed-positive",...lines,
 "occupied-jump true-pivot other-support post-intact-arm-component-count",...flags].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
