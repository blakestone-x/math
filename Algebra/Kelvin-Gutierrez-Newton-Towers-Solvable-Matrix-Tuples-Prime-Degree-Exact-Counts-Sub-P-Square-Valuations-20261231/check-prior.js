
function test(){
let cases=0,coeffs=0,rec=0,algebra=0;
const mod=(x,M)=>(x%M+M)%M,pow=(x,e,M)=>{let r=1n;for(let n=BigInt(e);n;n>>=1n){if(n&1n)r=r*x%M;x=x*x%M;}return r;};
const inv=(x,M)=>{let a=x,b=M,u=1n,v=0n;while(b){const q=a/b;[a,b]=[b,a%b];[u,v]=[v,u-q*v];}if(a!==1n)throw Error("inv");return mod(u,M);};
const vp=(x,p)=>{if(x===0n)return Infinity;let v=0;while(x%p===0n){x/=p;v++;}return v;};
const polyMul=(a,b)=>{const c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;};
for(let p0 of [3,5,7,11])for(let f of [1,2])for(let m of [2,3,4,5,6]){
const p=BigInt(p0),q=p**BigInt(f),a=q**BigInt(m-1),s=(q**BigInt(m)-1n)/(q-1n);
const C1=q**BigInt(2*p0-1)*(q**BigInt(m)-1n)*(q**BigInt(p0*(m-1))-q**BigInt(m-1));
const C2=q**BigInt(p0-2)*(q**BigInt(m)-1n)*(q**BigInt(m)-q)*(q**BigInt(p0*m)-q**BigInt(p0+m));
const den=(q-1n)*q**BigInt(2*p0-3);
if((C1+C2)%den)throw Error("marked division");
const I=(C1+C2)/den,H=(q**BigInt(m)-1n)*(q**BigInt(m)-q)*q**BigInt(m)/(q*(q*q-1n));
const Sp=(q**BigInt(m)-1n)*q**BigInt(m+2)*(a-1n)**2n/(2n*(q-1n));
const Ns=(q**BigInt(m)-1n)*q**BigInt(m+2)*(a*a-1n)/(2n*(q+1n));
const A=q**BigInt(2*m)*(q**BigInt(m)-1n)*((q+1n)*a**BigInt(p0-1)-q*a-1n)/(q*q-1n);
if(I!==s*q**BigInt(m+1)*(a**BigInt(p0)-q*a+q-1n)||A!==I-q*H-Sp+Ns||vp(A,p)!==2*m*f)throw Error("algebra");
algebra++;
const K=(p0-1)*(m-1),ones=n=>Array(n).fill(1);
let P=polyMul(ones(m),ones(K));
const T=Array.from({length:(m%2===1?m-1:m)/2*2-1},(_,i)=>1-i%2);
let sub=m%2===1?polyMul(ones(m),T):polyMul(T,ones(m-1));
for(let i=0;i<sub.length;i++)P[i+1]-=sub[i];
if(P.some(x=>x<0))throw Error("negative");
let w=[];for(let i=0;i<P.length;i++)for(let j=0;j<P[i];j++)w.push(i+2*m);
const cum=[0];for(let i=0;i<p0;i++)cum.push(cum[i]+w[i]);
const E=n=>m*(n%p0)+cum[Math.floor(n/p0)];
const nn=p0*p0-1,M=p**BigInt(f*(E(nn)+m*p0+10)),Q=(e)=>pow(q,e,M);
let tr=[1n];for(let n=1;n<=nn;n++)tr[n]=mod(tr[n-1]*Q(m)*inv(mod(1n-Q(n),M),M),M);
let F=Array(p0).fill(0n);F[0]=1n;
for(const z of w){for(let j=p0-1;j>=1;j--)F[j]=mod(F[j]-F[j-1]*Q(z),M);}
let B=Array(nn+1).fill(0n),Amod=[1n];for(let n=0;n<=nn;n++){
for(let j=0;j<=Math.floor(n/p0);j++)B[n]=mod(B[n]+tr[n-p0*j]*F[j],M);
if(vp(B[n],p)!==f*E(n))throw Error("B valuation "+[p0,f,m,n,vp(B[n],p),f*E(n)]);
coeffs++;
if(n>0){let sum=0n;for(let k=1;k<=n;k++)sum=mod(sum+B[k]*Q((m-1)*k*(n-k))*Amod[n-k],M);Amod[n]=mod(-sum,M);if(vp(Amod[n],p)!==f*E(n))throw Error("recurrence "+[p0,f,m,n]);rec++;}
}
cases++;
}
return {cases,algebra,coeffs,rec,status:"PASS"};
}
console.log(JSON.stringify(test()));

