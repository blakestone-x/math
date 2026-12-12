"use strict";
function crossings(w) {
 const hasTwoAfter = (a,b) => {
  const i=w.indexOf(a);
  return i>=0 && [...w.slice(i+1)].filter(c=>c===b).length>=2;
 };
 const hasTwoBefore = (a,b) => {
  const j=w.lastIndexOf(b);
  return j>=0 && [...w.slice(0,j)].filter(c=>c===a).length>=2;
 };
 return [hasTwoAfter("L","R")||hasTwoBefore("L","R"),
         hasTwoAfter("R","L")||hasTwoBefore("R","L")];
}
function charge(w){
 const switches=[...w.slice(1)].filter((c,i)=>c!==w[i]).length;
 const [x,y]=crossings(w);
 if(!x&&!y)throw Error("unclassified "+w);
 if(switches===1){if(x&&y)throw Error("both despite unit");return "E";}
 return x&&y?"G":"F";
}
const exp=[
 {EE:2,EF:12,EG:4,FF:26,FG:20,GG:4},
 {EE:2,EF:20,EG:8,FF:42,FG:32,GG:6}
];
for(let n=8;n<=9;n++){
 const m={EE:0,EF:0,EG:0,FF:0,FG:0,GG:0};
 for(let row=0;row<2**n;row++){
  const w=row.toString(2).padStart(n,"0").replaceAll("0","L").replaceAll("1","R");
  if(/LLL|RRR/.test(w))continue;
  const t=[charge(w.slice(0,4)),charge(w.slice(-4))].sort().join("");
  m[t]++;
 }
 if(JSON.stringify(m)!==JSON.stringify(exp[n-8]))throw Error("profile");
 console.log((n+1)+" edges: "+JSON.stringify(m));
}
