"use strict";
const a=require("node:assert/strict");
let A=1n,B=1n;
for(let j=1n;j<=8n;j++){A*=2000n-234n*j;B*=2000n-117n*(8n+j);}
a.equal(A,85646314096134522142720n);a.equal(B,1816285011062767974400n);
a(4n**2000n*A**117n>5n**2000n*B**117n);
a(23n**8n*5n**3n>25n**8n*4n**3n);
a(23n**39n*8n**7n>25n**39n*5n**7n);
a((133n*21n-250n)*2n*5n>8n*149n*21n);
console.log("Exact even- and odd-order guards passed.");
