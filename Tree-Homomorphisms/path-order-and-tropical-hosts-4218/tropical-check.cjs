'use strict';
const A=b=>{if(!b)throw Error('assert')};
let st=123401,profiles=0;const R=n=>((st=Math.imul(st,1664525)+1013904223|0)>>>8)%n;
function min(p,s,w){const n=p.length,d=Array.from({length:n},()=>[0,s]);for(let i=n-1;i>0;i--)for(let j=0;j<2;j++)d[p[i]][j]+=Math.min(d[i][0]+w[j],d[i][1]+w[1+j]);return Math.min(...d[0])}
for(let E=3;E<=27;E++)for(let rep=0;rep<40;rep++){
 const p=Array.from({length:E+1},(_,i)=>i?R(i):-1);
 for(let j=0;j<32;j++){const s=R(16),w=[R(14),R(14),R(14)],u=min(p,s,w);
 for(let m=3;m<=E;m+=2){const v=min(Array.from({length:m+1},(_,i)=>i-1),s,w);A(m*u<=E*v);profiles++}}
}
console.log({profiles});
