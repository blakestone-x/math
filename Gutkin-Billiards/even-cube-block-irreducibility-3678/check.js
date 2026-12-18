// Exact modular replay for the n=1350 Gutkin candidate; run with Node.
"use strict";
function pow(b,e,m){let a=1n;b%=m;while(e){if(e&1n)a=(a*b)%m;b=(b*b)%m;e>>=1n;}return a;}
function ck(test,message){if(!test)throw Error(message);}
const n=1350n,L=19n,M=71n,B=n+1n;
ck(L*M===n-1n && B%7n===0n,"candidate product");
const mod19Squares=Array.from({length:19},(_,k)=>BigInt(k*k)%L);
ck(pow(M,n-1n,L)*45n%L===10n&&!mod19Squares.includes(10n),"C=15 excludes K=45");
ck(pow(M,n-1n,L)*15n%L===16n,"C=45 mod19");
const ord=[];for(let j=1n;j<=18n;j++)if(pow(2n,j,L)===1n)ord.push(j);
ck(ord.length===1&&ord[0]===18n&&pow(2n,4n,L)===16n,"exact order");
ck((n-2n-4n)%3n===0n && pow(2n,3n,7n)===1n && pow(L,n-1n,7n)*45n%7n===2n,"contradiction mod7");
let tested=0,survivors=0;
for(const C of [15n,45n])for(let d=2n;d<n-2n;d+=2n){
 const K=(n/2n)/C,e=n-2n-d;
 tested++;
 if([M,B].every(m=>C*pow(L,n-1n,m)%m===pow(2n,d,m))&&
    [L,B].every(m=>K*pow(M,n-1n,m)%m===pow(2n,e,m)))survivors++;
}
ck(survivors===0 && tested===1346,"no candidate satisfies both factors");
console.log("PASS",tested,"even complementary degree / endpoint cases, no survivors");
