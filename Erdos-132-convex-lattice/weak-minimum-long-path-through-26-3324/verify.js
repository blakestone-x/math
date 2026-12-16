"use strict";
function scanSmall(){
 const rows=[];let total=0;
 for(let n=14;n<=24;n++)for(let R=8;R<=n;R++)for(let h=4;R+2*(h-1)<=n;h++)for(let B=0;B<h;B++){
  let T=h-B-1;
  for(let s=0;s<=B;s++)for(let b=0;b<=B;b++)for(let w=0;w<=B;w++)for(let i=0;i<=B;i++)for(let q=w?1:0;q<=h;q++)for(let f=0;f<=Math.min(h-q,B-s-b-w-i-1);f++){
   const j=h-q-f,a0=R+2*(h-1)+T;
   for(let x=0;x<=n-a0-2*q-j-i&&(q>0||x===0);x++)for(let y=0;y<=n-a0-2*q-x-j-i&&(T>0||y===0);y++){
    const e=n-a0-y-2*q-x-j-i,k=Math.min(e,T+s+2*b+w,Math.floor((e+2*s+2*b+w)/2)),U=w?(T===0?w:2*w-1):0,r=Math.min(e,Math.max(0,s-1)),C=(j>0||e>r)?1:0;
    const links=i===0||b<2&&(w<2||e===0)?0:i*Math.min(e+j,2),L=C+i-links-Math.min(i,i*(i-1)/2),v=k+b+s+2*i+U-(R-4)-L;
    total++;if(v>0)rows.push({n,R,h,B,T,s,b,w,i,q,f,j,e,x,y,k,L,v});
   }
  }
 }
 return {total,rows};
}
function chart(P){
 const {n,l:R,h,B,T,s,w,b,i,q,f,j,x,e}=P;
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
    const dj=new Set(arms.map(a=>a.g)).size,capArms=arms.filter(a=>longpivot(a.u)&&!arms.some(z=>z.g===a.g&&z.s===a.s&&z.t!==a.t));
    for(const flags of choose(vac.flatMap(g=>[2*g,2*g+1]),b)){
     const mapped=flags.map(z=>[J[z>>1][z&1][0],J[z>>1][(z&1)^1][1]]);
     for(const sw of choose(ar(R-3),s)){
      const swd=[...new Set(sw.flatMap(m=>[m+1,m+2]))].filter(u=>!strict(u)||sw.includes(u-2)&&sw.includes(u-1));
      const chi=capArms.filter(a=>!sw.includes(a.u===1?0:R-4)).length,strip=w-dj+chi;
      const damaged=[...new Set([...swd,...arms.map(a=>a.u),...mapped.flat()])], V=[...new Set([...damaged,...stars])];
      const counts=ass(V,0,e,{});
      for(const C of counts){
       const viable=V.filter(u=>C[u]>0&&(damaged.includes(u)||C[u]>=2));
       for(let k=0;k<=viable.length;k++)for(const K of choose(viable,k)){
        const ri=swd.filter(u=>strict(u)&&C[u]>0).length;
        if(k+b+strip+s+ri+2*i-(R-4)<=0)continue;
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
          const raw=k+b+strip+s+ri+2*i-(R-4)-idle-direct;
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
            return (os.includes(g)?arms.some(z=>z.g===g&&z.v===A.u):sel(g)!==t)&&B.sup.some(p=>J[g][t^1].includes(p));
           });
          };
          const deleteShort=(A,B)=>B.g!==undefined&&A.u!==undefined&&sh.some(([u,g,t])=>A.u===u&&B.g===g&&sel(g)!==t);
          const edges=choose(ar(F.length),2).filter(([i,j])=>!(F[i].u!==undefined&&strict(F[i].u))&&!(F[j].u!==undefined&&strict(F[j].u))&&nom(F[i],F[j])&&nom(F[j],F[i])&&!deleteShort(F[i],F[j])&&!deleteShort(F[j],F[i]));
          const par=ar(F.length),root=u=>{while(par[u]!==u)u=par[u];return u;};for(const [u,v]of edges)par[root(u)]=root(v);
          const cc=new Set(par.map(root)).size;
          if(raw>cc+i-pinLinks)charts.push({P,flip,slot,os,arms,flags,sw,C,K,empty,mask,idle,direct,raw,cc,pinLinks,verts:F.map(o=>o.u??("D"+o.g)),Ei:edges,edges:edges.map(o=>o.map(k=>F[k].u??"D"+F[k].g))});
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
 const {total,rows}=scanSmall(), want=[[[22,4,0,2,0,0,0,0,4],3872,0,0],[[23,4,0,2,0,0,0,0,5],11232,0,0],[[23,4,0,2,0,0,1,0,4],4560,0,0],[[23,5,0,2,0,1,0,0,1],4736,0,0],[[24,4,0,2,0,0,0,0,6],24640,0,0],[[24,4,0,2,0,0,1,0,5],12896,0,0],[[24,4,0,2,0,0,1,1,4],4560,0,0],[[24,4,0,2,0,0,2,0,4],1584,0,0],[[24,5,0,2,0,0,0,0,4],36000,0,0],[[24,5,0,2,0,1,0,0,2],24832,5,0],[[24,5,0,2,0,1,1,0,1],7424,0,0],[[24,5,0,3,0,0,0,0,3],180096,44,0],[[24,5,1,2,0,0,0,0,3],174656,26,0],[[24,5,2,1,0,0,0,0,3],60480,402,0],[[24,5,3,0,0,0,0,0,3],4608,148,0]];
 const expect=(x,msg)=>{if(!x)throw Error(msg);};
 expect(total===6471&&rows.length===17,"coarse sweep");
 const lines=[],special=[];
 for(const P of rows){
  const {n,R,h,T,s,b,w,i,q,f,j,e,x}=P;
  expect(R===8&&T===0&&P.y===0,"wrong residual active population");
  if(i===3){
   expect(n===24&&h===5&&s===0&&b===0&&w===0&&q===0&&e===0&&j===5&&P.v===1,"three-pin row");
   special.push("24 3 pins: isolated pins or triangle");continue;
  }
  if(w===2){
   expect(n===24&&h===5&&s===0&&b===0&&i===1&&q===1&&e===1&&j===4&&P.v===1,"two-arm row");
   special.push("24 2 arms: exceptional-pair or isolated-pin rebate");continue;
  }
  expect(i===0||i===1&&b===2&&w===0&&f===0,"pin chart scope");
  const z=chart({...P,l:R});
  const row=[[n,h,s,b,w,i,q,x,e],z.tested,z.graphs,z.charts.length];
  expect(JSON.stringify(row)===JSON.stringify(want[lines.length]),"row replay "+JSON.stringify(row));
  expect(z.charts.length===0,"unclosed chart");
  lines.push([...row[0],row[1],row[2],row[3]].join(" "));
 }
 expect(lines.length===15&&special.length===2,"residual counts");
 return ["coarse populations "+total+"; positive "+rows.length,
 "n h switches vacant-defects arm-defects pins occupied extra-cut-sites singles layouts graph-checked positive",...lines,...special.sort()].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
