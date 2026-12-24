// Finite check of good-copy star-free center-group compression and exact maximum far count.
"use strict";
const assert=require("assert");
let graphs=0,configurations=0,valid=0;
function pop(x){let n=0;for(;x;x&=x-1)n++;return n;}
for(let n=1;n<=5;n++){
 const E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 for(let mask=0;mask<2**E.length;mask++){
 const A=Array(n).fill(0);E.forEach(([i,j],k)=>{if(mask>>k&1){A[i]|=1<<j;A[j]|=1<<i;}});
 const ind=[];for(let X=0;X<2**n;X++)if(A.every((v,i)=>!(X>>i&1)||!(v&X)))ind.push(X);
 const alpha=Math.max(...ind.map(pop));
 const neighborInd=A.map(z=>ind.filter(X=>(X&z)===X));
 for(let r=2;r<=4;r++){
 const M=2*n*(r-1)+1,choices=Array.from({length:r},(_,i)=>i).concat(M);let best=0;
 // In a K1,r-free residual, any heavy group (>=r retained centers)
 // has no retained center in neighboring groups; so increase count to M.
 // Each retained center can keep exactly r-1 minus max weighted independent
 // neighborhood size private leaves. Same-group centers independent, private
 // leaves independent of all other neighbors.
 function rec(a){if(a.length<n){for(const x of choices)rec(a.concat(x));return;}configurations++;
 let far=0;
 for(let i=0;i<n;i++)if(a[i]){let W=0;for(const X of neighborInd[i]){let w=0;for(let j=0;j<n;j++)if(X>>j&1)w+=a[j];W=Math.max(W,w);}if(W>=r)return;far+=a[i]*(r-1-W);}
 valid++;best=Math.max(best,far);
 }
 rec([]);assert.strictEqual(best,alpha*M*(r-1));graphs++;
 }
 }
}
console.log(JSON.stringify({graphParameterPairs:graphs,configurations,valid,failures:0}));
