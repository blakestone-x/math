// Run: node verify.js
// For Theorems 1 and 2. Integer bit masks and exact small-integer arithmetic.
// Translating A,B independently corresponds to translating C by minus their sum.
// Exchange of A,B also preserves everything. Only A,B are normalized; C is free.
// Starting at the maximizing C, enumerate all mismatches whose total cost is < D,
// including zero-cost ties. If X=G and D>0, then d=a+b-N>t. For |C|>=t,
// T>=d|C| implies F_t<=(t-|C|)(d-t)<=0. We can skip C in that case.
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
  const sets=elems.map((_,s)=>s).filter(s=>s&&shift[s].every(v=>v>=s));
  const periods=elems.map((_,s)=>s).filter(s=>stab[s]===s&&sz[s]>1);
  const core=[];
  for(const H of periods){
    const cosets=[...new Set(shift[H])];
    // Under the claimed inequalities every retained coset contains >u
    // points, every absent coset <u. All potential periods are enumerated.
    core[H]=Array.from({length:sz[H]},(_,u)=>u?Int32Array.from(elems,(_,a)=>
      cosets.reduce((s,X)=>sz[a&X]>u?s|X:s,0)):null);
  }
  function bound(U,V,W,M,h){
    for(const x of idx){
      const d=sz[U&shift[neg[V]][opp[x]]];
      if((W>>x)&1?d>M:d<M+h)return false;
    }
    return true;
  }
  const stat={group:mod.join("x"),pairs:0,positive:0,proper:0,pairSmall:0,
              biggerLowerPeriod:0,trios:0,trioSmall:0,trioBothErrors:0};
  function check(A,B,t,r,D,X){
    const a=sz[A],b=sz[B],H=stab[X],h=sz[H];
    const fail=s=>{throw Error(JSON.stringify([mod,A,B,t,s]));};
    if(!X||r.includes(t)||t%h===0)fail("gap");
    const u=t%h,M=t-u,U=core[H][u][A],V=core[H][u][B];
    const L=sz[A&~U]+sz[B&~V],E=sz[U&~A]+sz[V&~B];
    if(!bound(U,V,neg[end^X],M,h)||sz[X]!==sz[U]+sz[V]-2*M-h||
       L>=u||h-E<=u||D>(u-L)*(h-E-u))fail("pair");
    let T0=0,low=0;
    for(const x of idx){
      const full=sz[U&shift[neg[V]][x]];
      const cut=sz[(A&U)&shift[neg[B&V]][x]];
      if(!(X&(1<<x)))T0+=full;
      if((full>0)!==(cut>0)||(cut>0)!==(cut>=u)||(cut>=u)!==(r[x]>=u))fail("reduced level");
      if(r[x]>=u)low|=1<<x;
    }
    if(T0!==M*(M+h)||(stab[low]&H)!==H)fail("pair structure");
    if(stab[low]!==H)stat.biggerLowerPeriod++;
    if(h<t)stat.pairSmall++;
    if(X===end)return;
    stat.proper++;
    function trio(C,F){
      const sigma=a+b+sz[C]-N;
      const T=elems[C].reduce((v,z)=>v+r[opp[z]],0);
      if(t*(sigma-t)-T!==F)fail("defect");
      for(const K of periods){
        const k=sz[K],u=t%k,M=t-u;
        if(!u)continue;
        const U=core[K][u][A],V=core[K][u][B],W=core[K][u][C];
        if(!U||!V||!W||stab[U]!==K||stab[V]!==K||stab[W]!==K||sz[U]+sz[V]+sz[W]!==N+2*M+k)continue;
        const L=sz[A&~U]+sz[B&~V]+sz[C&~W],E=sz[U&~A]+sz[V&~B]+sz[W&~C];
        if(L>=u||k-E<=u||F>(u-L)*(k-E-u))continue;
        if(!bound(U,V,W,M,k)||!bound(V,W,U,M,k)||!bound(W,U,V,M,k))continue;
        const T0=elems[W].reduce((v,z)=>v+sz[U&shift[neg[V]][opp[z]]],0);
        if(T0!==M*(M+k))continue;
        stat.trios++;
        if(k<t)stat.trioSmall++;
        if(L&&E)stat.trioBothErrors++;
        return;
      }
      fail(["trio",C,F,T]);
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
  const r=idx.map(()=>0),hist=Array(N+1).fill(0);
  for(let i=0;i<sets.length;i++)for(let j=i;j<sets.length;j++){
    const A=sets[i],B=sets[j],a=sz[A],b=sz[B],m=Math.min(a,b);
    hist.fill(0);
    for(let z=0;z<N;z++){
      r[z]=sz[A&shift[neg[B]][z]];
      hist[r[z]]|=1<<z;
    }
    let X=end,T=0;
    for(let t=1;t<=m;t++){
      stat.pairs++;
      X&=~hist[t-1];T+=sz[X];
      const D=t*(a+b-t)-T;
      if(D>0){stat.positive++;check(A,B,t,r,D,X);}
    }
  }
  return stat;
}
const moduli=[[1],[2],[3],[4],[2,2],[5],[6],[7],[8],[2,4],[2,2,2],[9],[3,3],[10],[11],[12],[2,6],[13],[14],[15]];
const outputs=moduli.map(m=>test(m)).map(row=>JSON.stringify(row)).join("\n");
globalThis.console?.log(outputs);
outputs;