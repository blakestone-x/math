// McCrea marked-set finite regression: independent multiplicity recursion,
// exact stars-and-bars and periodic bivariate generating-function recurrence.
function C(n,k){if(n<0||k<0||k>n)return 0n;let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z}
function brute(n,S,k=3){
 let o=Array(n+1).fill(0n),d=Array(n+1).fill(0n);
 for(let s=1;s<=n;s++){
  function rec(i,t,j,h){
   if(i===s){if(t>=1){o[j+Number(S(i))]++;d[h+Number(t>=k)]++}return}
   for(let m=0;m<=t-1;m++)rec(i+1,t-m,j+Number(m>0&&S(i)),h+Number(m>=k));
  }
  rec(1,n-s+1,0,0)
 }
 return [o,d]
}
function exact(n,S,j){let U=0,M=0,z=0n;for(let s=1;s<=n;s++){
 if(S(s)){M++;if(j>=1&&n-s+1>=j)z+=C(M-1,j-1)*C(n-s+U,U+j-1)}
 else {U++;if(n-s>=j)z+=C(M,j)*C(n-s+U-1,U+j-1)}
 }return z}
function series(N,S,k){
 let o=Array.from({length:N+1},()=>Array(N+1).fill(0n));
 let d=Array.from({length:N+1},()=>Array(N+1).fill(0n));
 for(let mode=0;mode<2;mode++){
  let acc=mode===0?o:d, prev=Array.from({length:N+1},()=>Array(N+1).fill(0n));prev[0][0]=1n;
  for(let s=1;s<=N;s++){
   let next=Array.from({length:N+1},()=>Array(N+1).fill(0n));
   for(let n=0;n<=N;n++)for(let j=0;j<=N;j++)if(prev[n][j]){
    for(let m=0;n+m<=N;m++){
     let z=mode===0?Number(m>0&&S(s)):Number(m>=k);
     if(m>0)acc[n+m][j+z]+=prev[n][j];
     if(n+m+1<=N)next[n+m+1][j+z]+=prev[n][j]
    }
   }
   prev=next
  }
 }
 return [o,d]
}
let patterns=0, checks=0, mass=0;
for(let p=1;p<=7;p++)for(let mask=0;mask<(1<<p);mask++){
 let S=i=>Boolean(mask&(1<<((i-1)%p))),k=2+(mask%5);
 let [o,d]=series(11,S,k);
 for(let n=1;n<=11;n++){
  let [b,e]=brute(n,S,k);
  for(let j=0;j<=n;j++){
   if(b[j]!==exact(n,S,j)||b[j]!==o[n][j]||e[j]!==d[n][j])throw Error(JSON.stringify({p,mask,n,j}))
   checks+=3
  }
  if(b.reduce((a,b)=>a+b,0n)!==2n**BigInt(n-1))throw Error('total');
  mass++;
 }
 patterns++;
}
console.log('PASS',patterns,'periodic sets',checks,'exact count/series/binary-multiplicity comparisons',mass,'partition totals');
