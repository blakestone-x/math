"use strict";
const assert=require("node:assert/strict"),fs=require("node:fs"),crypto=require("node:crypto");
const input=fs.readFileSync(process.argv[2]||"code643.txt");
assert.equal(crypto.createHash("sha256").update(input).digest("hex"),"2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522");
const C=input.toString("ascii").trim().split(/\s+/).map(x=>parseInt(x,16)>>>0);
const u=0x91f6d109,v=0x93f65109;
function wt(x){let c=0;for(;x;x&=x-1)c++;return c;}
function rank(a){const P=Array(32).fill(0);for(const x of a){let y=(x^a[0])>>>0;while(y){const j=31-Math.clz32(y);if(P[j])y=(y^P[j])>>>0;else {P[j]=y;break;}}}return P.filter(Boolean).length;}
assert.equal(C.length,643);assert.equal(wt(v),15);assert.equal(C[391],u);
assert.deepEqual(C.filter(x=>wt(x^v)<12),[u]);
const remain=C.filter(x=>x!==u), neighbor=[...remain,v];
let min=32;
for(let i=0;i<neighbor.length;i++){assert.equal(wt(neighbor[i]),15);for(let j=0;j<i;j++)min=Math.min(min,wt(neighbor[i]^neighbor[j]));}
assert.equal(min,12);assert.equal(rank(C),20);assert.equal(rank(remain),20);assert.equal(rank(neighbor),21);
console.log("643 words; minimum distance 12; original, retained, and new affine ranks 20, 20, 21");
