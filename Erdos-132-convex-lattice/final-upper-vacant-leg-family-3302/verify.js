"use strict";
function chart(n,q){
 const h=5,R=8,N=16,e=n-21-q,b=3, ar=k=>Array.from({length:k},(_,i)=>i), choose=(A,k)=>k===0?[[]]:A.flatMap((x,i)=>choose(A.slice(i+1),k-1).map(L=>[x,...L]));
 const row=[[[0,2,4,6],[1,3,5,7]],...ar(4).map(i=>[[8+2*i],[9+2*i]])];
 const O=[...row.flatMap(A=>A[0]),...row.flatMap(A=>A[1])];
 const J=ar(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]]));
 const wedge=new Map(),key=(a,b)=>Math.min(a,b)+"/"+Math.max(a,b);
 J.forEach((A,g)=>A.forEach(([a,b],t)=>wedge.set(key(a,b),[g,t])));
 const diam=(a,b)=>a<8&&b<8&&Math.abs(a-b)===1||a>=8&&b>=8&&a!==b&&((a-8)>>1)===((b-8)>>1);
 const next=(u,s)=>O[(O.indexOf(u)+s+N)%N];
 function assignments(A,i,left,C){
   if(i===A.length)return !left?[C]:[];
   return ar(left+1).flatMap(j=>assignments(A,i+1,left-j,{...C,[A[i]]:j}));
 }
 function components(F,E){
  const remain=new Set(ar(F.length));let count=0;
  for(const u of remain){count++;remain.delete(u);const seen=new Set([u]);for(const v of seen)for(const[a,b]of E){
    const w=a===v?b:b===v?a:-1;if(remain.has(w)){remain.delete(w);seen.add(w);}
  }}
  return count;
 }
 let layouts=0,admitted=0;
 for(const oc of choose(ar(h),q)){
  const vac=ar(h).filter(g=>!oc.includes(g));
  for(const flags of choose(vac.flatMap(g=>[2*g,2*g+1]),b)){
   const damage=flags.map(x=>[J[x>>1][x&1][0],J[x>>1][(x&1)^1][1]]),A=[...new Set(damage.flat())];
   for(const C of assignments(A,0,e,{})){
    const viable=A.filter(u=>C[u]>=2||C[u]===1&&u!==1&&u!==6);
    for(let k=3;k<=viable.length;k++)for(const K of choose(viable,k)){
     const short=[], occupiedLoss=new Set();let fail=false;
     for(const u of K.filter(u=>u>=8&&C[u]===1)){
      const m=flags.filter((_,i)=>damage[i].includes(u));
      if(m.length!==1){fail=true;break;}
      const g=J.findIndex((A,i)=>i!==(m[0]>>1)&&A.some(B=>B.includes(u)));
      if(g<0){fail=true;break;}
      if(oc.includes(g)){occupiedLoss.add(g);continue;}
      if(flags.some(x=>(x>>1)===g)){fail=true;break;}
      short.push([u,g,J[g].findIndex(A=>A.includes(u))]);
     }
     if(fail||short.some(([_,g,t])=>short.some(([_,h,s])=>g===h&&t!==s)))continue;
     for(const w of ar(1<<vac.length)){
      const sel=g=>oc.includes(g)?-1:((w>>vac.indexOf(g))&1);
      const idle=O.filter(u=>(u>=8||u===1||u===6)&&!C[u]&&J.every((A,g)=>!A.some((S,t)=>S.includes(u)&&(oc.includes(g)||sel(g)===t)))).length;
      let directLoss=0;
      for(const g of vac){
       const z=flags.flatMap((x,i)=>(x>>1)===g?[i]:[]);
       if(z.length===2&&([0,1].some(i=>K.includes(J[g][0][i])&&K.includes(J[g][1][i]))||J[g][sel(g)^1].some(u=>K.includes(u))))directLoss++;
       if(z.length===1&&damage[z[0]].some(u=>K.includes(u)&&J[g][sel(g)^1].includes(u)))directLoss++;
      }
      const allowance=k-4+b-idle-directLoss-occupiedLoss.size;
      if(allowance<=1)continue;
      layouts++;
      const F=[...A.flatMap(u=>ar(C[u]).map(i=>({u,sup:[u],s:C[u]===1?[-1,1]:i===0?[-1]:i===C[u]-1?[1]:[]}))),...vac.map(g=>({g,sup:J[g][sel(g)]}))];
      function nom(a,b){
       if(a.g!==undefined)return b.sup.some(p=>J[a.g][sel(a.g)^1].includes(p));
       return a.s.some(s=>{
        const v=next(a.u,s),z=wedge.get(key(a.u,v));
        if(!z)return b.sup.some(p=>diam(a.u,p)&&diam(v,p));
        const[g,t]=z;
        return !oc.includes(g)&&sel(g)!==t&&b.sup.some(p=>J[g][t^1].includes(p));
       });
      }
      const bad=(a,b)=>a.u!==undefined&&b.g!==undefined&&short.some(([u,g,t])=>u===a.u&&g===b.g&&sel(g)!==t);
      const E=choose(ar(F.length),2).filter(([i,j])=>nom(F[i],F[j])&&nom(F[j],F[i])&&!bad(F[i],F[j])&&!bad(F[j],F[i]));
      if(components(F,E)<allowance)admitted++;
     }
    }
   }
  }
 }
 return [n,q,e,layouts,admitted];
}
function replay(){
 const rows=[[25,0],[25,1],[26,0],[26,1],[26,2]].map(([n,q])=>chart(n,q));
 const want=[110,4,714,84,0];
 if(rows.some((A,i)=>A[3]!==want[i]||A[4]!==0))throw Error(JSON.stringify(rows));
 return ["n q e charts admitted",...rows.map(x=>x.join(" "))].join("\n")+"\n";
}
if(typeof console!=="undefined") console.log(replay().trimEnd());
