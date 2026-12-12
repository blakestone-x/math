'use strict';
const assert=require('node:assert/strict');
const h=15, edges=Array.from({length:30},(_,k)=>[k%15,(k%15+(k<15?6:7))%15]);
function between(x,a,b){return (x-a+h)%h>0 && (x-a+h)%h<(b-a+h)%h;}
function can(e,f){
 const [a,b]=e,[c,d]=f;
 return a===c||a===d||b===c||b===d||between(c,a,b)!==between(d,a,b);
}
function crossing(e,f){return e.every(x=>!f.includes(x))&&can(e,f);}
const ok=edges.map(e=>edges.reduce((m,f,k)=>can(e,f)?m|(1<<k):m,0));
const force=Array.from({length:15},(_,i)=>(1<<(15+i))|(1<<(15+(i+h-1)%h)));
const full=(1<<30)-1,short=(1<<15)-1;
const maps=Array.from({length:30},(_,t)=>edges.map(([a,b])=>{
 const image=x=>(t%15+(t<15?x:h-x))%h;
 const A=image(a),B=image(b);
 return edges.findIndex(([c,d])=>(A===c&&B===d)||(A===d&&B===c));
}));
assert(maps.every(m=>new Set(m).size===30&&m.every(x=>x>=0)));
function info(mask) {
 const d=Array(15).fill(0),adj=Array.from({length:15},()=>[]);
 for(let p=mask;p;p&=p-1){
  const k=31-Math.clz32(p&-p),[a,b]=edges[k];
  adj[a].push(b);adj[b].push(a);++d[a];++d[b];
 }
 if(d.some(x=>x>3))return;
 const active=d.filter(Boolean).length;
 if(active!==11)return;
 const start=d.findIndex(Boolean), todo=[start], seen=new Set(todo);
 for(let i=0;i<todo.length;++i) for(const v of adj[todo[i]])if(!seen.has(v)){seen.add(v);todo.push(v);}
 if(seen.size!==11)return;
 const inactive=Array.from({length:15},(_,i)=>i).filter(i=>!d[i]);
 let c=0, admissible=[];
 for(let i=0;i<inactive.length;++i)for(let j=i+1;j<inactive.length;++j){
  const e=[inactive[i],inactive[j]];
  let pass=true;
  for(let p=mask;p;p&=p-1)if(!crossing(e,edges[31-Math.clz32(p&-p)])){pass=false;break;}
  if(pass){++c;if(Math.min((e[1]-e[0]+15)%15,(e[0]-e[1]+15)%15)===7)admissible.push(e);}
 }
 return [c,inactive,admissible];
}
function canon(mask){
 return Math.min(...maps.map(m=>{
  let ans=0;for(let p=mask;p;p&=p-1)ans|=1<<m[31-Math.clz32(p&-p)];
  return ans;
 }));
}
const byType=new Map();let labelled=0;
function record(mask){
 const r=info(mask);if(!r)return;
 ++labelled;
 const canonical=canon(mask);
 if(!byType.has(canonical))byType.set(canonical,{orbit:0,potentialChords:r[0], stepSeven:info(canonical)[2], edges:edges.filter((_,k)=>(canonical>>k)&1),six:0});
 const q=byType.get(canonical);
 ++q.orbit;
 if((mask&short)!==0){
  let k=0;for(let p=mask&short;p;p&=p-1)++k;
  q.six=k;
 }
}
function size(m){let n=0;for(;m;m&=m-1)++n;return n;}
function choose(m,allowed,k){
 if(k===0){record(m);return;}
 while(size(allowed)>=k){
  const b=allowed&-allowed,i=31-Math.clz32(b);
  allowed^=b;
  choose(m|b,allowed&ok[i],k-1);
 }
}
for(let s=0;s<=short;++s){
 let needed=s, allowed=full;
 for(let p=s;p;p&=p-1){
  const i=31-Math.clz32(p&-p);needed|=force[i];allowed&=ok[i];
 }
 if((allowed&needed)!==needed)continue;
 const left=10-size(needed);if(left<0)continue;
 for(let p=needed&~short;p;p&=p-1)allowed&=ok[31-Math.clz32(p&-p)];
 if((allowed&needed)!==needed)continue;
 choose(needed,allowed&~short&~needed,left);
}
const types=[...byType].sort((a,b)=>a[0]-b[0]).map(([k,v])=>({canonical:k,...v}));
assert.equal(labelled,555);assert.equal(types.length,20);
assert(types.every(t=>t.potentialChords===4&&t.stepSeven.length===3));
const byCount=Array(5).fill(0);for(const t of types)byCount[t.six]+=t.orbit;
assert.deepEqual(byCount,[15,120,240,150,30]);
console.log(JSON.stringify({labelled,numTypes:types.length,byCount,types}));
