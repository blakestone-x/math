"use strict";
const fac=[1,1,2,6,24].map(BigInt);
function rising(p,k){let r=1n;for(let j=0;j<k;j++)r*=p+BigInt(j);return r}
function table(w,p){let n=w.length,cs=Array(4).fill(0);for(let i of w)cs[i]++;
 let ids=cs.map((c,i)=>c?i:-1).filter(i=>i>=0),sh=ids.map(i=>cs[i]).sort((a,b)=>b-a);
 if(n!==4||sh[0]===4||sh[0]===3||sh[0]===1){return ids.reduce((v,i)=>v*rising(p[i],cs[i]),1n)}
 if(sh[1]===2){let a=p[w[0]],b=p[ids.find(i=>i!==w[0])],e=w[0]===w[1] ? 1n+a+b : w[0]===w[2] ? 2n*a+2n*b : 2n;return a*b*(e+a*b);}
 let rep=ids.find(i=>cs[i]===2),at=[];w.forEach((i,j)=>{if(i===rep)at.push(j)});let e=(at[0]===0&&at[1]===1)||(at[0]===2&&at[1]===3)?1n:(at[1]-at[0]===2)?2n:0n;
 return ids.reduce((v,i)=>v*p[i],1n)*(p[rep]+e);
}
function compositions(w){let a=[];for(let mask=0;mask<(1<<(w.length-1));mask++){let blocks=[],j=0;for(let k=0;k<w.length-1;k++)if(mask>>k&1){blocks.push(w.slice(j,k+1));j=k+1}blocks.push(w.slice(j));a.push(blocks)}return a}
let words=[];function build(w,n){if(!n){words.push({w,c:compositions(w)});return;}for(let i=0;i<4;i++)build(w.concat(i),n-1)}
for(let n=1;n<=4;n++)build([],n);
let count=0;
for(let a=0;a<=4;a++)for(let b=0;b<=4;b++)for(let c=0;c<=4;c++)for(let d=0;d<=4;d++){
 let p=[a,b,c,d].map(BigInt),abs=1n-p.reduce((s,z)=>s+z,0n);
 for(let {w,c:cuts} of words){
 let n=w.length,res=0n;
 for(let blocks of cuts){let k=blocks.length,den=BigInt(k)*blocks.reduce((s,u)=>s*fac[u.length],1n);
 if(12n*fac[n]%den)throw Error("noninteger coefficient");
 let mats=blocks.map(u=>[u[0],table(u,p),BigInt(u.length)*table(u.slice(1),p)]);
 let v=abs*mats.reduce((s,[_i,m,_l])=>s*m,1n);for(let i=0;i<4;i++)v+=p[i]*mats.reduce((z,[first,m,l])=>z*(m-(first===i?l:0n)),1n);
 res+=(k%2?1n:-1n)*(12n*fac[n]/den)*v;
 }
 if(res!==0n)throw Error("residual "+w+" "+p+" "+res);
 count++;
 }
}
console.log(JSON.stringify({grid:625,words:words.length,residuals:count,status:"PASS"}));
