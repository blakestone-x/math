"use strict";
const assert=require("node:assert/strict");
const s=20000n,q=40500n,a=13400n,p=11000n;
assert.equal(2n*q/5n-4n*p+(2n*q-2n*s)*a/s,-330n);
assert.equal(5n*q-(5n*s+5n*q)*a/s,-175n);
for(const [k,n] of [[1n,3n],[2n,16n]]) assert.equal(3n*k+10n*(k-1n),n);
