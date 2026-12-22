// Exact adaptive-weight certificates for all m>=11 at e=4 except modular m12.
function binom(n,k){let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n-i+1)/BigInt(i);return c}
function vp(x,p){let v=0;while(x%BigInt(p)===0n){x/=BigInt(p);v++}return v}
const lt=(a,b)=>a[0]*b[1]<b[0]*a[1];
let checked=0;
for(let m=11;m<=39;m++){
 if(m===12)continue; // covered by mod17 certificate
 let p=[14,16,18].includes(m)?3:2,e=4;
 let v=Array.from({length:m+1},(_,i)=>vp(binom(m,i),p));
 for(let a=Math.ceil(m/(p+1));a<=Math.floor(m/2);a++){
  if(a<e||a>m-e)throw Error("class outside central interval");
  let lo=[0,1],hi=[1,1];
  for(let i=0;i<e;i++){let f=[a-i-v[i]+v[a],a-i];if(lt(f,hi))hi=f}
  for(let i=m-e+1;i<=m;i++){let f=[v[i]-v[a],i-a];if(lt(lo,f))lo=f}
  if(!lt(lo,hi))throw Error("empty interval "+[m,p,a]);
  let num=lo[0]*hi[1]+hi[0]*lo[1],den=2*lo[1]*hi[1];
  if(!(0<num&&num<den))throw Error("bad midpoint");
  for(let i=0;i<=m;i++)if(i<e||i>m-e)
   if(den*(Math.max(a-i,0)-v[i])+num*i<=num*a-den*v[a])
    throw Error("weight failure "+[m,p,a,i]);
  checked++;
 }
}
console.log("PASS",checked,"(m,p,a) cases");

