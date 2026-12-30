// Exact elementary 2-group small-rank checker, no dependencies.
// Vectors [a,b,c,d] represent a+b√2+i(c+d√2), all entries integral.
// Check the unnormalized Fourier equation sum B h = (s/v) T_g h.
const add=(x,y)=>x.map((e,i)=>e+y[i]),neg=x=>x.map(e=>-e),sub=(x,y)=>add(x,neg(y));
const mul2=([a,b],[c,d])=>[a*c+2*b*d,a*d+b*c];
const plus2=([a,b],[c,d])=>[a+c,b+d], minus2=([a,b],[c,d])=>[a-c,b-d];
function mul(x,y){
 const p=x.slice(0,2),q=x.slice(2),r=y.slice(0,2),s=y.slice(2);
 return [...minus2(mul2(p,r),mul2(q,s)),...plus2(mul2(p,s),mul2(q,r))];
}
const ONE=[1,0,0,0],I=[0,0,1,0],ZERO=[0,0,0,0],eq=(x,y)=>sub(x,y).every(z=>!z);
function rank(A,d){let a=A.slice(),r=0;for(let j=0;j<d;j++){let i=r;while(i<d&&!((a[i]>>j)&1))i++;if(i===d)continue;[a[r],a[i]]=[a[i],a[r]];for(let k=0;k<d;k++)if(k!==r&&(a[k]>>j&1))a[k]^=a[r];r++;}return r;}
const bitpar=x=>{let p=0;while(x){p^=1;x&=x-1;}return p;};
const b=(A,x,y)=>{let z=0;for(let j=0;j<A.length;j++)if(x>>j&1)z^=A[j];return bitpar(z&y)?-1:1;};
let matrices=0,shifts=0,branches=0,tupleChecks=0,coordinateTests=0,survivors=0;
for(let d=1;d<=2;d++){
 const N=1<<d,entries=[];for(let i=0;i<d;i++)for(let j=i;j<d;j++)entries.push([i,j]);
 for(let mask=0;mask<1<<entries.length;mask++){
  let A=Array(d).fill(0);for(let j=0;j<entries.length;j++)if(mask>>j&1){let [u,v]=entries[j];A[u]|=1<<v;A[v]|=1<<u;}
  if(rank(A,d)<d)continue;
  matrices++;
  const alternating=A.every((a,i)=>!(a>>i&1));
  for(let g=1;g<N;g++){
   shifts++;
   for(let sign of [-1,1]){
    // use 2a (d1) rather than a, so all quantities can be integral.
    // d1 a=(√2 ± √6)/2, so treat expanded coefficient in a as independent;
    // h=(a,a t), no other entries. d2 a as usual and use exact ring.
    let a=d===1?ONE:[1,sign,0,0];
    const anis=b(A,g,g)===-1;
    const vs=[];
    if(anis){for(let delta of [-1,1])for(let eta of [-1,1]){
      const t=[0,0,delta*eta,0];
      const svInv=d===1?[delta,0,-eta,0]:[0,delta,0,-eta];
      vs.push([t,svInv]);
    }}else{
      for(const v of [ONE,neg(ONE),I,neg(I)]){
       if(d===1)throw Error("nondegenerate rank1 is anisotropic");
       vs.push([mul(v,v),[2*v[0],2*v[1],-2*v[2],-2*v[3]]]);
      }
    }
    let count=0;
    for(const [t,svInv] of vs){
      branches++;let h=Array(N);h[0]=a;h[g]=mul(a,t);
      const other=Array.from({length:N},(_,i)=>i).filter(i=>i!==0&&i!==g);
      for(let k=0;k<1<<other.length;k++){
        for(let j=0;j<other.length;j++){const z=other[j],base=b(A,g,z)===1?ONE:I;h[z]=(k>>j&1)?neg(base):base;}
        tupleChecks++;
        // actual coset-product constraint h(z)h(z+g)=t for nonspecial pair.
        let ok=other.every(z=>eq(mul(h[z],h[z^g]),t));
        for(let z=0;z<N;z++){
          coordinateTests++;
          let lhs=ZERO;for(let x=0;x<N;x++)lhs=add(lhs,b(A,x,z)===1?h[x]:neg(h[x]));
          if(!eq(lhs,mul(svInv,h[z^g])))ok=false;
        }
        if(ok){count++;survivors++;}
      }
    }
    if(count!==(alternating?0:2))throw Error(JSON.stringify({d,A,g,sign,count}));
   }
  }
 }
}
console.log({matrices,shifts,branches,tupleChecks,coordinateTests,survivors});