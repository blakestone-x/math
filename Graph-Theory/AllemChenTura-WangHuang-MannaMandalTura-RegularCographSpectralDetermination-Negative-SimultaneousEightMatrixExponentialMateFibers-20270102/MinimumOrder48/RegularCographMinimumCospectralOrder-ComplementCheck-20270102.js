const N=48, byD=Array.from({length:N},()=>[]), C=Array(N+1).fill(0), hits=[];
function add(n,d,s){byD[d].push({n,s}); C[n]++;}
add(1,0,[0]);
for(let n=2;n<=N;n++){
  const pending=[];
  for(let d=0;2*(d+1)<=n;d++){
    const list=byD[d].filter(a=>a.n<=n-d-1), stack=[], bags=new Map();
    function visit(r,i){
      if(!r){
        if(stack.length<2)return;
        const s=stack.flatMap(x=>x.s).sort((a,b)=>a-b), key=s.join(",");
        bags.set(key,(bags.get(key)||0)+1);
        if(s.pop()!==d)throw Error("wrong largest eigenvalue");
        pending.push([n,n-1-d,[...s.map(x=>-1-x),n-1-d]]);
        return;
      }
      for(let j=i;j<list.length&&list[j].n<=r;j++){
        stack.push(list[j]); visit(r-list[j].n,j); stack.pop();
      }
    }
    visit(n,0);
    for(const m of bags.values())if(m>1)hits.push([n,d,n-1-d,m]);
  }
  for(const tuple of pending)add(...tuple);
}
console.log(C.slice(1,48).reduce((a,b)=>a+b,0),C[48],hits);
