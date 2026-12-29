const assert=(x,m)=>{if(!x)throw Error(m)};const bin=(n,k)=>{let b=1n;for(let j=1;j<=k;j++)b=b*BigInt(n-j+1)/BigInt(j);return b};const B=d=>d<=1?1n:d%2===0?bin(d,d/2):2n*bin(d-1,(d-3)/2);
function count(a){let s=a.reduce((u,v)=>u+v,0);if(s%2)return 0n;let dp=Array(s+1).fill(0n);dp[0]=1n;let m=0;for(let x of a){for(let i=m;i>=0;i--)dp[i+x]+=dp[i];m+=x}return dp[s/2]}
let lists=0,extrema=0,phase=0;
function rec(d,a,k){if(a.length===d){assert(count(a)<=B(d),"bound "+a);lists++;return}for(let j=k;j<=7;j++)rec(d,[...a,j],j)}
for(let d=2;d<=12;d++)rec(d,[],1);
for(let d=2;d<=24;d++){let m=d>>1;let c=d%2===0?[...Array(m).fill(1),...Array(m).fill(-1)]:[2,...Array(m-1).fill(1),...Array(m+1).fill(-1)];assert(c.reduce((x,y)=>x+y,0)===0,"balance");assert(count(c.map(Math.abs))===B(d),"sharp "+d);extrema++;if(d<=16)for(let mask=0;mask<2**d;mask++){let v=c.map((x,i)=>mask>>i&1?-x:x);let same=v.every((x,i)=>x===c[i]),opp=v.every((x,i)=>x===-c[i]);let freq=v.every((x,i)=>x===c[i])||v.every((x,i)=>x===-c[i]);assert(freq===(mask===0||mask===2**d-1),"frequency");assert(!(same&&opp),"distinct");phase++}}
console.log({lists,extrema,phase})
