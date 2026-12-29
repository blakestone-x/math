"use strict";
const C=(n,k)=>{if(k<0||n<0||k>n)return 0n;let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a};
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n};
const A=(x,m)=>{if(!x)throw Error(m)};
let rcases=0,subsets=0,cuts=0,formula=0,triples=0;
for(let r=2;r<=14;r++){let k=r>>1,N=1<<r,d=N-1,bb=[];for(let b=1;b<N;b++)if(pop(b)===k)bb.push(b);cuts+=bb.length;rcases++;
let den=C(r,k),p=2n*C(r-2,k-1);A(BigInt(bb.length)===den,"cut count");
for(let j=1;j<=r;j++){let T=(1<<j)-1;let ct=0n;for(const b of bb){if((T&b)!==0&&(T&(d^b))!==0)ct++;}formula++;
A(ct===den-C(r-j,k-j)-C(r-j,k),"formula");A(j===1?ct===0n:ct>=p&&ct<=den,"bounds");if(j===2)A(ct===p,"pair");if(j===3)A(2n*ct===3n*p,"triple");subsets+=bb.length}
for(let j=1;j<=3&&j<=r;j++){const vals=j===1?[0,0,0]:j===2?[0,0,1]:[0,1,2];let pc=0;for(let u=0;u<3;u++)for(let v=u+1;v<3;v++)pc+=+(vals[u]!==vals[v]);A(pc-2*+(j>=2)===+(j===3),"triple slack");triples++}
}
console.log(JSON.stringify({rcases,subsets,cuts,formula,triples}));
