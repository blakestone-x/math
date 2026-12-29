"use strict";
// Exact check on random Boolean forest CSPs (width 1), with projected visible variables.
// Tests the communication strategy on every distinct visible row and every column mask.
let seed=0x9e3779b9;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function pc(x){let n=0;while(x){x&=x-1;n++;}return n}
function comps(V,edges){let todo=V,out=[];while(todo){let cur=todo&-todo,old=0;while(cur!==old){old=cur;for(const [a,b] of edges){let A=1<<a,B=1<<b;if((V&A)&&(V&B)&&((cur&A)||(cur&B)))cur|=A|B;}}out.push(cur);todo&=~cur;}return out;}
function split(V,vis,edges){
  const D=pc(V&vis);let cut=-1,groups;
  const tries=[0,...Array.from({length:12},(_,i)=>1<<i).filter(x=>V&x)];
  for(const c of tries){const a=comps(V&~c,edges);if(a.every(s=>2*pc(s&vis)<=D)){cut=c;groups=a;break;}}
  if(cut<0)throw Error("no balanced forest separator");
  // Merge groups while their total visible weight remains <= D/2.
  let changed=true;while(changed){changed=false;outer:for(let i=0;i<groups.length;i++)for(let j=i+1;j<groups.length;j++){
    if(2*pc((groups[i]|groups[j])&vis)<=D){groups[i]|=groups[j];groups.splice(j,1);changed=true;break outer;}
  }}
  if(groups.length>3)throw Error("group count");
  return {cut,groups};
}
function getRange(rows,mask,T){return new Set(rows.map(s=>pc(s&mask&T)));}
function protocol(rows,actual,vis,T,edges){
  let initial=getRange(rows,vis,T),k=initial.size;
  if(k===1)return {value:[...initial][0],bits:0,rounds:0,activeChecks:0,k};
  let V=(1<<12)-1; // replaced by union of actual graph vertex mask passed below
  V=edges.V;
  let active=[V],subtotal=0,bits=0,rounds=0,activeChecks=0;
  while(active.some(g=>pc(g&vis)>1)){
    rounds++;
    const next=[];const work=[];
    for(const g of active){
      if(pc(g&vis)<=1){next.push(g);continue;}
      const x=split(g,vis,edges);
      rows=rows.filter(s=>(s&x.cut)===(actual&x.cut));
      if(!rows.length)throw Error("lost witness");
      subtotal+=pc(actual&x.cut&vis&T);bits+=pc(x.cut);
      work.push(x.groups);
    }
    // After revealing all separators of this level, classify independent factors.
    for(const gs of work){bits+=k===2?2:3;for(const g of gs){
      const R=getRange(rows,g&vis,T);
      if(R.size===1)subtotal+=[...R][0];else next.push(g);
    }}
    active=next;
    // Leaves already active might become constant only if dependence exists; independence verifies no issue.
    if(active.length>k-1)throw Error("active factors exceed range budget");
    let product=1;for(const g of active)product*=new Set(rows.map(s=>s&g)).size;
    let union=active.reduce((s,g)=>s|g,0),distinct=new Set(rows.map(s=>s&union)).size;
    if(product!==distinct)throw Error("conditioned active factors not independent");
    activeChecks++;
    if(rounds>Math.ceil(Math.log2(pc(vis))))throw Error("depth");
  }
  for(const g of active){subtotal+=pc(actual&g&vis&T);bits+=pc(g&vis);}
  // Both parties may learn output by a separate log2(k)-bit label if global range size k.
  const cap=(k-1)*(2+(k===2?2:3))*Math.ceil(Math.log2(pc(vis)))+(k-1);
  if(bits>cap)throw Error("bit bound");
  return {value:subtotal,bits,rounds,activeChecks,k};
}
let fixtures=0,infeasible=0,projectedRows=0,columns=0,pairs=0,activeChecks=0,maxBits=0,multiPairs=0,hiddenFixtures=0,twoValuePairs=0;
for(let trial=0;trial<700;trial++){
 const n=2+rand(8),V=(1<<n)-1,edges=[];edges.V=V;
 for(let i=1;i<n;i++)if(rand(5)!==0)edges.push([i,rand(i),1+rand(15)]);
 // Forest edges, arbitrary nonempty binary allowed combinations.
 let unary=Array.from({length:n},()=>1+rand(3));
 if(trial%3===0)unary.fill(3);
 let vis=1+rand(V),rows=[];
 for(let s=0;s<=V;s++){
  if(unary.some((m,i)=>!(m&(1<<((s>>i)&1)))))continue;
  if(edges.some(([a,b,mask])=>!(mask&(1<<(((s>>a)&1)*2+((s>>b)&1))))))continue;
  rows.push(s);
 }
 if(!rows.length){infeasible++;continue;}
 fixtures++;if(vis!==V)hiddenFixtures++;
 const witnesses=new Map();for(const s of rows)if(!witnesses.has(s&vis))witnesses.set(s&vis,s);
 projectedRows+=witnesses.size;
 for(let T=vis;;T=(T-1)&vis){
  columns++;
  for(const actual of witnesses.values()){
   const r=protocol(rows,actual,vis,T,edges);
   if(r.value!==pc(actual&vis&T))throw Error("wrong intersection");
   pairs++;activeChecks+=r.activeChecks;maxBits=Math.max(maxBits,r.bits);
   if(r.k===2)twoValuePairs++;if(r.k>2)multiPairs++;
  }
  if(!T)break;
 }
}
const result={fixtures,infeasible,hiddenFixtures,projectedRows,columns,pairs,twoValuePairs,multiPairs,activeChecks,maxBits};
if(typeof console!=="undefined")console.log(JSON.stringify(result));
