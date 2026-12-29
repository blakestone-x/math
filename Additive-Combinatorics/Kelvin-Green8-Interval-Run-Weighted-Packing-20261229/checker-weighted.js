"use strict";
let fixtures=0,matches=0,Ktests=0,jensenChecks=0,properChecks=0;
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function audit(n,add,neg,A,B){
  let m=A.length,C=A.map((a,i)=>neg(add(a,B[i])));for(let i=0;i<m;i++)for(let j=0;j<m;j++)for(let k=0;k<m;k++)if((add(add(A[i],B[j]),C[k])===0)!==(i===j&&j===k))throw Error("not matching");matches++;
  let aa=A.map(a=>A.reduce((x,v)=>x|1<<add(a,neg(v)),0)),l=1n;for(let i=1;i<=n+1;i++)l=l*BigInt(i)/gcd(l,BigInt(i));
  const pop=x=>{let s=0;while(x){s++;x&=x-1}return s};const dif=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>1<<add(i,neg(j))));let Kdiff=new Uint32Array(1<<n);
  for(let x=1;x<1<<n;x++){let b=x&-x,i=31-Math.clz32(b),r=x^b,dd=Kdiff[r]|1;for(let y=r;y;y&=y-1){let j=31-Math.clz32(y&-y);dd|=dif[i][j]|dif[j][i];}Kdiff[x]=dd;let k=pop(x),h=aa.map(z=>pop(dd&~z)),w=h.reduce((s,v)=>s+l/BigInt(v+1),0n);if(BigInt(k)*w>BigInt(n)*l)throw Error("weighted");
    let total=h.reduce((s,x)=>s+x,0);if(k*m*m>n*(m+total))throw Error("Jensen");let cor=0;for(let d=0;d<n;d++)if(dd>>d&1)for(let a of A)if(A.includes(add(a,neg(d))))cor++;if(total!==m*pop(dd)-cor)throw Error("autocorrelation");Ktests++;jensenChecks++;}
}
for(let n of [4,9,16]){let L=Math.sqrt(n),add=(a,b)=>(a+b)%n,neg=a=>(n-a)%n;const A=Array.from({length:L},(_,i)=>i),B=A.map(i=>i*L);for(let mask=1;mask<1<<L;mask++){let a=A.filter((_,i)=>mask>>i&1),b=B.filter((_,i)=>mask>>i&1);audit(n,add,neg,a,b);let h=L-a.length;for(let t=0;2*t<=L-1;t++){if(n*(h+1)<(t+1)*Math.max(0,L-2*t-h))throw Error("box");properChecks++;}}}
for(let dim of [2,4]){let n=1<<dim,L=1<<(dim/2),A=Array.from({length:L},(_,i)=>i),B=A.map(i=>i*L);for(let mask=1;mask<1<<L;mask++){let a=A.filter((_,i)=>mask>>i&1),b=B.filter((_,i)=>mask>>i&1);audit(n,(a,b)=>a^b,a=>a,a,b);if(n*(L-a.length+1)<L*a.length)throw Error("coset");properChecks++;}}
console.log(JSON.stringify({matches,Ktests,jensenChecks,properChecks}));
