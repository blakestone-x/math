"use strict";
const row=[9,22,14,1,27,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17];
function choose(n,r,visit){
 function gen(a,i){if(a.length===r){visit(a);return;}
  for(;i<=n-r+a.length+1;i++)gen(a.concat(i),i+1);
 }
 gen([],1);
}
function canonical(w){const s=w.indexOf(1);if(s<0)throw Error("non-standardized word");return w.slice(s).concat(w.slice(0,s)).join(",");}
function signature(prefix,removed,length){
 const remain=Array.from({length:prefix.length},(_,i)=>i+1).filter(x=>!removed.includes(x)).slice(0,length);
 const rank=new Map(remain.map((x,i)=>[x,i+1]));
 return {removed,remain,word:canonical(prefix.filter(x=>rank.has(x)).map(x=>rank.get(x)))};
}

function order(w){let j=w.indexOf(Math.min(...w));return w.slice(j).concat(w.slice(0,j)).join(",");}
function windows(p){return [p.filter(x=>x<=p.length-2),p.filter(x=>x>2).map(x=>x-2)];}
function common(p,b){const [a,c]=windows(p);return order(a.filter(v=>v!==b))===order(c.filter(v=>v!==b));}
function both(p){return common(p,3)&&common(p,16);}
function gapPrediction(p){
 const s=p.filter(x=>x<p.length),i=s.indexOf(3),j=s.indexOf(16);
 if((i+1)%s.length!==j&&(j+1)%s.length!==i)return [];
 const t=s.map(v=>v===3?16:v===16?3:v);
 const h=t.indexOf(p.length-1),prev=t[(h+t.length-1)%t.length]+2,next=t[(h+1)%t.length]+2;
 const first=(p.indexOf(prev)+1)%p.length,last=p.indexOf(next);
 const out=[];for(let e=first;;e=(e+1)%p.length){out.push(e);if(e===last)break;}
 if(out.length>3)throw Error("too many preserving edges");
 return out;
}
for(let n=18;n<=row.length;n++){
 const p=row.filter(x=>x<=n),[a,b]=windows(p),s=a.map(v=>v===3?16:v===16?3:v);
 if(order(a)===order(b)||order(s)!==order(b)||!both(p))throw Error("shift defect at "+n);
 const seen=new Map();
 choose(n,3,d=>{const key=signature(p,d,n-3).word;if(!seen.has(key))seen.set(key,[]);seen.get(key).push(d.join(","));});
 const collisions=[...seen.values()].filter(x=>x.length>1).map(x=>x.sort().join("|")).sort();
 const expect=[[1,2,5].join(",")+"|"+[3,n-1,n].join(","),[1,2,18].join(",")+"|"+[16,n-1,n].join(",")].sort();
 if(String(collisions)!==String(expect))throw Error("row "+n+" unexpected circular three-deletions "+collisions);
 const allowed=p.map((_,e)=>e).filter(e=>both(p.slice(0,e).concat(n+1,p.slice(e))));
 if(String(allowed)!==String(gapPrediction(p).sort((x,y)=>x-y)))throw Error("preserving-edge prediction "+n);
 console.log({n,circularCollisions:collisions,preservingEdges:allowed.map(e=>[p[(e+n-1)%n],p[e]])});
}
