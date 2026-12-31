"use strict";
// Exact conditioned Smith exponent support and critical-cost checks.
let cases=0,levels=0,critical=0;
function comps(n,a,out){if(!n){out.push(a);return}for(let k=1;k<=n;k++)comps(n-k,[...a,k],out)}
for(let d=2;d<=8;d++){let cs=[];comps(d,[],cs);for(let f of cs){let a=Array(f.length).fill(0);
function rec(i){if(i<f.length){for(let v=0;v<=2;v++){a[i]=v;rec(i+1)}return}
let li=[];for(let j=0;j<f.length;j++)for(let k=0;k<f[j];k++)li.push(a[j]);li.sort((x,y)=>x-y);
let total=li.reduce((s,x)=>s+x,0),active=li.filter(x=>x>0).length;
for(let h=0;h<d;h++){let D=d-h;if(active>D)continue;
for(let r=1;r<d;r++){let b=li.slice(0,d-r).reduce((s,v)=>s+v,0);if(D<=r){if(b)throw Error("conditioned trivial");continue}
if(b*D>(D-r)*total)throw Error("conditioned bad-prime ratio");
let sum=0;for(let l=1;l<=Math.max(...a);l++){let j=f.reduce((s,v,k)=>s+(a[k]>=l?v:0),0);if(j>D)throw Error("active cap");sum+=Math.max(j-r,0);
for(let t=2;t<=4;t++){let cost=t*j*(D-r)-(t*D-1)*Math.max(j-r,0);if(cost<D-r||(cost===D-r)!==(j===D))throw Error("critical cap");levels++;if(cost===D-r)critical++}}
if(sum!==b)throw Error("layer");cases++}
}}
rec(0)}}
console.log(JSON.stringify({cases,levels,critical,status:"PASS"}));
