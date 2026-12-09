"use strict";
const swap=w=>w.replace(/[LR]/g,x=>x==="L"?"R":"L");
const rev=w=>[...w].reverse().join("");
function canonical(w){
 const b=w.split("B"), forms=[];
 for(let i=0;i<2*b.length;i++){
  const x=b.join("B");forms.push(x,rev(x));
  b.push(swap(b.shift()));
 }
 return forms.sort()[0];
}
function forest(w){
 const A=[[1],[0]];let x=0,y=1;
 for(const t of w){
  if(t==="L"||t==="B")x=A.length,A.push([]);
  if(t==="R"||t==="B")y=A.length,A.push([]);
  A[x].push(y);A[y].push(x);
 }
 return A;
}
function match(A){
 const active=Array(A.length).fill(true);
 let k=0;
 while(true){
  let leaf=-1,other=-1;
  for(let i=0;i<A.length;i++)if(active[i]){
   const L=A[i].filter(v=>active[v]);
   if(L.length===1){leaf=i;other=L[0];break;}
  }
  if(leaf<0){
   if(A.some((L,i)=>active[i]&&L.some(j=>active[j])))throw Error("not a forest");
   return k;
  }
  active[leaf]=active[other]=false;k++;
 }
}
function run(){
 let rawN=0,orbitN=0;
 for(let m=4;m<=10;m++){
  const raw=new Set(),orb=new Set(),by=new Map();
  function rec(w){
   if(w.length===m-1){
    const A=forest(w);
    if(A.length>15||A.some(a=>a.length>3))return;
    const nu=match(A);if(nu<4)return;
    raw.add(w);const r=canonical(w);if(orb.has(r))return;
    orb.add(r);
    const k=w.split("B").length,d=A.filter(u=>u.length===3).length;
    const key=k+"/"+nu+"/"+d;by.set(key,(by.get(key)||0)+1);return;
   }
   for(const c of "LRB")rec(w+c);
  }
  rec("");
  rawN+=raw.size;orbitN+=orb.size;
  const data=[...by.entries()].sort((a,b)=>a[0].localeCompare(b[0],undefined,{numeric:true}));
  console.log(m,"raw",raw.size,"orbits",orb.size,"component/matching/degree3",data.map(([x,y])=>x+":"+y).join(" "));
 }
 console.log("totals",rawN,orbitN);
}
run();
