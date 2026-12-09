"use strict";
const assert=require("node:assert/strict");
const perm=a=>a.length?a.flatMap((x,i)=>perm(a.slice(0,i).concat(a.slice(i+1))).map(y=>[x,...y])):[[]];
const sort2=(a,b)=>a<b?[a,b]:[b,a];
const cmp=(a,b)=>a[0]<=b[0]&&a[1]<=b[1]?1:b[0]<=a[0]&&b[1]<=a[1]?-1:0;
const cert={
 14325:[[2,5,5],[3,2,5]],15234:[[1,5,5],[2,5,5]],15243:[[1,5,5],[2,5,5]],
 23415:[[1,5,5],[4,1,5]],32415:[[1,5,5],[4,1,5]]
};
const ans=[];
let tested=0;
for(const p of perm([1,2,3,4,5])){
 const k=p.join("");
 if(k>p.slice().reverse().join(""))continue;
 tested++;
 const e=p.slice(1).map((q,i)=>sort2(p[i],q));
 if(cmp(e[0],e[2])||cmp(e[1],e[3]))continue;
 const s=new Set([cmp(e[0],e[1]),cmp(e[0],e[3]),cmp(e[2],e[1]),cmp(e[2],e[3])].filter(Boolean));
 if(s.size>1)continue;
 ans.push(k);
 const w=p.concat(p.slice(1,-1).reverse());w.splice(w.indexOf(5),0,5);
 const t=w.map((a,i)=>{const b=w[(i+1)%9],c=w[(i+2)%9];return [Math.min(a,c),b,Math.max(a,c)];});
 const [A,B]=cert[k];
 assert.ok([A,B].every(x=>x[2]===5&&t.some(y=>String(y)===String(x))));
 assert.ok(A[0]<=B[0]&&A[2]<=B[2]&&A[1]>=B[1]&&String(A)!==String(B));
 console.log(k,w.join(""),A.join(","),B.join(","));
}
assert.equal(tested,60);
assert.deepEqual(ans.sort(),Object.keys(cert).sort());
console.log("PASS: 60 rank paths, 5 survivors, 5 comparable contradictions");
