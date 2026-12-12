"use strict";
function check(){
 function prime(n){for(let d=2;d*d<=n;d++)if(n%d===0)return false;return n>=2;}
 function arithmetic(l){const pow=(a,n)=>{let r=1;for(;n;n>>=1,a=a*a%l)if(n&1)r=r*a%l;return r;};const f=[1];for(let i=1;i<l;i++)f.push(f[i-1]*i%l);const inv=f.map(x=>pow(x,l-2));const binom=(n,k)=>{let r=1;while(n){const a=n%l,b=k%l;if(b>a)return 0;r=r*f[a]%l*inv[b]%l*inv[a-b]%l;n=Math.floor(n/l);k=Math.floor(k/l);}return r;};return {pow,binom};}
 let jobs=[];for(let P=7;P<1640;P++)if(prime(P))for(let s=0;s<2;s++)for(const u of [-1,1])for(const v of [-1,1])jobs.push({P,s,u,v});const total=jobs.length;
 const left=[];for(const l of [101,103]){const {pow,binom}=arithmetic(l), memo=new Map(); for(const o of jobs){if(!memo.has(o.P)){const F=[[0,0,0],[0,0,0]],n=5*o.P-1;for(let j=0;j<=n;j++){const i=Math.floor(j/o.P);if(i>2)break;let x=binom(n,j);x=x*x%l;F[0][i]=(F[0][i]+x)%l;F[1][i]=(F[1][i]+((j%o.P)%2?-x:x))%l;}memo.set(o.P,F);} }jobs=jobs.filter(({P,s,u,v})=>{const[A,B,C]=memo.get(P)[s];return (2*A+2*u*B+v*C-pow(2,10*(P-1))*(2+32*u+36*v))%l===0;});left.push([l,jobs.length]);} if(total!==2048||jobs.length)throw Error(JSON.stringify({total,left,jobs}));return {total,left};}
console.log(JSON.stringify(check()));
function checkUnsigned(){
 function prime(n){for(let d=2;d*d<=n;d++)if(n%d===0)return false;return n>=2;}
 function arithmetic(l){const pow=(a,n)=>{let r=1;for(;n;n>>=1,a=a*a%l)if(n&1)r=r*a%l;return r;};const f=[1];for(let i=1;i<l;i++)f.push(f[i-1]*i%l);const inv=f.map(x=>pow(x,l-2));const binom=(n,k)=>{let r=1;while(n){const a=n%l,b=k%l;if(b>a)return 0;r=r*f[a]%l*inv[b]%l*inv[a-b]%l;n=Math.floor(n/l);k=Math.floor(k/l);}return r;};return {pow,binom};}
 let jobs=[];for(let p=7;p<126;p++)if(prime(p))for(let U=p;U<126;U*=p){const h=(5*U-1)/2,d=(U+1)/2;let c=1n,x=1n;for(let j=1;j<=d;j++){c*=BigInt(h-j+1);x*=BigInt(h+j);}for(let m=2;c**BigInt(m)*BigInt(32*U*(h+1)**2)>=x**BigInt(m);m++)for(const u of [-1,1])for(const v of [-1,1])jobs.push({U,P:p*U,m,u,v});}
 const total=jobs.length,left=[];for(const l of [101,103,107,109,113,127]){const {pow,binom}=arithmetic(l),memo=new Map();function F(T,m){const key=T+":"+m;if(!memo.has(key)){const a=[0,0,0],n=5*T-1;for(let j=0;j<3*T;j++){const i=Math.floor(j/T),x=pow(binom(n,j),m);a[i]=(a[i]+x)%l;}memo.set(key,a);}return memo.get(key);}
 jobs=jobs.filter(({U,P,m,u,v})=>{const c=F(P,m),b=F(U,m),R=pow(2,5*(P-U)*m);const [A,B,C]=c.map((x,i)=>x-R*b[i]);return (2*A+2*u*B+v*C)%l===0;});left.push([l,jobs.length]);}if(total!==272||jobs.length)throw Error(JSON.stringify({total,left,jobs}));return {total,left};}
console.log(JSON.stringify(checkUnsigned()));
function verifyInequalities(){
 const assert=x=>{if(!x)throw Error("integer inequality failed");};
 const r=3125n,d=3456n,R=8192n;
 assert(7n*r**6n<R**6n);
 assert(4n*r**6n<3n*R**6n);
 assert(4900n*r**42n<72n*d**42n);
 assert(300n*r**42n<7n*d**42n);
 assert(700n*3n**3n*2n**4n<11n*7n**3n*3n**4n);
 assert(172n*r**42n<3n*d**42n);
 assert(4n*r**6n<3n*d**6n);
 assert(72n*126n**3n*8n<7n**10n*5n);
 const tiny=[7,11,13,17,19,23,29,31,37,41];
 let c7=0n;
 for(const P of tiny){const N=5*P-1;let C=1n,S=0n;for(let j=0;j<=Math.max(2*P-1,Math.floor(N/2));j++){if(P<=j&&j<2*P)S+=C;if(P===7&&j===17)c7=C;C=C*BigInt(N-j)/BigInt(j+1);}assert(16n*S<3n*2n**BigInt(N));}
 assert(c7===2333606220n);assert(4096n*c7*c7<86n*2n**68n);assert(20n*c7<3n*2n**34n);
 console.log(JSON.stringify({checkedSmallPrimeMasses:tiny.length,centralNumeratorAt7:String(c7)}));
}
verifyInequalities();
