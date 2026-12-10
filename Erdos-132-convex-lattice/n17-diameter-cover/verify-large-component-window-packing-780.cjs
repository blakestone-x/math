"use strict";
// Enumerate words and compute a shortest gap usage for each reachable charge pair.
function pack(w){
 const dp=Array.from({length:w.length+1},()=>new Map());
 dp[0].set("0,0",0);
 const put=(m,key,used)=>m.set(key,Math.min(m.get(key)??Infinity,used));
 for(let i=0;i<w.length;i++){
  for(const [key,used] of dp[i])put(dp[i+1],key,used);
  let switchCount=0;
  for(let j=i+1;j<w.length;j++){
   switchCount+=+(w[j]!==w[j-1]);
   if(switchCount<2&&!(switchCount===1&&j===i+1))continue;
   for(const [key,used] of dp[i]){
    const [a,b]=key.split(",").map(Number);
    put(dp[j+1],[a+(switchCount===1),b+(switchCount>=2)].join(","),used+j-i+1);
   }
  }
 }
 return dp.at(-1);
}
const want=[[7,2,0,26],[8,1,1,42],[9,0,2,68],[10,2,1,110]];
for(const [m,A,B,count] of want){
 let words=0,exactWithSpare=0,strictDominance=0,hasOnlyTarget=0;
 const worst=new Set();
 for(let x=0;x<2**(m-1);x++){
  const w=x.toString(2).padStart(m-1,"0");
  if(/000|111/.test(w))continue;
  words++;
  const p=pack(w), u=p.get([A,B].join(","));
  if(u<m-1)exactWithSpare++;
  let dom=false;
  for(const [key] of p){
   const [a,b]=key.split(",").map(Number);
   if((a!==A||b!==B)&&2*(a-A)+3*(b-B)>=0&&a-A+b-B>=0){dom=true;break;}
  }
  if(dom)strictDominance++;
  if(!dom&&u<m-1)hasOnlyTarget++;
  if(!(dom||u<m-1))throw Error("no strict certificate: "+w);
  if(!dom&&u<m-1){
   const sw=[...w].map(t=>t==="0"?"1":"0").join("");
   worst.add([w,sw,[...w].reverse().join(""),[...sw].reverse().join("")].sort()[0].replaceAll("0","L").replaceAll("1","R"));
  }
 }
 if(words!==count)throw Error("word coverage");
 console.log([m,words,exactWithSpare,strictDominance,hasOnlyTarget,[...worst].sort().join(",")].join(" "));
}
