// Independent exact finite check of generalized edge-pair formulas.
"use strict";
const assert=require("assert");
function rel(a,b,c,d){if(a>b)[a,b]=[b,a];if(c>d)[c,d]=[d,c];return [a<c&&c<b&&b<d||c<a&&a<d&&d<b,a<c&&d<b||c<a&&b<d];}
let oneone=0,onetwo=0,zeroTwo=0,incidence=0;
for(let n=1;n<=10;n++){
 for(let g=0;g<=n;g++)for(let h=g;h<=n;h++)
 for(let a=1;a<=n;a++)for(let b=1;b<=n;b++)if(a!==b){
 const [c,t]=rel(4*g+1,4*a,4*h+2,4*b);const X=g>=b,Y=h>=a;
 assert.strictEqual(c,a<b?h<a||g>=b:X!==Y);
 assert.strictEqual(t,a>b&&X===Y);oneone++;
 }
 for(let g=0;g<=n;g++)for(let h=g;h<=n;h++)for(let j=h;j<=n;j++)
 for(let a=1;a<=n;a++){
 const G=[g,h,j], X=[4*g+1,4*h+2,4*j+3];
 for(let k=0;k<3;k++){
 const i=k===0?1:0,l=k===2?1:2,[c,t]=rel(X[i],X[l],X[k],4*a);
 const inside=G[i]<a&&a<=G[l];
 assert.strictEqual(c,k===1?!inside:inside);
 assert.strictEqual(t,k===0?G[l]<a:k===2?G[i]>=a:inside);
 onetwo++;
 }
 }
 for(let g=0;g<=n;g++)for(let h=g;h<=n;h++)for(let a=1;a<=n;a++)for(let b=a+1;b<=n;b++){
 const [,t]=rel(4*g+1,4*h+2,4*a,4*b);
 assert.strictEqual(t,a<=g&&h<b||g<a&&b<=h);zeroTwo++;
 }
}
// Exhaust every monotone map from 5 gaps to 5 values (including constants), both orientations;
// build separate role blocks with opposite node order, check each role star page and matching page.
function maps(n,r){const out=[];function rec(a){if(a.length===n){out.push(a);return;}for(let j=a.at(-1)||0;j<r;j++)rec(a.concat(j));}rec([]);return out;}
const M=maps(5,5);
for(const a of M)for(const B of M){const b=B.slice().reverse();const A=a.map((v,g)=>[4-v,10+g]),C=b.map((v,g)=>[5+v,10+g]),D=Array.from({length:5},(_,v)=>[4-v,5+v]);for(const E of [A,C,D])for(const [x,y] of E)for(const [z,w] of E){assert(!rel(x,y,z,w)[0]);incidence++;}}
console.log(JSON.stringify({oneone,onetwo,zeroTwo,incidence,failures:0}));
