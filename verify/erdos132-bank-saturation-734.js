"use strict";
let words=[];
for(let m=0;m<64;m++){
 let w=Array.from({length:6},(_,i)=>m>>i&1);
 if(w.some((x,i)=>i>=2&&w[i-1]===x&&w[i-2]===x))continue;
 let sw=w.flatMap((x,i)=>i&&w[i-1]!==x?[i-1]:[]);
 if(!sw.some(i=>sw.some(j=>j-i>=2)))throw Error("switch matching");
 words.push(w);
}
for(let k=1;k<=6;k++){
 let out=[0,0,0,0];
 for(let n=0;n<k**6;n++){
  let t=n,a=Array.from({length:6},()=>{let x=t%k;t=Math.floor(t/k);return x;});
  if(new Set(a).size!==k)continue;
  for(const w of words){
   let s=[0,1].map(b=>{let v=a.filter((_,i)=>w[i]===b);return v.length+Math.max(...v);});
   out[0]++; if(Math.max(...s)>=8)out[1]++;else if(Math.min(...s)===7)out[2]++;else out[3]++;
  }
 }
 console.log(k,...out);
}
