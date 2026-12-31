const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
const F=(a,b=1n)=>{if(b<0n){a=-a;b=-b};const g=gcd(a,b);return [a/g,b/g]}
const add=([a,b],[c,d])=>F(a*d+b*c,b*d)
const mul=([a,b],[c,d])=>F(a*c,b*d)
const N=60, fac=[1n];for(let i=1;i<=2*N;i++)fac[i]=fac[i-1]*BigInt(i);
const C=(n,k)=>fac[n]/fac[k]/fac[n-k]
const b=Array.from({length:N+1},()=>Array(N+1).fill(0n));
const a=Array.from({length:N+1},()=>Array(N+1).fill(0n));
a[0][0]=b[0][0]=1n;
for(let k=1;k<=N;k++) for(let s=k;s<=N;s++){for(let l=1;l<=s-k+1;l++)b[s][k]+=C(2*s,2*l)*b[s-l][k-1]}
for(let s=1;s<=N;s++)for(let k=1;k<=s;k++)a[s][k]=a[s-1][k-1]+BigInt(k*k)*a[s-1][k];
let eq=0;for(let s=1;s<=N;s++)for(let k=1;k<=s;k++){if(b[s][k]*(2n**BigInt(k))!==fac[2*k]*a[s][k])throw Error("EGF");eq++}
let re=0,cone=0;for(let J=2;J<=13;J++){
 let num=1n;for(let i=1;i<=J;i++)num*=BigInt(2*i-1);
 const cj=F(num*num,2n**BigInt(3*J+1)*fac[J]*fac[J-1]);
 const powers=[cj];for(let r=0;r<=N-J;r++)powers.push(mul(powers[r],F(-BigInt((2*r+1)**2),8n*BigInt(J+1+r)*BigInt(r+1))));
 for(let s=J;s<=N;s++){
 let z=F(0n),q=F(0n),prev=null;
 for(let k=J;k<=s;k++){let r=k-J;z=add(z,mul(powers[r],F(b[s][k])));
 let falling=1n;for(let i=0;i<k;i++)falling*=BigInt(2*J-1-2*i);
 const val=F(fac[2*k]*a[s][k]*falling*falling,(2n**BigInt(4*k+1))*fac[k]*fac[J-1]*fac[r]);
 q=add(q,r%2?F(-val[0],val[1]):val);
 if(s-J<=Math.floor(J/4)){if(prev&&4n*val[0]*prev[1]>=3n*prev[0]*val[1])throw Error("cone ratio");prev=val;}
 }
 if(z[0]!==q[0]||z[1]!==q[1])throw Error("residue");
 if(s-J<=Math.floor(J/4)){if(z[0]<=0n)throw Error("cone sign");cone++}re++;
 }
}
console.log(JSON.stringify({centralEGF:eq,residueAgreements:re,conePositive:cone,N}));
