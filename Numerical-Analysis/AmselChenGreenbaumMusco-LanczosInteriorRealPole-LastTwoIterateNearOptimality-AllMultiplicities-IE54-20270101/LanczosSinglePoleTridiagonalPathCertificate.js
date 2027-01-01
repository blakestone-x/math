// Exact BigInt check of leading-compression and escape coefficients.
let count=0;
const mul=(a,b)=>a.map(r=>r.reduce((s,x,i)=>s+x*b[i],0n));
const pow=(a,b,r)=>{for(let i=0;i<r;i++)b=mul(a,b);return b};
let seed=13n;
const rand=()=>{seed=(1103515245n*seed+12345n)%2147483648n;return seed%11n-5n};
for(let n=3;n<=12;n++)for(let rep=0;rep<5;rep++){
  const a=Array.from({length:n},()=>Array(n).fill(0n));
  for(let i=0;i<n;i++){
    a[i][i]=rand();
    if(i+1<n)a[i][i+1]=a[i+1][i]=1n+(rand()+5n);
  }
  for(let k=2;k<n;k++)for(let r=2;r<=k;r++){
    const s=k-r+1, y=Array.from({length:n},(_,i)=>i<s?rand():0n),v=pow(a,y,r);
    const crop=j=>a.slice(0,j).map(r=>r.slice(0,j));
    const u=pow(crop(k),y.slice(0,k),r);
    if(u.some((x,i)=>x!==v[i]))throw Error("safe compression");
    const w=pow(crop(k-1),y.slice(0,k-1),r);
    let p=y[s-1];for(let i=s;i<k;i++)p*=a[i][i-1];
    if(w.some((x,i)=>v[i]-x!==(i===k-2?p*a[k-1][k-2]:0n)))throw Error("return defect");
    if(v[k]!==p*a[k][k-1])throw Error("outside escape");
    count++;
  }
}
console.log(JSON.stringify({status:"PASS",exactIntegerCases:count}));
// Independently run verbatim arithmetic: {"status":"PASS","exactIntegerCases":1100}
