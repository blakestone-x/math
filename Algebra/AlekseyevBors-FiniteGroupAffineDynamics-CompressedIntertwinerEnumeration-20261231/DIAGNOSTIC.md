# Exact independent diagnostic for height-compressed intertwiner counts

This Node.js program uses BigInt throughout both counting paths. Run with `node diagnostic.js` after extracting the code. Expected output: `{ N: 3025, pass: true }`.

```js
function types(f){
  let I=f.map((_,i)=>i),d=[];
  for(;;){
    let J=[...new Set(I.map(i=>f[i]))];
    if(J.length===I.length)break;
    d.push(I.length/J.length);
    I=J;
  }
  d.push(1);
  return {d,U:I};
}
function compressed(f,g){
  let {d:a,U:u}=types(f),{d:b,U:v}=types(g),
      H=a.length-1,K=b.length-1;
  let P=Array(K+1).fill(1n),q=Array(K+1).fill(1n);
  // Target index K stands for infinite incoming height.
  for(let j=0;j<H;j++){
    let s=Array(K+1).fill(0n),prefix=0n;
    for(let l=1;l<K;l++){
      s[l]=prefix+BigInt(b[l-1])*q[l-1];
      prefix+=BigInt(b[l-1]-b[l])*q[l-1];
    }
    if(K)s[K]=prefix+BigInt(b[K-1]-1)*q[K-1]+q[K];
    else s[K]=q[K];
    let q1=P.map((p,l)=>p*s[l]**BigInt(a[j]));
    P=P.map((p,l)=>p*s[l]**BigInt(a[j]-a[j+1]));
    q=q1;
  }
  let c=P[K]**BigInt(u.length),seen=new Set();
  for(let x of u){
    if(seen.has(x))continue;
    let e=0,y=x;
    do{seen.add(y);e++;y=f[y]}while(y!==x);
    let z=v.filter(y=>{
      let x=y;
      for(let i=0;i<e;i++)x=g[x];
      return x===y;
    }).length;
    c*=BigInt(z);
  }
  return c;
}
function brute(f,g){
  let x=Array(f.length),c=0n;
  function rec(i){
    if(i===f.length){
      if(x.every((z,j)=>x[f[j]]===g[z]))c++;
      return;
    }
    for(let k=0;k<g.length;k++){x[i]=k;rec(i+1)}
  }
  rec(0);
  return c;
}
let ff=[];
for(let n=1;n<=5;n++)
  for(let a=0;a<n;a++)
    for(let b=0;b<n;b++)
      ff.push(Array.from({length:n},(_,i)=>(a*i+b)%n));
let N=0;
for(let f of ff)for(let g of ff){
  let a=compressed(f,g),b=brute(f,g);
  if(a!==b)throw new Error(JSON.stringify({f,g,a:String(a),b:String(b)}));
  N++;
}
console.log({N,pass:true});
```

The first path computes image-size ratios and the source cycle decomposition directly from its map tables, then evaluates the compressed recurrence. The second path enumerates every function from the source domain to the target domain, accepting exactly those satisfying `f A = B f`. No recurrence is used for that second count. The 3,025 ordered comparisons cover all cyclic affine maps on every size 1–5, including constant, nilpotent, permutation, and unbalanced cases. The finite comparison verifies implementation consistency, not the universal theorem.
