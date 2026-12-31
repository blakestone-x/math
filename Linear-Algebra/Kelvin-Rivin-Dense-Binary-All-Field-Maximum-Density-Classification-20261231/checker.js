// Exact finite check of bordered normalized rank<=2 factors.
const output=[];
for(const q of [2,3,4]){
  // GF(4)=GF(2)[x]/(x²+x+1), elements encoded by two bits.
  const mul=(a,b)=>q===4?((a&1?b:0)^((a&2)?((b<<1)^((b&2)?7:0)):0)):(a*b)%q;
  const add=(a,b)=>q===4?a^b:(a+b)%q;
  const vectors=[];
  for(let code=0;code<q**3;code++){
    vectors.push(Array.from({length:3},(_,i)=>Math.floor(code/q**i)%q));
  }
  const distinct=new Map();
  for(const u of vectors)for(const v of vectors){
    const m=[];for(let i=0;i<3;i++)for(let j=0;j<3;j++)m.push(add(1,mul(u[i],v[j])));
    distinct.set(m.join(","),m);
  }
  let solutions=0;
  for(const X of distinct.values())for(const Y of distinct.values()){
    if(X.every((x,i)=>mul(x,Y[i])===Number(i%3!==Math.floor(i/3))))solutions++;
  }
  output.push({q,normalizedFactors:distinct.size,orderedPairs:distinct.size**2,solutions});
}
console.log(JSON.stringify(output,null,2));
