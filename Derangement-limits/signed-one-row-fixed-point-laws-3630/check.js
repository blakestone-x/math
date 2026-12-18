// Finite sanity replay. The asymptotic theorem does not depend on this check.
let records=0,positionChecks=0;
for(let m=2;m<=3;m++)for(let n=0;n<=8;n++)for(let z=0;z<m**n;z++){
  let tmp=z;const w=[];for(let j=0;j<n;j++){w.push(tmp%m);tmp=Math.floor(tmp/m);}
  for(let bits=0;bits<2**m;bits++){
   const signed=Array.from({length:m},(_,i)=>Boolean(bits&(1<<i)));
   const lists=Array.from({length:m},()=>[]);w.forEach((i,j)=>lists[i].push(j));
   const perm=lists.flatMap((l,i)=>signed[i]?[...l].reverse():l);
   const fixed=new Set(perm.map((j,p)=>j===p?j:-1));
   for(let j=0;j<n;j++){
    const i=w[j],left=w.slice(0,j),right=w.slice(j+1);
    const x=signed[i]?left.filter(h=>h>=i).length===right.filter(h=>h<=i).length:left.filter(h=>h>i).length===right.filter(h=>h<i).length;
    if(x!==fixed.has(j))throw Error("rank identity mismatch");
    positionChecks++;
   }
   records++;
  }
}
function bin(n,k){let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z;}
function count(M,A,t){
 let dp=Array.from({length:A+1},()=>Array(M-A+1).fill(0n));dp[0][0]=1n;let num=0n;
 for(let i=0;i<=A;i++)for(let j=0;j<=M-A;j++){
  if(i<A){dp[i+1][j]+=dp[i][j];if(2*i+j===t)num+=dp[i][j]*bin(M-i-j-1,A-i-1);}
  if(j<M-A)dp[i][j+1]+=dp[i][j];
 }
 return Number(num*1000000n/bin(M,A))/1000000;
}
const probabilities={};
for(let m of [2,3,4]){
 probabilities[m]=[];
 for(let M of [60,120,240]){const A=M/m,p=count(M,A,Math.floor((M+A)/2));probabilities[m].push(p);if(Math.abs(p-1/(m+1))>0.03)throw Error("diagnostic outside expected interval");}
}
console.log(JSON.stringify({records,positionChecks,probabilities}));
