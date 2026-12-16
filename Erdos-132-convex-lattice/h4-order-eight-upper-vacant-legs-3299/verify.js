"use strict";
// Finite upper bound: real edges must lie in E, but E itself need not be a metric graph.
function chart(n) {
 const h=4, R=8, b=2;
 const N=R+2*(h-1), arr=k=>Array.from({length:k},(_,i)=>i), last=x=>x.at(-1);
 const rows=arr(h).map(c=>c===0?[arr(R).filter(x=>!(x%2)),arr(R).filter(x=>x%2)]:[[R+2*c-2],[R+2*c-1]]);
 const ring=[...rows.flatMap(r=>r[0]), ...rows.flatMap(r=>r[1])];
 const J=arr(h).map(g=>[0,1].map(t=>[last(rows[g][t]),rows[(g+1)%h][g===h-1?t^1:t][0]]));
 const pair=(a,b)=>Math.min(a,b)+"/"+Math.max(a,b), W=new Map();
 J.forEach((r,g)=>r.forEach(([a,b],t)=>W.set(pair(a,b),[g,t])));
 const diam=(a,b)=>a<R&&b<R&&Math.abs(a-b)===1||a>=R&&b>=R&&a!==b&&((a-R)>>1)===((b-R)>>1);
 const next=(x,s)=>ring[(ring.indexOf(x)+s+N)%N];
 const choose=(A,k)=>k===0?[[]]:A.flatMap((x,i)=>choose(A.slice(i+1),k-1).map(o=>[x,...o]));
 function counts(k,e) {return k===0?(e===0?[[]]:[]):[1,2].flatMap(n=>counts(k-1,e-n).map(C=>[n,...C]));}
 function connected(M,E) {
  const seen=new Set([0]);
  for(const u of seen)for(const[a,b]of E)if(a===u)seen.add(b);else if(b===u)seen.add(a);
  return seen.size===M;
 }
 function cap(F,e,t){for(const i of e)if(t.includes(i)){const a=F[e.find(x=>x!==i)],b=F[t.find(x=>x!==i)],u=F[i];if(a.u!==undefined&&b.u===a.u&&u.g!==undefined)return false;}return true;}
 function tree(M,E,F,i=0,L=[]){
  if(L.length===M-1)return connected(M,L)?L:null;
  for(;i<=E.length-(M-1-L.length);i++)if(L.every(x=>cap(F,x,E[i]))){
   const z=tree(M,E,F,i+1,[...L,E[i]]);if(z)return z;
  }
  return null;
 }
 const stats={};
 for(const q of arr(h)){
  const e=n-N-(h-q)-2*q;if(e<4||e>8)continue;
  const st=stats[q]={layouts:0,connected:0,admissible:0};
  for(const oc of choose(arr(h),q)){
   const va=arr(h).filter(g=>!oc.includes(g));
   for(const m of choose(va.flatMap(g=>[2*g,2*g+1]),b)){
    const eligible=[...new Set(m.flatMap(x=>[J[x>>1][x&1][0],J[x>>1][(x&1)^1][1]]))].sort((x,y)=>x-y);
    for(const centers of choose(eligible,4))for(const C of counts(4,e))for(const w of arr(1<<va.length)){
     const sel=g=>va.includes(g)?((w>>va.indexOf(g))&1):-1;
     const good=(g,t)=>sel(g)<0||sel(g)===t;
     if([1,R-2].some(p=>{
      const g=J.findIndex(j=>j.some(A=>A.includes(p)));
      const t=J[g].findIndex(A=>A.includes(p));
      return !centers.includes(p)&&sel(g)>=0&&sel(g)!==t;
     }))continue;
     st.layouts++;
     const nomin=(u,s)=>{const v=next(u,s), z=W.get(pair(u,v));if(!z)return ring.filter(w=>diam(u,w)&&diam(v,w));const[g,t]=z;return good(g,t)?[]:J[g][t^1];};
     const F=[];
     ring.forEach(u=>{
      const k=C[centers.indexOf(u)]??0;
      for(let i=0;i<k;i++)F.push({u,sup:[u],s:k===1?[-1,+1]:i===0?[-1]:[+1]});
      const z=W.get(pair(u,next(u,+1))); if(z&&sel(z[0])===z[1])F.push({g:z[0],sup:J[z[0]][z[1]]});
     });
     if(F.length!==e+va.length)throw Error(JSON.stringify({F,J,e,N,u:centers}));
     const poss=(u,v)=>u.g!==undefined?v.sup.some(x=>J[u.g][sel(u.g)^1].includes(x)):u.s.some(s=>nomin(u.u,s).some(x=>v.sup.includes(x)));
     const E=choose(arr(F.length),2).filter(([i,j])=>poss(F[i],F[j])&&poss(F[j],F[i]));
     if(!connected(F.length,E))continue;
     st.connected++;
     const T=tree(F.length,E,F);if(!T)continue;
     st.admissible++;
    }
   }
  }
 }
 return stats;
}
function replay() {
 const rows = [];
 const expected = {25:[[560,0,0],[1272,2,0],[356,2,0],[8,0,0]],
                   26:[[140,0,0],[848,0,0],[534,0,0],[32,0,0]]};
 for (const n of [25,26]) for (const [q,r] of Object.entries(chart(n))) {
   const values=[r.layouts,r.connected,r.admissible];
   if(values.join(",")!==expected[n][q].join(",")||r.admissible!==0)throw Error(JSON.stringify({n,q,r}));
   rows.push([n,q,...values].join(" "));
 }
 return ["n q layouts connected admitted",...rows].join("\n")+"\n";
}
if (typeof console !== "undefined") console.log(replay().trimEnd());
