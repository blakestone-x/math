"use strict";
const M=441,mod=(x,m=M)=>(x%m+m)%m;
const alphabet=(u,v)=>[u,v,u+v,u-v].flatMap(x=>[mod(x),mod(-x)]).sort((a,b)=>a-b);
let count=0,best=Infinity,winners=[];
for(let u=1;u<M;u++)if(u%7===0&&u%49!==0&&u%3!==0)
 for(let v=1;v<M;v++)if(v%3===0&&v%9!==0&&v%7!==0){
  const a=alphabet(u,v);count++;
  if(new Set(a).size!==8||a[0]===0)throw Error("collision");
  const h=a.at(-1);
  if(h<best){best=h;winners=[];}
  if(h===best)winners.push([u,v]);
 }
if(best!==334||count!==3024||winners.length!==4)throw Error("optimization");
const a=alphabet(112,219),l=j=>j%2?l((j-1)/2):j%4===0?1:-1;
const c=j=>j%2?((j%4===1?1:-1)*(l((j+1)/2)+l((j+3)/2))/2):j%4===0?1:-1;
const seq=Array.from({length:160},(_,j)=>mod(112*c(j)+219*c(j+1)));
if(JSON.stringify([...new Set(seq)].sort((x,y)=>x-y))!==JSON.stringify(a))throw Error("alphabet realization");
function det(s,n){
 let A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>BigInt(seq[s+i+j]))),d=1n,sig=1n;
 for(let k=0;k<n-1;k++){
  if(!A[k][k]){let j=k+1;while(j<n&&!A[j][k])j++;if(j===n)return 0n;[A[j],A[k]]=[A[k],A[j]];sig=-sig;}
  const p=A[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){
   const z=p*A[i][j]-A[i][k]*A[k][j];if(z%d)throw Error("nonintegral Bareiss");A[i][j]=z/d;
  }
  d=p;
 }
 return sig*A[n-1][n-1];
}
let dets=0;
for(let s=0;s<96;s++)for(let n=1;n<=28;n++){
 if(det(s,n)%(s%2?49n:9n)===0n)throw Error("lift "+[s,n]);
 dets++;
}
console.log(JSON.stringify({count,best,winners,alphabet:a,dets}));
