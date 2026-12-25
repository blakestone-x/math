// Direct scaled lattice enumeration, without relying on the h*-series derivation.
function choose(n,k){if(n<0||k<0||n<k)return 0n;let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-k+i)/BigInt(i);return r}
function direct(n,D,k,m){
 const q=2*(D-1),dim=n+q;let count=0n;
 for(let j=0;j<k;j++){
  let residue=Array(n).fill(0);
  for(let d=0;d<D-1;d++)residue.push(j,(k-j)%k);
  function rec(i,s,M){
    if(i===dim){if(s!==m*k)return;for(let z=j;z<=M;z+=k)count++;return}
    for(let v=residue[i];s+v<=m*k;v+=k)rec(i+1,s+v,M+(i<n?v:0))
  }
  rec(0,0,0)
 }
 return count
}
let checks=0,maxCount=0n;
for(let n=2;n<=5;n++)for(let D=3;D<=5;D++)for(let k=2;k<=6;k++)for(let m=0;m<=D+2;m++){
 let d=n+2*(D-1),observed=direct(n,D,k,m),expected=choose(d+m,d)+BigInt(n-1)*choose(d+m-1,d)+BigInt((k-1)*n)*choose(d+m-D,d);
 if(observed!==expected)throw Error("mismatch "+JSON.stringify([n,D,k,m]));
 if(observed>maxCount)maxCount=observed;
 checks++;
}
console.log(JSON.stringify({checks,maxCount:maxCount.toString(),status:"PASS"}));