function check(a,b,n) {
  const edges=[], lookup=new Map();
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){lookup.set(i*n+j,1n<<BigInt(edges.length));edges.push([i,j]);}
  const bit=(i,j)=>lookup.get(Math.min(i,j)*n+Math.max(i,j));
  function* combos(arr,k,from=0,chosen=[]) {
    if(k===0){yield chosen;return;}
    for(let i=from;i<=arr.length-k;i++)yield* combos(arr,k-1,i+1,[...chosen,arr[i]]);
  }
  const V=Array.from({length:n},(_,i)=>i), copies=new Set();
  for(let u of V)for(let v of V)if(u!==v){
    const rest=V.filter(x=>x!==u&&x!==v);
    for(let A of combos(rest,b-1))for(let B of combos(rest.filter(x=>!A.includes(x)),a-1)){
      let mask=bit(u,v);for(let x of A)mask|=bit(u,x);for(let x of B)mask|=bit(v,x);copies.add(mask);
    }
  }
  const universe=(1n<<BigInt(edges.length))-1n;
  function closure(mask){let rounds=0;for(;;){let newBits=0n;for(let c of copies){let x=c&~mask;if(x&&(x&(x-1n))===0n)newBits|=x;}if(!newBits)return {mask,rounds};mask|=newBits;rounds++;}}
  const u=0,v=1,A=V.slice(2,b+1),B=V.slice(b+1,a+b);
  let C=bit(u,v);for(let x of A)C|=bit(u,x);for(let x of B)C|=bit(v,x);
  const connected=closure(C), predicted=a===2||(a===3&&(n>a+b||b===4));
  if((connected.mask===universe)!==predicted)throw Error("percolation mismatch");
  const J=V.slice(2,a), R=a+b-2+(a-2)*(a-3)/2;
  let seed=C^bit(u,v);for(let i=0;i<J.length;i++)for(let j=i+1;j<J.length;j++)seed|=bit(J[i],J[j]);
  if(n===a+b&&b!==a+1&&a>=3)seed|=bit(u,B[0]);
  let seedSize=seed.toString(2).replace(/0/g,"").length;
  // For a=2 the seed can stay unchanged; for low-degree minimum exceptional cases the bound is R+1.
  if(seedSize>R+1||closure(seed).mask!==universe)throw Error("saturation mismatch");
  return {a,b,n,copies:copies.size,percolates:predicted,rounds:connected.rounds,seedSize};
}
const results=[[2,2,4],[2,5,7],[3,3,6],[3,4,7],[3,5,8],[3,5,9],[4,4,9],[4,5,9],[4,6,10],[5,6,11]].map(x=>check(...x));
console.log(JSON.stringify(results,null,2));
