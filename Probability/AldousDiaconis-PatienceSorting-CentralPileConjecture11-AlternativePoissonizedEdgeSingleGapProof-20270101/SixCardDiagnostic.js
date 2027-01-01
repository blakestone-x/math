'use strict';
const assert = require('assert');
let seed=123456789;function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;}
function shuffle(a){for(let i=a.length-1;i>0;i--){const j=rng()%(i+1);[a[i],a[j]]=[a[j],a[i]];}return a;}
function run(init,seq,i){let tops=init.slice(),cnt=0;for(let z of seq){let j=tops.findIndex(x=>x>z);if(j<0){j=tops.length;tops.push(z);}else tops[j]=z;if(j===i-1)cnt++;}return {tops,cnt};}
let checked=0,rejected=0;
for(let t=0;t<50000;t++){let i=2+rng()%5;let init=Array.from({length:i+3},(_,j)=>10*(j+1));let oldLeft=init[i-2],oldTop=init[i-1],ell=oldLeft-2;
let vals=[1,2,3,4,5,6].map(x=>oldLeft+x);let [a,b,c,d,e,f]=vals;let pattA=[e,f,b,a,d,c],pattB=[e,f,d,b,a,c];
let pool=[];for(let x=1;x<oldLeft+80;x++)if((x<ell||x>oldTop)&&!init.includes(x))pool.push(x);let outside=shuffle(pool).slice(0,rng()%12);
let guard=run(init.slice(0,i-1).concat([1e6]),outside,i-1).tops[i-2]>=ell;
if(!guard){rejected++;continue;}
let layout=shuffle([...Array(6).fill(1),...Array(outside.length).fill(0)]);let x=0,y=0;let sA=layout.map(v=>v?pattA[x++]:outside[y++]);x=0;y=0;let sB=layout.map(v=>v?pattB[x++]:outside[y++]);
let A=run(init,sA,i),B=run(init,sB,i);assert.deepStrictEqual(A.tops,B.tops);assert.strictEqual(B.cnt-A.cnt,1);checked++;}
assert(checked>1000&&rejected>1000);
console.log(JSON.stringify({trials:50000,guardAccepted:checked,guardRejected:rejected,status:'PASS'},null,2));