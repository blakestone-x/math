// Actual integer signed-cut transfer for even TL(0), plus independent intersection DP.
function preprocess(a) {
  if (a > 2) throw Error("This small example checker only runs a<=2");
  const rows = [];
  function states(x) { if (x.length===a){rows.push(x);return;}
    for (const v of [-1,0,1]) states([...x,v]); }
  states([]);
  const hist=new Map(),v=[];
  function column(k) {
    if(k===2*a){
      let m=0;
      for(let i=0;i<rows.length;i++)for(const y of [-1,0,1]){
        if(rows[i].every((x,j)=>Math.abs(v[2*j]+x+y)<=1 &&
                                 Math.abs(v[2*j+1]+x-y)<=1)){
          m|=1<<i; break;
        }
      }
      if(m) hist.set(m,(hist.get(m)||0)+1); return;
    }
    for(let z=-3;z<=3;z++){v[k]=z;column(k+1);}
  }
  column(0);
  const c=Array(1<<rows.length).fill(0);
  for(const [s,w] of hist)c[s]=w;
  for(let j=0;j<rows.length;j++)for(let s=0;s<c.length;s++)
    if(!(s&(1<<j)))c[s]+=c[s|(1<<j)];
  const coeff=new Map();
  for(let s=1;s<c.length;s++){
    if(!c[s])continue;
    const parity=s.toString(2).replace(/0/g,"").length%2;
    coeff.set(c[s],(coeff.get(c[s])||0)+(parity?1:-1));
  }
  return {hist,coeff:[...coeff].filter(x=>x[1]).sort((x,y)=>y[0]-x[0]),full:c.length-1};
}
function count(a,b){
  const {hist,coeff,full}=preprocess(a);
  let exact=0n;
  for(const [base,wt] of coeff)exact+=BigInt(wt)*BigInt(base)**BigInt(b);
  let dp=new Map([[full,1n]]);
  for(let j=0;j<b;j++){
    const next=new Map();
    for(const [w,m]of dp)for(const [s,h]of hist){
      const t=w&s;if(t)next.set(t,(next.get(t)||0n)+m*BigInt(h));
    }dp=next;
  }
  const check=[...dp.values()].reduce((x,y)=>x+y,0n);
  if(exact!==check)throw Error("Möbius vs DP mismatch");
  return {coeff,N:exact.toString()};
}
for(const [a,b,want]of [[1,2,"883"],[1,3,"18577"],[2,1,"883"],[2,2,"288897"],[2,3,"72896323"],[2,4,"16653140697"]]){
  const r=count(a,b);if(r.N!==want)throw Error("value mismatch");
  console.log(a,b,r.N,JSON.stringify(r.coeff));
}
console.log("n30",String(2n*691n*883n));
console.log("n42",String(2n*15089n*18577n));
console.log("n70",String(2n*60443971n*72896323n));
