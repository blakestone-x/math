'use strict';
// Exact Gram-polynomial census for four planar points on a 2-distance palette.
// Run: node verify_four_point_two_color_ratios_17.js
const assert=require('node:assert/strict');
const add=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n));
const scale=(a,s)=>a.map(x=>x*s);
function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;}
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function primitive(a){
 let g=a.reduce(gcd,0n);assert(g>0n);
 if(a.find(x=>x)<0n)g=-g;
 while(a.at(-1)===0n)a.pop();
 return a.map(x=>x/g).join(',');
}
function det(G){
 const t=(a,b,c)=>mul(mul(G[0][a],G[1][b]),G[2][c]); 
 return [t(0,1,2),t(1,2,0),t(2,0,1),scale(t(0,2,1),-1n),scale(t(1,0,2),-1n),scale(t(2,1,0),-1n)].reduce(add);
}
const counts={},atTwo=[];
for(let mask=0;mask<64;mask++){
 const D=Array.from({length:4},()=>Array(4).fill([0n]));let j=0;
 for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)D[a][b]=D[b][a]=(mask>>j++&1)?[0n,1n]:[1n];
 const G=Array.from({length:3},(_,a)=>Array.from({length:3},(_,b)=>add(add(D[0][a+1],D[0][b+1]),scale(D[a+1][b+1],-1n))));
 const d=det(G),key=primitive(d);
 if(mask===0){assert.equal(key,'1');continue;}
 if(mask===63){assert.equal(key,'0,0,0,1');continue;}
 counts[key]=(counts[key]||0)+1;
 if(d.reduceRight((s,x)=>2n*s+x,0n)===0n)atTwo.push(mask);
}
assert.deepEqual(counts,{'0,3,-1':6,'1,-4,1':12,'1,-3':4,'0,0,3,-1':4,'0,0,2,-1':3,'1,-2,-2,1':12,'0,1,-4,1':12,'1,-2':3,'0,1,-3':6});
assert.deepEqual(atTwo,[12,18,33]);
console.log(JSON.stringify({masks:64,twoColorMasks:62,primitiveDeterminantPolynomials:counts,ratioTwoLongEdgeMasks:atTwo}));
