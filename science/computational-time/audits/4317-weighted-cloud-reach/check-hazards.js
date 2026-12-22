// Exact checker; run with Node. Inputs are the 4311 family laws.
const hazard = function(families,N,word,denom) {
  const tables = new Map();
  function transition(state) {
    if (tables.has(state)) return tables.get(state);
    const old=state.split(",").map(Number);
    const rows=[new Map(),new Map()];
    function enumerate(level, oldCount, nextCount, weight) {
      if(level===old.length) {
        let j=nextCount.length-1;
        while (!nextCount[j]) --j;
        const gain=Number(j===old.length);
        const hist=[]; let remaining=N;
        for(;j>=0&&remaining>0;j--){
          const accepted=Math.min(nextCount[j],remaining);
          hist.push(accepted); remaining-=accepted;
        }
        const key=hist.join(",");
        rows[gain].set(key,(rows[gain].get(key)||0n)+weight);
        return;
      }
      if(oldCount===0) {
        const i=level+1;
        enumerate(i,old[i]||0,nextCount,weight); return;
      }
      for(const [bc,dc,p] of families){
        const j=old.length-1-level;
        nextCount[j]+=dc; nextCount[j+1]+=bc;
        enumerate(level,oldCount-1,nextCount,weight*p);
        nextCount[j]-=dc; nextCount[j+1]-=bc;
      }
    }
    enumerate(0,old[0],Array(old.length+1).fill(0),1n);
    tables.set(state,rows);
    return rows;
  }
  const weights = [...word].reduce((prev,gain)=>{
    const next=new Map();
    for(const [state,w] of prev) for(const [out,p] of transition(state)[gain]){
      next.set(out,(next.get(out)||0n)+w*p);
    }
    return next;
  },new Map([[String(N),1n]]));
  const total=[...weights.values()].reduce((a,b)=>a+b,0n);
  let rise=0n;
  for(const [state,w] of weights){
    for(const p of transition(state)[1].values())rise+=w*p;
  }
  return [rise,total*denom**BigInt(N)];
};
const families = [
  [[2,0,3n],[1,4,1n],[0,1,24n]],
  [[2,0,7n],[0,8,1n],[0,1,48n]]
];
const gcd = (a,b) => b ? gcd(b,a%b) : a;
for (const [N,word] of [[7,"11101"],[8,"1101"],[9,"1101"]]) {
  const a = hazard(families[0],N,word,28n);
  const b = hazard(families[1],N,word,56n);
  if (!(a[1] > 0n && b[1] > 0n && a[0]*b[1] < b[0]*a[1])) {
    throw Error("Conditional hazard inequality failed");
  }
  const ratios = [a,b].map(([p,q]) => {
    const g = gcd(p,q);
    return (p/g).toString()+"/"+(q/g).toString();
  });
  console.log(N,word,...ratios);
}
