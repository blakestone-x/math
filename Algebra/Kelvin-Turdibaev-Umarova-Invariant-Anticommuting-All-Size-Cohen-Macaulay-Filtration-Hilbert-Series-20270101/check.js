// Exact all-n Hilbert series product, n=6 source cross-check.
const N=6,D=60;
const a=Array.from({length:N+1},()=>Array(D+1).fill(0n));
a[0][0]=1n;
function factor(n,t){for(let i=n;i<=N;i++)for(let j=t;j<=D;j++)a[i][j]+=a[i-n][j-t];}
factor(1,0);
for(let k=1;k<=D;k++){factor(1,k);factor(1,k);}
for(let k=0;4+2*k<=D;k++)for(let j=0;j<=k;j++)factor(2,4+2*k);
let b=a[6].slice();for(const k of [2,4,4,6,6,10])for(let i=D;i>=k;i--)b[i]-=b[i-k];
const left=[1,2,4,8,14,24,41,58,85,114,148,182,219,244,273,284,292].map(BigInt);
const expected=left.concat(left.slice(0,-1).reverse(),Array(D-32).fill(0n));
if(b.length!==expected.length||b.some((v,i)=>v!==expected[i]))throw Error("source numerator mismatch");
console.log("PASS source n6 hsop numerator (all 61 degrees), rank", b.reduce((x,y)=>x+y,0n).toString());
