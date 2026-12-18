// Exact cyclic six-cell griddings and distinct permutations.
// Usage: node check.js [max_n] (default 10 and intended 0 <= max_n <= 12).
"use strict";
const cells=[[0,0],[1,0],[2,0],[0,1],[0,2],[2,2]];
const strips=[...Array.from({length:3},(_,i)=>cells.map((v,k)=>[v,k]).filter(([v])=>v[0]===i).map(([,k])=>k)),
              ...Array.from({length:3},(_,i)=>cells.map((v,k)=>[v,k]).filter(([v])=>v[1]===i).map(([,k])=>k))];
function words(I,N,out,visit){
  if(I.every(k=>N[k]===0)){visit(out);return;}
  for(const k of I)if(N[k]){--N[k];out.push(k);words(I,N,out,visit);out.pop();++N[k];}
}
function compute(n){
 const N=Array(6).fill(0), x=Array.from({length:6},()=>[]), y=Array.from({length:6},()=>[]);
 const distinct=new Map();
 let gridded=0, griddedDeranged=0;
 function visitStrips(s,off){
   if(s===6){
     const p=Array(n).fill(0);
     for(let k=0;k<6;++k)for(let a=0;a<N[k];++a) p[x[k][a]]=y[k][a];
     const key=p.join(","), old=distinct.get(key);
     distinct.set(key,(old||0)+1);++gridded;
     if(p.every((v,i)=>v!==i))++griddedDeranged;
     return;
   }
   const dest=s<3?x:y;
   if(s===3)off=0;
   words(strips[s],N,[],w=>{
     for(const k of strips[s])dest[k].length=0;
     w.forEach((k,i)=>dest[k].push(off+i));
     // Restore current-strip occupations for the next nesting layer.
     for(const k of w)++N[k];
     visitStrips(s+1,off+w.length);
     for(const k of w)--N[k];
   });
 }
 function comps(k,left){if(k===5){N[k]=left;visitStrips(0,0);return;}for(let j=0;j<=left;++j){N[k]=j;comps(k+1,left-j);}}
 comps(0,n);
 let deranged=0, multiplyGridded=0;
 for(const [k,v] of distinct){if(v>1)multiplyGridded++;const p=k===""?[]:k.split(",").map(Number);if(p.every((w,i)=>w!==i))deranged++;}
 return {n,distinct:distinct.size,deranged,gridded,griddedDeranged,multiplyGridded};
}
const max=typeof process==="undefined"?10:Number(process.argv[2]??10);
if(!Number.isInteger(max)||max<0||max>12)throw Error("max_n must be an integer in [0,12]");
for(let n=0;n<=max;++n)console.log(JSON.stringify(compute(n)));
