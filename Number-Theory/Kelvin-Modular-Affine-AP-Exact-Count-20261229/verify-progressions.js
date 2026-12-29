let R=0,E=0,M=0;function mod(a,n){return ((a%n)+n)%n}
function test(n,r,c,t){let m=r.length+1,k=t+1,Q=BigInt(t)**BigInt(m),N=BigInt(n),q=N/Q,rem=N%Q,L=Q*q*(q-1n)/2n+rem*q,counts=new Map(),S=[],A=0n;for(let x=0;x<n;x++){let digits=r.map((v,j)=>mod(v*x+c[j],n)),z=digits.map((y,j)=>(y-r[j]*x-c[j])/n),id=[mod(x,t),...z.map(w=>mod(w,t))].join(),v=counts.get(id)||0;A+=BigInt(v);counts.set(id,v+1);let s=BigInt(x);for(let y of digits)s=N*s+BigInt(y);S.push(s+1n);}
if(A<L)throw Error("lower");let B=0n,set=new Set(S);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let D=S[j]-S[i];if(D%BigInt(t))continue;let d=D/BigInt(t);if(k>n)continue;let valid=true;for(let h=1;h<t;h++){if(!set.has(S[i]+BigInt(h)*d)){valid=false;break}}if(valid)B++;}if(A!==B)throw Error("AP equivalence "+[n,r,c,t,A,B]);return {A,L}}
for(let n=2;n<=30;n++)for(let r=1;r<n;r++)for(let c=0;c<n;c++)for(let t=1;t<=Math.min(n,8);t++){test(n,[r],[c],t);R++;}
let seed=0x89ab4567;function rng(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0;}
for(let m=3;m<=6;m++)for(let n=2;n<=30;n++)for(let j=0;j<40;j++){let r=Array.from({length:m-1},()=>rng()%n);r[m-2]=1+rng()%(n-1);let c=r.map(()=>rng()%n);let t=1+rng()%Math.min(n,10);test(n,r,c,t);M++;}
for(let m=2;m<=7;m++)for(let n=2;n<=50;n++)for(let t=1;t<=Math.min(n-1,12);t++){let r=Array.from({length:m-1},(_,j)=>Number(BigInt(t)**BigInt(j+1)%BigInt(n)));let i=r.findIndex(x=>x!==0);[r[i],r[m-2]]=[r[m-2],r[i]];let {A,L}=test(n,r,r.map(()=>0),t);if(A!==L)throw Error("optimal");E++;}
console.log({allSlopeInterceptRank2:R,randomMixedRadix:M,explicitOptima:E});

