"use strict";
// Exact layer formula and critical cost for all ordered compositions d<=8,
// t=2..4, and min-valuation vectors entries 0..2.
let cases=0,levels=0,critical=0;
function compositions(n,a,out){if(n===0){out.push(a);return}for(let k=1;k<=n;k++)compositions(n-k,[...a,k],out)}
for(let d=2;d<=8;d++){let comps=[];compositions(d,[],comps);for(let f of comps){
 let a=Array(f.length).fill(0);function rec(i){if(i<f.length){for(let v=0;v<=2;v++){a[i]=v;rec(i+1)}return}
 let li=[];for(let j=0;j<f.length;j++)for(let k=0;k<f[j];k++)li.push(a[j]);li.sort((x,y)=>x-y);
 for(let r=1;r<d;r++){let sum=li.slice(0,d-r).reduce((s,v)=>s+v,0),L=0;for(let l=1;l<=Math.max(...a);l++){let z=f.reduce((s,v,j)=>s+(a[j]>=l?v:0),0);L+=Math.max(0,z-r);
 for(let t=2;t<=4;t++){
 let costNum=t*z*(d-r)-(t*d-1)*Math.max(0,z-r);
 if(costNum<d-r||(costNum===d-r)!==(z===d))throw Error("critical-cost");
 levels++;if(costNum===d-r)critical++;
 }}
 if(L!==sum)throw Error("layer disagreement");cases++;}
 }rec(0);
}}
console.log(JSON.stringify({cases,levels,critical,status:"PASS"}));

