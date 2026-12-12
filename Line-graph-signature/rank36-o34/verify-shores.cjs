"use strict";
const ce=(a)=>Math.ceil(5*a/19), mn={2:14,3:13,4:12,5:11};
function fails(O,D,S,Q,delta,threshold) {
 const out=[];
 for(let b=2;b<=D-2;b++)for(let o=mn[b]||6;o<=O-(mn[D-b]||6);o++)
 for(let s=0;s<=S;s++)for(let q=0;q<=Q;q++){
  const p=O-o,t=S-s,c=D-b,w=Q-q;
  if((o-b)%2||(p-c)%2||(o-s)%2||(p-t)%2||s>o||t>p||(q&&s<8)||(w&&t<8)||(3*o-b)/2<o||(3*p-c)/2<p)continue;
  const a=o+(3*s+b)/2-1+delta*q, z=p+(3*t+c)/2-1+delta*w;
  if(ce(a)+ce(z)<threshold)out.push([[o,b,s,q,a],[p,c,t,w,z]].sort((x,y)=>x[4]-y[4]).map(x=>x.join(",")).join(" : "));
 }
 return [...new Set(out)].sort();
}
const result={
 d4t2: fails(32,6,16,2,-2,15),
 d4t3c2: fails(31,9,17,1,-2,16),
 d4t3c3s1: fails(30,6,16,1,-2,15),
 d4t3c3s2: fails(29,5,17,1,-2,15),
 d4t4c3s1: fails(29,9,17,0,0,16),
 d4t4c3s2: fails(28,8,18,0,0,16),
 d4t4c4s11: fails(28,6,16,0,0,15),
 d4t4c4s12: fails(27,5,17,0,0,15),
 d4t4c4s22: fails(26,4,18,0,0,15),
};
console.log(JSON.stringify(result,null,2));
