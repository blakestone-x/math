let tests=0, unary=0, sep=0, splits=0;
const M=3; // Reduced scale for geometry only; not a replay of the quota theorem.
for(let L=5;L<=24;L++) {
  const n=6*L+1,b=3*L,h=4;
  for(let x=1;x<=L;x++) for(let y=1;y<=L;y++) {
    const z=[2*L-x,2*L+x,4*L+1-y,4*L+1+y];
    const A=Array.from({length:n},(_,i)=>i+1).filter(a=>!z.includes(a));
    for(let K=M;K<=A.length-M;K++) {
      const lo=K-M,hi=K+M+h;
      const local=z.filter(a=>lo<=a&&a<=hi);
      const P=z.filter(a=>a<A[K-1]),p=P.length;
      const direct=A.slice(0,K).reduce((a,v)=>a+v,0);
      if(2*direct!==(K+p)*(K+p+1)-2*P.reduce((a,v)=>a+v,0)) throw Error("prefix");
      tests++;
      if(lo<=b&&b<=hi) {
        if(!(b-M-h<=K&&K<=b+M)) throw Error("separator");
        sep++;
        if(local.some(a=>a<=b)&&local.some(a=>a>b)) splits++;
      } else if(local.length) {
        const j=Number(local[0]>b);
        if(local.some(a=>Number(a>b)!==j)||Number(A[K-1]>b)!==j) throw Error("slab");
        if(j===1&&P.filter(a=>a<=b).reduce((a,v)=>a+v,0)!==4*L) throw Error("prefix slab total");
        unary++;
      }
    }
  }
}
console.log({tests,unary,sep,splits});
// {tests:500440, unary:164830, sep:53570, splits:4260}
