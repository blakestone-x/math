// Finite exact Newton-side and residue trace checks; no dependencies.
const assert=require("node:assert/strict");
const pow=(b,a)=>b**BigInt(a);
function val(x,p){ if(!x)return Infinity; let v=0;while(x%p===0n){v++;x/=p;}return v; }
function binoms(n){ const a=[1n];for(let j=1;j<=n;j++)a.push(a[j-1]*BigInt(n+1-j)/BigInt(j));return a; }
function sides(points){
  const h=[];
  for(const e of points){
    while(h.length>=2){
      const a=h[h.length-2],b=h[h.length-1];
      if((b[1]-a[1])*(e[0]-b[0])<(e[1]-b[1])*(b[0]-a[0])) break;
      h.pop();
    }
    h.push(e);
  }
  return h.slice(1).map((b,i)=>[b[0]-h[i][0],b[1]-h[i][1]]).filter(x=>x[1]<0);
}
let checked=0;
for(const p of [2n,3n,5n,7n,11n,13n,17n,19n]){
  for(let a=1;pow(p,a)<=900n;a++)for(let c=1n;c<=12n;c++){
    if(c%p===0n || c*pow(p,a)>900n || c*pow(p,a)<3n)continue;
    const m=c*pow(p,a), A=m-1n, N=Number(2n*m), n=N-1, bn=binoms(n), bN=binoms(N), plus=[],minus=[];
    for(let j=1;j<=N;j++){
      const first=A*bN[j],second=m*(bn[j]||0n),sign=j%2?-1n:1n;
      const pc=first-second+(j===1?m:0n), mc=sign*(first+second)+(j===1?m:0n);
      if(j>=3&&pc)plus.push([j-3,val(pc,p)]);
      if(mc)minus.push([j-1,val(mc,p)]);
    }
    const ep=[],em=[];
    if(p===2n){
      ep.push([1,-1]);
      for(let i=3;i<=a+1;i++)ep.push([2**(i-1),-1]);
      assert.deepEqual(sides(plus),ep);
    }else{
      if(p!==3n)ep.push([Number(p-3n),-1]);
      em.push([Number(p-1n),-1]);
      for(let i=2;i<=a;i++){const item=[Number((p-1n)*pow(p,i-1)),-1];ep.push(item);em.push(item);}
      assert.deepEqual(sides(plus),ep); assert.deepEqual(sides(minus),em);
    }
    checked++;
  }
}
function mul(a,b,poly,n){let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&(1<<n))a^=poly;}return z;}
for(const [n,poly,wanted] of [[2,0b111,0],[3,0b1011,1]]){
  const m=(a,b)=>mul(a,b,poly,n),u=2;
  let inv=1; for(let i=0;i<(1<<n)-2;i++)inv=m(inv,u);
  assert.equal(m(u,inv),1);
  let t=u^inv,v=t;for(let i=1;i<n;i++){v=m(v,v);t^=v;}
  assert.equal(t,wanted);
  assert.equal(Array.from({length:1<<n},(_,i)=>i).filter(x=>(m(x,x)^x^u^inv)===0).length,wanted?0:2);
}
console.log("Verified",checked,"exact shifted Newton instances and both Artin–Schreier trace examples.");

