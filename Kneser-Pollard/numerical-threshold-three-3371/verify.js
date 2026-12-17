// Run: node verify.js
// For Theorems 1 and 3. Integer bit masks and exact small-integer arithmetic.
// Translating A,B independently corresponds to translating C by minus their sum.
// Exchange of A,B also preserves everything. Only A,B are normalized; C is free.
// Starting at the maximizing C, enumerate all mismatches whose total cost is < D,
// including zero-cost ties. Each branch is pruned only for nonpositive defect.
function test(mod){
  const N=mod.reduce((x,y)=>x*y,1), end=(1<<N)-1;
  const idx=Array.from({length:N},(_,i)=>i);
  const plus=idx.map(i=>idx.map(j=>{
    let k=0, f=1;
    for(const p of mod){k+=f*((Math.floor(i/f)+Math.floor(j/f))%p);f*=p;}
    return k;
  }));
  const opp=idx.map(i=>plus[i].indexOf(0));
  const elems=Array.from({length:end+1},(_,s)=>idx.filter(i=>s&(1<<i)));
  const sz=elems.map(z=>z.length);
  const shift=elems.map(z=>idx.map(i=>z.reduce((x,j)=>x|(1<<plus[i][j]),0)));
  const stab=shift.map((row,i)=>idx.reduce((s,x)=>row[x]===i?s|(1<<x):s,0));
  const neg=elems.map(z=>z.reduce((s,x)=>s|(1<<opp[x]),0));
  const sets=elems.map((_,s)=>s).filter(s=>sz[s]>=3&&shift[s].every(v=>v>=s));
  const periods=elems.map((_,s)=>s).filter(s=>sz[s]>3&&stab[s]===s);
  const core=[];
  for(const H of periods){
    const cosets=[...new Set(shift[H])];
    core[H]=elems.map((_,a)=>cosets.reduce((s,X)=>sz[a&X]>3?s|X:s,0));
  }
  const sum=(A,B)=>elems[A].reduce((v,x)=>v|shift[B][x],0);
  const stat={group:mod.join("x"),pairs:0,positive:0,pair2:0,trioCore:0,trio2:0};
  for(let i=0;i<sets.length;i++)for(let j=i;j<sets.length;j++){
    stat.pairs++;
    const A=sets[i],B=sets[j],a=sz[A],b=sz[B],r=idx.map(()=>0);
    for(const x of elems[A])for(const y of elems[B])r[plus[x][y]]++;
    const D=3*(a+b-3)-r.reduce((z,c)=>z+Math.min(3,c),0);
    if(D<=0)continue;
    stat.positive++;
    const X=idx.reduce((z,g)=>r[g]>=3?z|(1<<g):z,0), H=stab[X],h=sz[H];
    if(!X||r.includes(3)||h===1||h===3)throw Error("gap");
    if(h===2){
      stat.pair2++;
      if(D!==1||(stab[A]&H)!==H||(stab[B]&H)!==H)throw Error("2-period");
    }else{
      const U=core[H][A],V=core[H][B],L=sz[A&~U]+sz[B&~V],E=sz[U&~A]+sz[V&~B];
      if(sum(U,V)!==X||sz[X]!==sz[U]+sz[V]-h||L>=3||h-E<=3||D>(3-L)*(h-E-3))
        throw Error("pair");
    }
    function trio(C,F){
      const sigma=a+b+sz[C]-N;
      const T=elems[C].reduce((t,z)=>t+r[opp[z]],0);
      if(3*(sigma-3)-T!==F)throw Error("defect");
      if(sigma===6&&T===8&&sz[stab[A]]===2&&stab[A]===stab[B]&&stab[A]===stab[C]){
        for(const [P,Q,R] of [[A,B,C],[B,C,A],[C,A,B]])for(const x of idx){
          const d=sz[P&shift[neg[Q]][opp[x]]];
          if((R>>x)&1?d>2:d<4)throw Error("degree");
        }
        stat.trio2++;return;
      }
      for(const K of periods){
        const k=sz[K],U=core[K][A],V=core[K][B],W=core[K][C];
        if(!U||!V||!W||stab[U]!==K||stab[V]!==K||stab[W]!==K||sz[U]+sz[V]+sz[W]!==N+k)continue;
        const L=sz[A&~U]+sz[B&~V]+sz[C&~W],E=sz[U&~A]+sz[V&~B]+sz[W&~C];
        if(L>=3||k-E<=3||F>(3-L)*(k-E-3))continue;
        if(sum(U,V)!==neg[end^W]||sum(U,W)!==neg[end^V]||sum(V,W)!==neg[end^U])continue;
        stat.trioCore++;return;
      }
      throw Error(JSON.stringify([mod,A,B,C,F,T]));
    }
    function branch(C,F,start){
      if(sz[C]>=3)trio(C,F);
      for(let z=start;z<N;z++){
        const left=F-Math.abs(r[opp[z]]-3);
        if(left>0)branch(C^(1<<z),left,z+1);
      }
    }
    branch(neg[end^X],D,0);
  }
  return stat;
}
const moduli=[[1],[2],[3],[4],[2,2],[5],[6],[7],[8],[2,4],[2,2,2],[9],[3,3],[10],[11],[12],[2,6],[13],[14]];
const outputs=moduli.map(test).map(row=>JSON.stringify(row)).join("\n");
globalThis.console?.log(outputs);
outputs;