// Exact coefficient regression: compare partition determinant formula to permutation LIS hitting histories.
"use strict";
const fact=n=>{let x=1n;for(let i=2;i<=n;i++)x*=BigInt(i);return x};
const det=M=>M.length===0?1n:M[0].reduce((s,c,j)=>s+(j%2?-1n:1n)*c*det(M.slice(1).map(r=>r.filter((_,i)=>i!==j))),0n);
const conj=a=>Array.from({length:a[0]||0},(_,i)=>a.filter(x=>x>i).length),size=a=>a.reduce((s,x)=>s+x,0);
function skew(beta,alpha,q){
  const m=size(beta)-size(alpha),mx=Math.max(...beta,q)+q,F=fact(mx);
  const M=Array.from({length:q},(_,i)=>Array.from({length:q},(_,j)=>{
    const v=(beta[i]||0)-(alpha[j]||0)-i+j;return v<0?0n:F/fact(v)
  }));
  const num=fact(m)*det(M),den=F**BigInt(q);
  if(num%den!==0n)throw Error("Nonintegral skew count");
  return num/den
}
function parts(s,max=s){if(s===0)return [[]];let out=[];for(let j=Math.min(max,s);j>=1;j--)for(let r of parts(s-j,j))out.push([j,...r]);return out}
function contains(a,b){return b.every((v,i)=>(a[i]||0)>=v)}
function numer(B){
  let k=B.length,ways=new Map([["",1n]]);
  for(let i=1;i<k;i++){
    let next=new Map(),S=B[i]-1-i;
    for(let beta of parts(S,i)){
      let total=0n;
      for(let [z,c]of ways){
        let alpha=z===""?[]:z.split(",").map(Number);
        if(contains(beta,alpha))total+=c*skew(conj(beta),conj(alpha),k-1)
      }
      next.set(beta.join(","),total)
    }
    ways=next
  }
  let out=0n;
  for(let [z,c]of ways){let beta=z===""?[]:z.split(",").map(Number);out+=c*skew(conj([k,...beta]),[],k)}
  return out
}
let all=[];
for(let n=1;n<=9;n++){
  let counts=new Map(),seq=[],used=Array(n+1).fill(false);
  function rec(){
    if(seq.length===n){
      let piles=[],B=[];
      for(let i=0;i<n;i++){
        let t=0;while(t<piles.length&&piles[t]<seq[i])t++;
        if(t===piles.length){B.push(i+1);piles.push(seq[i])}else piles[t]=seq[i]
      }
      if(B.at(-1)===n){let z=B.join(",");counts.set(z,(counts.get(z)||0n)+1n)}
      return
    }
    for(let x=1;x<=n;x++)if(!used[x]){used[x]=true;seq.push(x);rec();seq.pop();used[x]=false}
  }
  rec();
  let failures=0;
  for(let [key,count]of counts){let B=key.split(",").map(Number),pred=numer(B);if(pred!==count){failures++;console.log({n,B,count:String(count),pred:String(pred)})}}
  all.push({n,permutations:Number(fact(n)),histories:counts.size,failures})
}
console.log(JSON.stringify(all,null,2));
if(all.some(x=>x.failures))process.exit(1);
