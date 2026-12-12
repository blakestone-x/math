"use strict";
const expected={
 LLRLLR:"0,1;1,1;2,0", LLRLRL:"0,1;1,1;2,0", LLRLRR:"0,1;2,0",
 LLRRLL:"0,1;2,0", LLRRLR:"0,1;1,1;2,0", LRLLRL:"0,1;0,2;1,1;2,0",
 LRLRLR:"0,1;0,2;1,1;2,0;3,0", LRLRRL:"0,1;1,1;2,0;3,0", LRRLLR:"0,1;1,1;2,0;3,0"
};
const reps=new Set();let admissible=0;
for(let j=0;j<64;j++){
 const w=j.toString(2).padStart(6,"0").replaceAll("0","L").replaceAll("1","R");
 if(/LLL|RRR/.test(w))continue;
 admissible++;
 const s=[...w].map(c=>c==="L"?"R":"L").join("");
 reps.add([w,s,[...w].reverse().join(""),[...s].reverse().join("")].sort()[0]);
}
if(admissible!==26||reps.size!==9)throw Error("word coverage");
for(const w of [...reps].sort()){
 const intervals=[];
 for(let i=0;i<6;i++)for(let j=i+2;j<=6;j++){
  let changes=0;for(let k=i+1;k<j;k++)changes+=+(w[k]!==w[k-1]);
  if(changes>=2||changes===1&&j===i+2)
   intervals.push({a:+(changes===1),b:+(changes>=2),mask:(1<<j)-(1<<i)});
 }
 const weights=new Map();
 (function visit(i,mask,a,b){
  if(i===intervals.length){
   const used=mask.toString(2).replaceAll("0","").length,key=a+","+b;
   weights.set(key,Math.min(used,weights.get(key)??6));
  }else{
   visit(i+1,mask,a,b);
   const e=intervals[i];if(!(e.mask&mask))visit(i+1,mask|e.mask,a+e.a,b+e.b);
  }
 })(0,0,0,0);
 const observed=[...weights.keys()].filter(x=>x!=="0,0"&&x!=="1,0").sort().join(";");
 if(observed!==expected[w])throw Error(w+" "+observed);
 const winner=weights.has("3,0")?"3,0":weights.has("0,2")?"0,2":weights.has("1,1")?"1,1":"2,0";
 if((winner==="2,0"||winner==="1,1")&&weights.get(winner)>=6)throw Error("must leave a gap");
 console.log(w+" "+observed+" strongest="+winner+" uses "+weights.get(winner)+" gaps");
}
