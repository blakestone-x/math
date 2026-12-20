"use strict";
const assert=require("node:assert/strict");
for(let k=3n;k<=100n;k++){
 const n=k**3n;
 // 16 times the bound with n/(n-1) replaced by 9/8.
 assert(32n*n >= 8n*(k-1n)*(k+1n)**2n+48n*k*k+18n*(k*k-1n));
 if(k<4n)continue;
 const N=(8n*(k-1n))**(k-1n), B=2n*N+6n, X=8n*k-1n;
 assert(N>=n);assert(B<=X**(k-1n));
 assert((8n*k)**k-X**k>=B+2n*k-4n);
}
console.log("integer guards passed");
