"use strict";
const n=6, pairs=[];
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
const deg=Array(n).fill(3), G=[];
function connected(E){let mark=1;for(let n=0;n<6;n++)for(const [x,y] of E){if(mark>>x&1||mark>>y&1)mark|=(1<<x)|(1<<y);}return mark===63;}
function gen(p,E){if(p===pairs.length){
if(!deg.some(Boolean)&&connected(E)&&E.every((e,i)=>connected(E.filter((_,j)=>j!==i))))G.push(E);
return;}
const [x,y]=pairs[p];for(let j=0;j<=Math.min(deg[x],deg[y],2);j++){deg[x]-=j;deg[y]-=j;
if((p===pairs.length-1||pairs[p+1][0]===x||deg[x]===0)) gen(p+1,E.concat(Array(j).fill(pairs[p])));
deg[x]+=j;deg[y]+=j;}}
gen(0,[]);
function forest(E){const p=Array.from({length:6},(_,i)=>i);function r(x){while(x!==p[x])x=p[x];return x;}for(const [x,y] of E){const a=r(x),b=r(y);if(a===b)return false;p[a]=b;}return true;}
const bad=[];
let tested=0;
for(const E of G){
 const choices=[];
 for(let i=0;i<9;i++)for(let j=i+1;j<9;j++)for(let k=j+1;k<9;k++){
  const removed=(1<<i)|(1<<j)|(1<<k);if(!connected(E.filter((_,z)=>!(removed>>z&1))))continue;
  for(const a of E[i])for(const b of E[j])for(const c of E[k]){
   if(new Set([a,b,c]).size!==3)continue;const S=(1<<a)|(1<<b)|(1<<c);
   let ban=0;
   for(let z=0;z<9;z++)if(!(removed>>z&1)&&E[z].every(x=>S>>x&1))ban|=1<<z;
   choices.push(ban);
  }
 }
 for(let units=0;units<512;units++){if(!forest(E.filter((_,z)=>units>>z&1)))continue;tested++;
 if(!choices.some(b=>!(b&units)))bad.push([E,units]);}
}
if(G.length!==550||tested!==138520||bad.length)throw Error(JSON.stringify({kernels:G.length,tested,bad:bad.slice(0,5)}));
console.log("six-branch kernels",G.length);
console.log("unit-route forest masks",tested);
console.log("three-clean failures",bad.length);
