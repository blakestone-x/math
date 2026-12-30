"use strict";
function gcd(a,b){while(b){let t=a%b;a=b;b=t}return Math.abs(a)}
let checked=0, coll=0, roots=0, residues=0, cases=0, fail=0;
for(const [A,B,C] of [[1,1,1],[1,4,1],[3,9,1],[1,6,2],[2,3,4],[3,2,1],[2,1,6],[1,3,1],[2,2,2]]) {
  const R=(A+C)*((A+B)**2+(B+C)**2);
  const P=(k,u)=>u*(A*k*k+(A-B)*k*u+(A+C)*u*u);
  const D=(k,u)=>k*(k*k+2*k*u+2*u*u);
  const seen=new Map();
  for(let k=1;k<=70;k++) for(let u=1;u<=70;u++) if(gcd(k,u)===1) {
    checked++;
    const p=P(k,u),d=D(k,u),h=gcd(p,d);
    if(R%h||h!==gcd(gcd(P(k%R,u%R),D(k%R,u%R)),R)) fail++;
    if(p>0) {
      const a=p/h,j=d/h,v=k+u; roots++;
      const val=-a*v**3+(a+A*j)*v*v*u-(a+(A+B)*j)*v*u*u+(a+(A+B+C)*j)*u**3;
      if(!Number.isSafeInteger(val)||val!==0||gcd(a,j)!==1) fail++;
      const z=a+","+j; coll+=seen.has(z)?1:0; seen.set(z,true);
    }
  }
  for(let a=0;a<R;a++) for(let b=0;b<R;b++) if(gcd(gcd(a,b),R)===1) {
    residues++; const h=gcd(gcd(P(a,b),D(a,b)),R), c=R-1;
    if(gcd(gcd(P((a*c)%R,(b*c)%R),D((a*c)%R,(b*c)%R)),R)!==h) fail++;
  }
  cases++;
}
console.log({cases,checked,roots,coll,residues,fail});
if(fail||cases!==9||checked!==26883||roots!==24535||coll!==4||residues!==1145568) process.exitCode=1;
