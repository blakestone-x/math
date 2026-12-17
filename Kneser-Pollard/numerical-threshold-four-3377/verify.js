// Run: node verify.js
// For Theorems 1 and 2. Integer bit masks and exact small-integer arithmetic.
// Translating A,B independently corresponds to translating C by minus their sum.
// Exchange of A,B also preserves everything. Only A,B are normalized; C is free.
// Starting at the maximizing C, enumerate all mismatches whose total cost is < D,
// including zero-cost ties. Each branch is pruned only for nonpositive defect.
function test(mod,t=4){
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
  const sets=elems.map((_,s)=>s).filter(s=>sz[s]>=t&&shift[s].every(v=>v>=s));
  const periods=elems.map((_,s)=>s).filter(s=>stab[s]===s&&t%sz[s]);
  const core=[];
  for(const H of periods){
    const cosets=[...new Set(shift[H])],u=t%sz[H];
    // Under the claimed strict bounds, retained cosets have >u points,
    // and absent cosets <u; all candidate periods are tested.
    core[H]=elems.map((_,a)=>cosets.reduce((s,X)=>sz[a&X]>u?s|X:s,0));
  }
  function bound(U,V,W,M,h){
    for(const x of idx){
      const d=sz[U&shift[neg[V]][opp[x]]];
      if((W>>x)&1?d>M:d<M+h)return false;
    }
    return true;
  }
  const stat={group:mod.join("x"),pairs:0,positive:0,pairSmall:0,pairHole:0,trioLarge:0,trioSmall:0,trioHole:0};
  for(let i=0;i<sets.length;i++)for(let j=i;j<sets.length;j++){
    stat.pairs++;
    const A=sets[i],B=sets[j],a=sz[A],b=sz[B],r=idx.map(()=>0);
    for(const x of elems[A])for(const y of elems[B])r[plus[x][y]]++;
    const D=t*(a+b-t)-r.reduce((z,c)=>z+Math.min(t,c),0);
    if(D<=0)continue;
    stat.positive++;
    const X=idx.reduce((z,g)=>r[g]>=t?z|(1<<g):z,0), H=stab[X],h=sz[H];
    if(!X||r.includes(t)||t%h===0)throw Error("gap");
    const U=core[H][A],V=core[H][B],L=sz[A&~U]+sz[B&~V],E=sz[U&~A]+sz[V&~B],u=t%h,M=t-u;
    if(!bound(U,V,neg[end^X],M,h)||sz[X]!==sz[U]+sz[V]-2*M-h||
       L>=u||h-E<=u||D>(u-L)*(h-E-u))throw Error("pair");
    if(h<t){
      stat.pairSmall++;
      if(E)stat.pairHole++;
      if(t===4&&(h!==3||D!==2-E))throw Error("pair hole");
    }
    function trio(C,F){
      const sigma=a+b+sz[C]-N;
      const T=elems[C].reduce((v,z)=>v+r[opp[z]],0);
      if(t*(sigma-t)-T!==F)throw Error("defect");
      for(const K of periods){
        const k=sz[K],U=core[K][A],V=core[K][B],W=core[K][C],u=t%k,M=t-u;
        if(!U||!V||!W||stab[U]!==K||stab[V]!==K||stab[W]!==K||sz[U]+sz[V]+sz[W]!==N+2*M+k)continue;
        const L=sz[A&~U]+sz[B&~V]+sz[C&~W],E=sz[U&~A]+sz[V&~B]+sz[W&~C];
        if(L>=u||k-E<=u||F>(u-L)*(k-E-u))continue;
        if(!bound(U,V,W,M,k)||!bound(V,W,U,M,k)||!bound(W,U,V,M,k))continue;
        const T0=elems[W].reduce((v,z)=>v+sz[U&shift[neg[V]][opp[z]]],0);
        if(T0!==M*(M+k))continue;
        if(k<t){
          stat.trioSmall++;
          if(E)stat.trioHole++;
          if(t===4){
            if(k!==3||F!==2-E)throw Error("trio hole");
            for(const [P,Q,R,Z] of [[U,V,W,C],[V,W,U,A],[W,U,V,B]])
              for(const z of elems[R&~Z])if(sz[P&shift[neg[Q]][opp[z]]]!==3)throw Error("missing point");
          }
        }else stat.trioLarge++;
        return;
      }
      throw Error(JSON.stringify([mod,t,A,B,C,F,T]));
    }
    function branch(C,F,start){
      if(sz[C]>=t)trio(C,F);
      for(let z=start;z<N;z++){
        const left=F-Math.abs(r[opp[z]]-t);
        if(left>0)branch(C^(1<<z),left,z+1);
      }
    }
    branch(neg[end^X],D,0);
  }
  return stat;
}
const moduli=[[1],[2],[3],[4],[2,2],[5],[6],[7],[8],[2,4],[2,2,2],[9],[3,3],[10],[11],[12],[2,6],[13],[14],[15]];
const outputs=moduli.map(m=>test(m)).map(row=>JSON.stringify(row)).join("\n");
globalThis.console?.log(outputs);
outputs;