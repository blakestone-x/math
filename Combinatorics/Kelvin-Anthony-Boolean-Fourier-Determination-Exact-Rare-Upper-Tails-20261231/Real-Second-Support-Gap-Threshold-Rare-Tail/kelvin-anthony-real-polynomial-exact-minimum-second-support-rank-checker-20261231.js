// Exact real support feasibility through n=4 using integer row-rank.
// Full modular rank certifies full rational rank; only deficient cases
// are independently resolved using rational-equivalent BigInt elimination.
const P=65521;
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function mPow(x,e){let r=1;while(e){if(e&1)r=(r*x)%P;x=(x*x)%P;e>>=1}return r}
function rankMod(A,w){A=A.map(r=>r.map(x=>x<0?P-1:x));let r=0;for(let j=0;j<w&&r<A.length;j++){let t=r;while(t<A.length&&!A[t][j])t++;if(t===A.length)continue;[A[t],A[r]]=[A[r],A[t]];const inv=mPow(A[r][j],P-2);
 for(let i=r+1;i<A.length;i++)if(A[i][j]){let q=(A[i][j]*inv)%P;for(let h=j;h<w;h++){A[i][h]=(A[i][h]-q*A[r][h])%P;if(A[i][h]<0)A[i][h]+=P;}}r++}return r}
// BigInt exact rank, using division-free elimination and row gcd.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a}
function rankQ(A,w){A=A.map(x=>x.map(BigInt));let r=0;for(let j=0;j<w&&r<A.length;j++){let t=r;while(t<A.length&&!A[t][j])t++;if(t===A.length)continue;[A[t],A[r]]=[A[r],A[t]];
 for(let i=r+1;i<A.length;i++)if(A[i][j]){let a=A[r][j],b=A[i][j],g=0n;for(let h=j;h<w;h++){A[i][h]=a*A[i][h]-b*A[r][h];g=gcd(g,A[i][h])}if(g>1n)for(let h=j;h<w;h++)A[i][h]/=g}r++}return r}
function expectedSecond(n,k){let s=1<<(n-k);if(!k)return Infinity;if(n===k)return 2;if(n===k+1)return 3;return 5*s/4}
let cases=0, supports=0, exactDef=0, deletions=0;
for(let n=1;n<=4;n++){
 const N=1<<n,all=(1<<N)-1;
 for(let k=0;k<=n;k++){
  let s=1<<(n-k), second=expectedSecond(n,k), minCount=0, secondCount=0;
  if(!k)continue;
  const freq=Array.from({length:N},(_,z)=>z).filter(z=>pop(z)>k);
  for(let mask=1;mask<=all;mask++){
   let w=pop(mask);if(w>second)continue;
   const points=Array.from({length:N},(_,x)=>x).filter(x=>(mask>>x)&1);
   const A=freq.map(z=>points.map(x=>pop(x&z)%2?-1:1));supports++;
   let r=rankMod(A,w);if(r===w)continue;
   r=rankQ(A,w);exactDef++;if(r===w)continue;
   let feasible=true;
   for(let j=0;j<w;j++){deletions++;const A0=A.map(row=>row.filter((_,h)=>h!==j));
    if(rankQ(A0,w-1)!==r){feasible=false;break}
   }
   if(!feasible)continue;
   if(w===s)minCount++;
   else if(w===second)secondCount++;
   else throw Error('unexpected support '+n+','+k+','+w);
  }
  if(!minCount || !secondCount)throw Error('missing min or next');
  console.log(n,k,s,second,minCount,secondCount);cases++;
 }
}
console.log('PASS',JSON.stringify({cases,supports,exactDef,deletions}));
