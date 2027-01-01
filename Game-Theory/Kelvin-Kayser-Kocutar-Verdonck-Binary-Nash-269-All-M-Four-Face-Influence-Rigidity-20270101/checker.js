"use strict";
const assert=b=>{if(!b)throw Error("mismatch")};
let hist=[],count=0;
for(let a=0;a<=8;a++)for(let b=0;b<=8-a;b++)for(let c=0;c<=8-a-b;c++){
 const d=8-a-b-c,p=Math.floor((b+4*c+4*d)/4),q=Math.floor((5*a+4*b+4*c+3*d)/2),r=2*(b+d)+c;
 const w=6*p+10*q+15*r+270;count++;
 if(w>678)hist.push([a,b,c,d,p,q,r,w]);
}
assert(count===165&&JSON.stringify(hist)===JSON.stringify([[0,4,0,4,5,14,16,680],[0,8,0,0,2,16,16,682]]));
console.log(JSON.stringify({fourFacetAssignments:count,exceptions:hist}));
function C(n,k){if(k<0n||k>n)return 0n;let a=1n;for(let i=1n;i<=k;i++)a=a*(n-i+1n)/i;return a}
const D=[1n,0n];for(let j=2;j<=30;j++)D[j]=BigInt(j-1)*(D[j-1]+D[j-2]);
const odd=x=>x%2n===0n?x-1n:x;
const rows=[];
for(let m=6n;m<=30n;m++){
 const p2=2n**(m-4n),vNum=p2*(3n+4n*m*(m-1n)+12n*C(m,3n)),vDen=3n;
 let high=0n;for(let j=4n;j<=m;j++)high+=2n**(m-j)*C(m,j)*D[Number(j)];
 const newBound=odd(vNum/vDen+high);
 const k=m/2n, F=2n**(m-3n)*C(m,3n);
 // 2(m-2) U = 2(2m+1)F - 2^m [C(k,3)+(m/2-k) C(k,2)]
 const Uden=4n*(m-2n),Unum=4n*(2n*m+1n)*F-2n**m*(2n*C(k,3n)+(m-2n*k)*C(k,2n));
 const DeltaNum=2n**(m-6n)*(m%2n===0n?m*(m+9n):(m-1n)*(m+10n)),DeltaDen=5n;
 const oldRealNum=Unum*DeltaDen-DeltaNum*Uden,oldRealDen=Uden*DeltaDen;
 const gapNum=oldRealNum*vDen-vNum*oldRealDen,gapDen=oldRealDen*vDen;
 assert(gapNum*60n===gapDen*p2*(7n*m*(m-1n)-60n));
 const oldFloatFloor=oldRealNum/oldRealDen;
 assert(newBound<odd(oldFloatFloor+high));
 if(m<=10n)rows.push([String(m),String(newBound)]);
}
assert(JSON.stringify(rows)===JSON.stringify([["6","1817"],["7","13355"],["8","108763"],["9","984393"],["10","9859301"]]));
console.log(JSON.stringify({newBound5:269,allMComparisons:25,rows}));console.log("PASS");
