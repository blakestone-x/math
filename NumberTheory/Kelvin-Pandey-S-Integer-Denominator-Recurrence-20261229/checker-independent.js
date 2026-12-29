'use strict';let graph=0,edges=0,periodic=0,mono=0,formula=0;function assert(x){if(!x)throw Error("FAIL")}
let seed=92755;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
const abs=x=>x<0n?-x:x, vp=(x,p)=>{x=abs(x);let v=0;while(x&&x%p===0n){v++;x/=p}return v}, pow=(a,n)=>a**BigInt(n);
for(let q of [2,3])for(let k=1;k<=3;k++)for(let c=0;c<=1;c++)for(let M=0;M<=1;M++){let s=c+k*M,N=Math.max(s,1)+1;if(N*q**N>1500)continue;let Q=BigInt(q),L=N*q**N,g=q**(N-s),T=N*q**s,coef=Array.from({length:k+1},()=>BigInt(rand(7)-3));coef[k]=1n;
function H(y){let a=0n;for(let j=0;j<=k;j++)a+=coef[j]*pow(y,j)*pow(Q,M*(k-j));return a}
let F=new Set();for(let y=-2*T-10;y<=2*T+10;y++){let z=abs(H(BigInt(y)));if(z&&z<BigInt(T))F.add(Number(z))}
for(let i=1;i<=L;i++)for(let j=i+1;j<=L;j++){let delta=j-i,ok=delta%g===0&&F.has(delta/g);let same=(i-1)%g===(j-1)%g;assert(ok===(same&&F.has(Math.floor((j-1)/g)-Math.floor((i-1)/g))));edges++}
graph++;
for(let r of [2,3,4,5,7]){let count=0;for(let t=1;t<=L;t++)if(Math.floor(t/g)%r===0)count++;assert(Math.abs(count/L-1/r)<=2/T);periodic++}
}
for(let ps of [[2n],[3n],[2n,3n],[2n,5n]]){let Q=ps.reduce((a,b)=>a*b,1n);
for(let k=1;k<=5;k++)for(let i=0;i<20;i++){let C=BigInt(1+rand(30));if(i%2)C=-C;let c=rand(4),N=6+rand(12),aDen=pow(Q,c),aNum=C;
function calc(N){let D=1n;for(let p of ps){let e=Math.floor((N+vp(aNum,p)-c)/k);assert(e>=0);D*=pow(p,e)}let num=pow(Q,N)*aNum,den=aDen*pow(D,k);assert(num%den===0n);return [D,num/den]}
let[D,B]=calc(N),[D2,B2]=calc(N+k);assert(D2===D*Q&&B2===B);formula++;
for(let j=0;j<100;j++){let x=BigInt(1+rand(91)),b=1n;for(let p of ps)b*=pow(p,rand(10));let num=pow(Q,N)*aNum*pow(x,k),den=aDen*pow(b,k);let ok=num%den===0n;assert(ok===(x*D%b===0n));if(ok){let y=x*D/b;assert(num/den===B*pow(y,k))}mono++}
}}
console.log({graph,edges,periodic,mono,formula});
