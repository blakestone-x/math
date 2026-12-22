"use strict";
const M=[9,23,10,52,57,37,43,61,13,50,29], N=[39,41,59,34,14,9,11,45,4,25,43], n=11, full=(1<<n)-1;
const assert=(x,msg)=>{if(!x)throw new Error(msg)};
function size(m){let s=0;while(m){m&=m-1;s++}return s}
function rank(V,m){const p=Array(6).fill(0);let r=0;for(let i=0;i<n;i++)if(m&(1<<i)){let a=V[i];while(a){let j=31-Math.clz32(a);if(!p[j]){p[j]=a;r++;break}a^=p[j]}}return r}
const A=[],B=[],hA=Array(7).fill(0),hB=Array(7).fill(0);
for(let m=0;m<=full;m++){const s=size(m);A[m]=rank(M,m);B[m]=rank(N,m);hA[A[m]]=Math.max(hA[A[m]],s);hB[B[m]]=Math.max(hB[B[m]],s);if(m){assert(6*s<=11*A[m],"density M");assert(6*s<=11*B[m],"density N");}}
assert(A[full]===6&&B[full]===6,"rank");
assert(JSON.stringify(hA)==="[0,1,3,5,6,8,11]","hist A");assert(JSON.stringify(hB)==="[0,1,3,5,7,9,11]","hist B");
let size6=0,ga=0,gb=0,both=0,common6=0,common5=0;
for(let m=0;m<=full;m++){let s=size(m);if(s===5&&A[m]===5&&B[m]===5)common5++;if(s!==6)continue;size6++;let a=A[m]===6&&A[full^m]===5,b=B[m]===6&&B[full^m]===5;if(a)ga++;if(b)gb++;if(a&&b)both++;if(A[m]===6&&B[m]===6)common6++;}
assert(size6===462&&ga===156&&gb===112&&both===0&&common6===44&&common5===204,"partition counts");
let masks=[1,1984,62];assert(masks.reduce((a,b)=>a|b,0)===full&&(masks[0]&masks[1])===0&&(masks[0]&masks[2])===0&&(masks[1]&masks[2])===0,"partition");
for(let m of masks)assert(A[m]===size(m)&&B[m]===size(m),"3-color ranks");
console.log(JSON.stringify({hA,hB,size6,ga,gb,both,common6,common5,fractional:"11/6",integral:3,partition:masks}));