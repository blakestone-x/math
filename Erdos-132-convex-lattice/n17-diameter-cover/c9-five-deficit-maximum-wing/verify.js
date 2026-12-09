"use strict";
const assert=require("node:assert/strict");
const N=9,K=5,pair=(a,b)=>a<b?[a,b]:[b,a],strictSmaller=(a,b)=>a[0]<=b[0]&&a[1]<=b[1]&&(a[0]!==b[0]||a[1]!==b[1]);
function norm(w){
 let str=w.join(""),r=str;
 for(const t of [str,str.split("").reverse().join("")])for(let j=0;j<N;j++){let a=t.slice(j)+t.slice(0,j);if(a<r)r=a;}
 return r;
}
const c=[0,0,0],pat={},maxP={},W=[];
function f(w,mask){
 if(w.length<N){for(let a=1;a<=K;a++)f(w.concat(a),mask|(1<<a));return;}
 if(mask!==62||w[0]!==1||norm(w)!==w.join(""))return;
 c[0]++;
 const g=[];
 for(let i=0;i<N;i++){
  let a=w[i],b=w[(i+1)%N],d=w[(i+2)%N];
  if(a===K||d===K)g.push([i,b,Math.min(a,d)]);
 }
 if(g.some((a,i)=>g.slice(i+1).some(b=>Math.sign(a[1]-b[1])!==Math.sign(a[2]-b[2]))))return;
 c[1]++;
 const e=w.map((a,i)=>pair(a,w[(i+1)%N])),Fmin=e.map(p=>!e.some(q=>strictSmaller(q,p)));
 if(g.some(([i])=>!Fmin[(i+4)%N]&&!Fmin[(i+6)%N]))return;
 c[2]++;
 const counts=Array.from({length:K},(_,i)=>w.filter(t=>t===i+1).length);
 const k=counts.slice().sort((a,b)=>b-a).join("");
 pat[k]=(pat[k]??0)+1; maxP[counts.at(-1)]=(maxP[counts.at(-1)]??0)+1;W.push(w.join(""));
}
f([1],2);
const sample=W.filter(w=>w.split("5").length-1===2);
assert.deepEqual(c,[46400,7769,1392]);
assert.deepEqual(pat,{"22221":112,"32211":699,"33111":199,"42111":342,"51111":40});
assert.deepEqual(maxP,{"1":1380,"2":12});
assert.deepEqual(sample,["121235452","121345543","122135453","123215445","123455432","124215335","125335214","125445213","132315445","132455423","135422453","142355324"]);
console.log("canonical rank words",c.join(","));
console.log("survivors by sorted multiplicity",JSON.stringify(pat));
console.log("survivors by maximum-rank multiplicity",JSON.stringify(maxP));
console.log("two-max words",sample.join(" "));
