"use strict";
const ce=x=>Math.ceil(5*x/19);
const min={2:14,3:13,4:12,5:11};
function forestFailures(O,B,S,Q,target,tree=0){
 const out=[];
 for(let d=2;d<=B-2;++d) for(let o=min[d]||6;o<=O-(min[B-d]||6);++o)
 for(let s=0;s<=S;++s) for(let q=0;q<=Q;++q){
  const p=O-o,t=S-s,e=B-d,w=Q-q;
  if((o-d)%2||(p-e)%2||(s-o)%2||(t-p)%2||s>o||t>p||(q&&s<8)||(w&&t<8)||(3*o-d)/2<o||(3*p-e)/2<p)continue;
  const b=o+(3*s+d)/2-1-2*q,c=p+(3*t+e)/2-1-2*w;
  if(ce(b)+ce(c)+tree<target)out.push([[o,d,s,q,b],[p,e,t,w,c]]);
 }
 const canon=r=>r.sort((a,b)=>a[4]-b[4]||a[0]-b[0]).map(x=>x.join(",")).join(" : ");
 return [...new Set(out.map(canon))].sort();
}
console.log(JSON.stringify({
 d4t2:forestFailures(28,6,16,2,14),
 d4t3c2:forestFailures(27,9,17,1,15),
 d4t3c3:forestFailures(26,6,16,1,15,1),
 d4t4c2:forestFailures(26,12,18,0,16),
 d4t4c3s1:forestFailures(25,9,17,0,16,1),
 d4t4c3s2:forestFailures(24,8,18,0,16,1)
},null,2));
