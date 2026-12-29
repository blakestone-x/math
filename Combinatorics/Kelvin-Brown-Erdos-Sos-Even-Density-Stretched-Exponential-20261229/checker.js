"use strict";
const N=140; let F=[[],[0n,1n]], A=[1n,1n], M=j=>2n*BigInt(j)**2n-BigInt(j)+1n;
const C=(n,k)=>{let x=1n;for(let j=1;j<=k;j++)x=x*(n-BigInt(j-1))/BigInt(j);return x};
const fact=[1n];for(let j=1;j<=N;j++)fact[j]=fact[j-1]*BigInt(j);
const fail=(s)=>{throw Error(s)};
let states=0,division=0,moments=0,alternating=0,upper=0,coefficients=0,maxStates=0;
for(let j=1;j<=N;j++){let f=F[j],a=f.reduce((x,y)=>x+y,0n);A[j]=a;let hsum=0n;
for(let l=1;l<=j;l++){if(!f[l])continue;states++;hsum+=f[l]*fact[l]*BigInt(j)**BigInt(j-l);}
if(hsum>8n**BigInt(j-1)*fact[j]*BigInt(j)**BigInt(j))fail("upper "+j);upper++;
for(let h=1;h<=j;h++){let z=0n;for(let l=h;l<=j;l++)z+=C(BigInt(l),h)*f[l];if(z!==A[j-h]*C(M(j-h),h))fail("binomial moment "+j+" "+h);moments++}
let aa=0n,ff=0n;for(let h=1;h<=j;h++){let x=A[j-h]*C(M(j-h),h)*(h%2?1n:-1n);aa+=x;ff+=BigInt(h)*x;alternating++}if(aa!==a||ff!==f[1])fail("alternating");
if(j===N)break;let next=Array(j+2).fill(0n);
for(let l=1;l<=j;l++){let x=f[l];if(!x)continue;let J=BigInt(j),L=BigInt(l),n2=2n*L*(L-1n),n1=2n*L*(2n*J+1n-2n*L),n0=M(j)-n1-n2;
if(n0<0n||n1<0n||n2<0n)fail("neg");next[l+1]+=n0*x;next[l]+=n1*x;if(l>1)next[l-1]+=n2*x;}
for(let m=1;m<=j+1;m++){if(next[m]%BigInt(m))fail("division");next[m]/=BigInt(m);division++}F[j+1]=next;
}
for(let B=64;B<=8192;B*=2){let L=1;while((L+1)**3<=B)L++;let base=BigInt(B),lo=base-6n*BigInt(L);
for(let j=B;j<2*B;j++){let J=BigInt(j);for(let l=1;l<=L;l++){let a=BigInt(l),jp=J**a,kp=(J+1n)**a;
let n0=M(j)-4n*J*a+2n*a*a;let n1div=4n*J+2n-4n*a;
if(l<L){if(base*n0*jp<2n*lo*kp*(J+1n)**2n)fail("up transfer");coefficients++}
if(base*n1div*jp<4n*lo*kp*(J+1n))fail("stay transfer");coefficients++;
if(l>1){if(base*jp<lo*kp)fail("down transfer");coefficients++}
}}}
const first=F.slice(1,10).map(f=>String(f[1]));
if(first.join(",")!=="1,2,12,124,1904,39672,1056688,34522640,1342530816")fail("source row");
console.log({N,states,division,moments,alternating,upper,coefficients,first});
