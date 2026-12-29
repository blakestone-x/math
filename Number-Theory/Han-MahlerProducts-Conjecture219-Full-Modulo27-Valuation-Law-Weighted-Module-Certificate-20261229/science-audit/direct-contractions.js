#!/usr/bin/env node
"use strict";
// Compare Cartier transition outputs with direct polynomial products mod 9.
const fs=require('fs'),vm=require('vm'),path=require('path');
const src=process.argv[2]||path.join(__dirname,'verify.js');
const source=fs.readFileSync(src,'utf8').split('function closeModule(')[0].replace('const makeLambda=','var makeLambda=');
const context={require,console};vm.createContext(context);vm.runInContext(source,context);
const {makeLambda,makeCross}=context;
const A=makeLambda(2),B=makeCross(),mod=(x,m=9)=>(x%m+m)%m,add=(a,b,s=1,m=9)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>mod((a[i]||0)+s*(b[i]||0),m)),mul=(a,b,m=9)=>{if(!a.length||!b.length)return [];const c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=mod(c[i+j]+a[i]*b[j],m);return c};
const MAX=1000,rho=[1,-1,0,0,1,3,2],g=Array(MAX).fill(0);g[0]=1;
for(let i=1;i<MAX;i++)for(let j=i%3;j<rho.length;j+=3)if(i>=j)g[i]=mod(g[i]+rho[j]*g[(i-j)/3]);
const t=[1,0,1,-1],T=[1,0,0,0,0,0,1,0,0,-1],AA=[[-2],[-1,0,-1,1]];for(let k=2;k<=200;k++)AA.push(add(mul(t,AA.at(-1)),AA.at(-2),-1));
const contract=(a,s)=>mod(a.reduce((v,x,i)=>v+x*(g[i-s]||0),0));
for(let k=0;k<=100;k++){const expect=mod(-contract(AA[2*k],2));if(expect!==A.value(k))throw Error('lambda mismatch '+k)}
const digits=[[1,1,1],[2,2],[2,2],[0,2],[1,1],[0,2],[2,2],[2,2],[2,2,2]],qs=[[1]];let old=[],cur=[1];for(let i=0;i<16;i++){const next=add(mul(cur,digits[i===0?0:1+(i-1)%8],3),old,1,3);old=cur;cur=next;qs.push(cur)}
const basis=(l,i)=>i===0?qs[8*l]:i===1?[0,...qs[8*l]]:qs[8*l+i-1],con=[[[0,1]],[[2,1],[3,-1]],[[4,1],[5,-1]],[[6,1],[4,1]],[[8,1],[7,1]]];
let count=0;
for(let c=0;c<5;c++){
 const z=l=>con[c].reduce((v,[i,s])=>add(v,basis(l,i),s),[]),P=[z(0),z(1)];for(let l=2;l<=25;l++)P.push(add(mul(T,P.at(-1)),P.at(-2),-1));
 for(let l=0;l<=25;l+=2)for(let k=0;k<=25;k+=2){const Q=AA[k].flatMap(x=>[x,0,0]),exp=contract(mul(P[l],Q),1),got=B.value(c,l,k);if(exp!==got)throw Error('cross mismatch '+[c,l,k,exp,got]);count++}
}
console.log('direct polynomial-vs-Cartier contraction checks',101,count);
