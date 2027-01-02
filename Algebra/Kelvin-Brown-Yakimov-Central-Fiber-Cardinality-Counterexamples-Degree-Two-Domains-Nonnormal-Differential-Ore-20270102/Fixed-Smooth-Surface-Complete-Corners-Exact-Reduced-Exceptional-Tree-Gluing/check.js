// Exact diagnostic: integer free-tree intersection recursion and labeled reducible example.
// Diagnostic only; mathematical proof is paper.tex.
let count=0;
function assert(x){if(!x)throw Error("failed");count++}
let seed=9277;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let n=1;n<=30;n++)for(let rep=0;rep<200;rep++){
 let par=[-1];for(let i=1;i<n;i++)par.push(rand(i));
 let d=Array.from({length:n},()=>rand(8));
 let r=d.slice();for(let i=n-1;i>0;i--)r[par[i]]+=r[i];
 let a=r.slice();for(let i=1;i<n;i++)a[i]+=a[par[i]];
 // strict exceptional selfintersection -1 minus number of children; off-diagonal 1 on tree edges.
 let ex=Array(n).fill(0).map((_,i)=>a[i]);
 for(let i=1;i<n;i++){ex[par[i]]+=a[par[i]]-a[i];ex[i]-=a[par[i]]}
 for(let i=0;i<n;i++){assert(ex[i]===d[i]);assert(a[i]>=0)}
 assert(r[0]===d.reduce((x,y)=>x+y,0));
 // E coefficient all ones: -E.E_root=1; all other components 0.
 let e=Array(n).fill(1);for(let i=1;i<n;i++){e[par[i]]+=1-1;e[i]-=1}
 assert(e[0]===1&&e.slice(1).every(x=>x===0))
}
let m=[[1,0],[0,1]],j=[[0,1],[2,0]];
const prod=(a,b)=>a.flatMap(x=>b.map(y=>[x[0]+y[0],x[1]+y[1]]));
const div=(x,y)=>x[0]<=y[0]&&x[1]<=y[1];
const red=a=>a.filter((x,i)=>!a.some((y,j)=>j!==i&&div(y,x)&&(y[0]!==x[0]||y[1]!==x[1]||j<i)));
const tgt=red(prod(m,j));assert(tgt.length===3);
assert(tgt.some(x=>x[0]===1&&x[1]===1));assert(tgt.some(x=>x[0]===0&&x[1]===2));assert(tgt.some(x=>x[0]===3&&x[1]===0));
const mtgt=prod(m,tgt);
for(let a of m)for(let b of j){
 let z=[a[0]+b[0],a[1]+b[1]];assert(mtgt.some(x=>div(x,z))===(z[0]===2&&z[1]===1))
}
console.log("PASS",count,"exact integer free-tree/exponent comparisons; 6,000 trees; diagnostic only.");

