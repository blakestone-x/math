'use strict';
// Exact population check after the <=2-residue support reduction.
const assert=require('node:assert/strict');
const rows=[];
for(let t=1;t<=4;t++){
 let max=-1,witness=null,count=0;
 for(let A=5-t;A<=12;A++)for(let B=A;B<=12;B++){
  const C=17-A-B-t;
  if(C<1||Math.max(A+C,B+C,A+t,B+t)>12)continue;
  const cap=(a,b)=>!(Math.min(a,b)>=4&&Math.max(a,b)>=5)&&!(Math.min(a,b)>=2&&Math.max(a,b)>=9);
  if(!cap(A,B)||!cap(C,t))continue;
  const E=A*B+t*C;count++;
  if(E>max){max=E;witness={A,B,C,t};}
 }
 rows.push({t,max,witness,count});
}
assert.deepEqual(rows.map(x=>x.max),[24,32,34,34]);
assert(rows.every(x=>x.max<36));
console.log(JSON.stringify(rows));
