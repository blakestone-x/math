// node, exact integer finite-step threshold comparison; no model-specific decimal.
let checks=0;
for(let R=2;R<=18;R++) for(let beta=1;beta<=4;beta++) for(let shift=0;shift<5;shift++){
  const k=Array.from({length:2*beta+1},(_,m)=>BigInt(beta+1-Math.abs(m-beta)));
  const ks=k.reduce((a,b)=>a+b,0n), den=ks*BigInt(R+7), ps=x=>BigInt(1+x+shift);
  const part=d=>Array.from({length:Math.ceil(R/d)},(_,i)=>[i*d,Math.min(R-1,(i+1)*d-1)]);
  function run(d,right){
    const st=part(d).map(q=>q[right]);let z=st.map(()=>0n),D=1n, out=[];
    for(let t=0;t<16;t++){
      z=st.map(x=>ps(x)*k.reduce((s,a,j)=>{const y=Math.abs(x+j-beta);return s+a*(y>=R?D:z[Math.floor(y/d)]);},0n));
      D*=den;out.push(z);
    }
    return out;
  }
  const exact=run(1,0);
  for(const d of [2,4,8]){
    const lo=run(d,0),hi=run(d,1),lo2=run(d/2,0),hi2=run(d/2,1);
    for(let t=0;t<16;t++)for(let x=0;x<R;x++){
      const i=Math.floor(x/d),j=Math.floor(2*x/d);
      if(!(lo[t][i]<=lo2[t][j]&&lo2[t][j]<=exact[t][x]&&exact[t][x]<=hi2[t][j]&&hi2[t][j]<=hi[t][i]))throw Error("interval failed");
      checks++;
    }
  }
}
if(checks!==163200)throw Error("incomplete");
console.log(checks);
