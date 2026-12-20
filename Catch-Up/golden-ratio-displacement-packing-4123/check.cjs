"use strict";
const assert=require("node:assert/strict");
function sgn(a,b){ // a+b φ
 const c=2*a+b;
 if(c===0||b===0||Math.sign(c)===Math.sign(b))return Math.sign(c||b);
 return c*c>5*b*b?Math.sign(c):Math.sign(b);
}
let checked=0;
for(let b=1;b<=12;b++)for(let q=1;q<=Math.min(4,b>>1);q++){
 function urec(U,used){
  if(U.length===q){wrec(U,used,0,0,0,0);return;}
  for(let u=(U.at(-1)||0)+1;u<=b;u++)urec([...U,u],used|(1<<u));
 }
 function wrec(U,used,j,minus,plus,last){
  if(j===q){assert(sgn(last-q+plus+1,-q+minus+1)>=0);checked++;return;}
  for(let w=U[j]+1;w<=b;w++)if(!(used&(1<<w))){
   const off=w-U[j]-j-1;wrec(U,used|(1<<w),j+1,Math.max(minus,-off),Math.max(plus,off),w);
  }
 }
 urec([],0);
}
assert.equal(checked,104962);
console.log({checked});
