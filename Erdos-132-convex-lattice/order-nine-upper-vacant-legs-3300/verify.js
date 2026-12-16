"use strict";
function check() {
  const ar=n=>Array.from({length:n},(_,i)=>i), last=A=>A.at(-1);
  const choose=(A,k)=>k===0?[[]]:A.flatMap((x,i)=>choose(A.slice(i+1),k-1).map(t=>[x,...t]));
  const rows=[[[0,2,4,6,8],[1,3,5,7]], ...ar(4).map(i=>[[9+2*i],[10+2*i]])];
  const ring=[...rows.flatMap(A=>A[0]),...rows.flatMap(A=>A[1])], N=ring.length;
  const J=ar(5).map(g=>[0,1].map(t=>[last(rows[g][t]),rows[(g+1)%5][g===4?t^1:t][0]]));
  const jumps=new Map(), key=(a,b)=>Math.min(a,b)+"/"+Math.max(a,b);
  J.forEach((A,g)=>A.forEach(([a,b],t)=>jumps.set(key(a,b),[g,t])));
  const diam=(a,b)=>a<9&&b<9&&Math.abs(a-b)===1||a>=9&&b>=9&&a!==b&&((a-9)>>1)===((b-9)>>1);
  const next=(u,s)=>ring[(ring.indexOf(u)+s+N)%N];
  function isConnected(F,E) {
    const seen=new Set([0]);
    for(const x of seen) for(const [a,b] of E) {if(a===x)seen.add(b);else if(b===x)seen.add(a);}
    return seen.size===F.length;
  }
  let layouts=0, preceding=0, after=0;
  for(const flags of choose(ar(10),3)){
    const damage=flags.map(x=>[J[x>>1][x&1][0],J[x>>1][(x&1)^1][1]]);
    const candidates=[...new Set(damage.flat())].filter(x=>x!==1&&x!==7).sort((a,b)=>a-b);
    for(const C of choose(candidates,4)){
      const short=[];
      for(const u of C.filter(x=>x>=9)){
        const at=flags.filter((_,i)=>damage[i].includes(u));
        if(at.length!==1)break;
        const other=J.findIndex((A,g)=>g!==(at[0]>>1)&&A.some(X=>X.includes(u)));
        if(other<0||flags.some(x=>(x>>1)===other))break;
        short.push([u,other,J[other].findIndex(A=>A.includes(u))]);
      }
      if(short.length!==C.filter(x=>x>=9).length)continue;
      if(short.some(([_,g,t])=>short.some(([_,h,s])=>h===g&&s!==t)))continue;
      for(const S of ar(32)){
        const sel=g=>(S>>g)&1;
        if(!J[0][sel(0)].includes(7)||!J[4][sel(4)].includes(1))continue;
        layouts++;
        const F=[...C.map(u=>({u,sup:[u]})),...ar(5).map(g=>({g,sup:J[g][sel(g)]}))];
        function canBad(u,v,s){
          const w=next(u,s),z=jumps.get(key(u,w));
          if(!z)return v.sup.some(p=>diam(u,p)&&diam(w,p));
          const [g,t]=z;
          return sel(g)!==t&&v.sup.some(p=>J[g][t^1].includes(p));
        }
        const nomination=(a,b)=>a.g===undefined
             ?canBad(a.u,b,-1)||canBad(a.u,b,+1)
             :b.sup.some(p=>J[a.g][sel(a.g)^1].includes(p));
        const E=choose(ar(F.length),2).filter(([i,j])=>nomination(F[i],F[j])&&nomination(F[j],F[i]));
        if(isConnected(F,E))preceding++;
        const forbidden=(a,b)=>a.u!==undefined&&b.g!==undefined&&short.some(([u,g,t])=>u===a.u&&g===b.g&&t!==sel(g));
        const remain=E.filter(([i,j])=>!forbidden(F[i],F[j])&&!forbidden(F[j],F[i]));
        if(isConnected(F,remain))after++;
      }
    }
  }
  if(layouts!==608||preceding!==104||after!==0)throw Error([layouts,preceding,after].join(" "));
  return "R9 h5 n26: "+layouts+" true-label layouts; "+preceding+" connected before long-side-contact exclusion; "+after+" connected after.\n";
}
if (typeof console !== "undefined") console.log(check().trimEnd());
