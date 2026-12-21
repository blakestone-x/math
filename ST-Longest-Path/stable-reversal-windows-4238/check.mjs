function examine(order,k){
  const histogram=Array(k+1).fill(0), unrestricted=Array(k+1).fill(0);
  function components(seq){
    const n=seq.length, ends=Array.from({length:k},()=>[]);
    seq.forEach((x,i)=>{
      let a=x>>1,b=(a+1)%k;
      if(x&1)[a,b]=[b,a];
      ends[a].push((i+n-1)%n);ends[b].push(i);
    });
    if(ends.some(x=>x.length!==0&&x.length!==2))return 0;
    const P=Array.from({length:n},(_,i)=>i),root=i=>P[i]===i?i:P[i]=root(P[i]);
    for(const z of ends)if(z.length)P[root(z[0])]=root(z[1]);
    return new Set(P.map((_,i)=>root(i))).size;
  }
  for(let mask=0;mask<1<<k;mask++){
    const seq=order.filter(e=>(e&1)===(mask>>(e>>1)&1));
    histogram[components(seq)]++;
  }
  for(let mask=1;mask<1<<order.length;mask++){
    const seq=order.filter((_,i)=>mask>>i&1);
    if(seq.length<=k&&components(seq)===1)unrestricted[seq.length]++;
  }
  return {histogram,unrestricted};
}
const a=examine([0,2,1,7,4,6,5,3],4),b=examine([7,6,5,2,4,3,1,8,0,9],5);
if(String(a.histogram)!=="0,0,8,6,2"||String(b.histogram)!=="0,0,8,16,7,1"||
   [...a.unrestricted,...b.unrestricted].some(Boolean))throw Error(JSON.stringify({a,b}));
console.log({a,b});
