const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
const q=(a,b=1n)=>{let g=gcd(a,b);if(b<0n)g=-g;return [a/g,b/g]}, z=q(0n);
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>q(-a[0],a[1]); const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]); const div=(a,b)=>q(a[0]*b[1],a[1]*b[0]);
const key=a=>a.join('/');
const choose=(n,k)=>{let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i);return v};
let rows=[];
for(let k=2;k<=24;k++){
 let K=4*k-2,M=k+2,e=q(1n,100n),p=Array.from({length:K+1},()=>z);
 // g(r) = -r(1-r²)^(-1/2), r=s²
 let b=q(1n);
 for(let j=0;2+4*j<=K;j++){
  p[2+4*j]=neg(b);b=mul(b,q(BigInt(2*j+1),BigInt(2*j+2)));
 }
 // ε d/dr[r^(k+1/2)(1-9r²)^M]
 for(let j=0;j<=M && 2*k-1+4*j<=K;j++){
  const coeff=mul(e,q(choose(M,j)*(-9n)**BigInt(j)*BigInt(2*k+1+4*j),2n));
  p[2*k-1+4*j]=add(p[2*k-1+4*j],coeff);
 }
 let h=Array.from({length:K+1},()=>z);h[0]=q(1n);
 for(let i=0;i<=K;i++)for(let j=0;i+j<=K;j++)h[i+j]=add(h[i+j],mul(p[i],p[j]));
 // a²=h, a(0)=1
 let a=Array.from({length:K+1},()=>z);a[0]=q(1n);
 for(let n=1;n<=K;n++){let tmp=h[n];for(let i=1;i<n;i++)tmp=add(tmp,neg(mul(a[i],a[n-i])));a[n]=div(tmp,q(2n));}
 const expected=mul(mul(e,e),q(BigInt((2*k+1)**2),8n));
 if(key(expected)!==key(a[K]))throw Error('wrong resonance k='+k);
 for(let n=2;n<K;n+=4)if(a[n][0]!==0n)throw Error('unexpected earlier resonance k='+k+' degree='+n);
 rows.push({k,coeff:key(a[K]),earlierOddChecks:(K-2)/4});
}
console.log(JSON.stringify({count:rows.length,earlierOddChecks:rows.reduce((s,r)=>s+r.earlierOddChecks,0),rows}));
