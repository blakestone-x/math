"use strict";
const fs=require("node:fs"),crypto=require("node:crypto"),assert=require("node:assert/strict");
const [cp,fp]=process.argv.slice(2);assert(cp&&fp);
const cb=fs.readFileSync(cp),fb=fs.readFileSync(fp);
assert.equal(crypto.createHash("sha256").update(cb).digest("hex"),"aabbc7b7ebda6b63c495ce6ef1781b63e131b0d5ae0ddfe46da5f1ca2db9498f");
assert.equal(crypto.createHash("sha256").update(fb).digest("hex"),"6112a9c1dcd7c36d9097f7628bad8393a88d026404297ff8cec4c2196dbe71ac");
const core=cb.toString("ascii").trim().split(/\s+/).map(x=>parseInt(x,16)>>>0);
const cand=fb.toString("ascii").trim().split("\n").map(l=>{const [h,...b]=l.split(" ");return [parseInt(h,16)>>>0,b.map(Number)];});
const n=cand.length, pc=x=>{let n=0;for(;x;x&=x-1)n++;return n;};
assert.equal(core.length,614);assert.equal(new Set(cand.map(x=>x[0])).size,n);
const hc=new Set(core);
for(const [w,b] of cand){assert.equal(pc(w),15);assert(!hc.has(w));assert.deepEqual(b,core.map((x,i)=>pc(w^x)<12?i:-1).filter(x=>x>=0));}
const bits=cand.map((_,i)=>1n<<BigInt(i)),map=new Map(bits.map((v,i)=>[v,i]));
const adj=cand.map(([w],i)=>cand.reduce((z,[v],j)=>i!==j&&pc(w^v)<12?z|bits[j]:z,0n));
const pop=x=>{let n=0;for(;x;x&=x-1n)n++;return n;},idx=x=>map.get(x&-x),mem=new Map();
function solve(mask){
 if(!mask)return [0,1n];
 if(mem.has(mask))return mem.get(mask);
 let conn=mask&-mask,fr=conn;
 while(fr){let add=0n;for(let z=fr;z;z&=z-1n)add|=adj[idx(z)];fr=add&mask&~conn;conn|=fr;}
 let ans;
 if(conn!==mask){const a=solve(conn),b=solve(mask^conn);ans=[a[0]+b[0],a[1]*b[1]];}
 else{
  let v=-1,best=-1;for(let z=mask;z;z&=z-1n){const j=idx(z),d=pop(adj[j]&mask);if(d>best){v=j;best=d;}}
  const a=solve(mask^bits[v]),b=solve(mask&~(bits[v]|adj[v]));
  ans=a[0]>b[0]+1?a:a[0]<b[0]+1?[b[0]+1,b[1]]:[a[0],a[1]+b[1]];
 }
 mem.set(mask,ans);return ans;
}
let base=0n;const by1=Array(614).fill(0n),by2=new Map(),census=[0,0,0];
for(let k=0;k<n;k++){
 const b=cand[k][1];census[b.length]++;
 if(!b.length)base|=bits[k];
 else if(b.length===1)by1[b[0]]|=bits[k];
 else{assert.equal(b.length,2);const q=b[0]*614+b[1];by2.set(q,(by2.get(q)??0n)|bits[k]);}
}
assert.deepEqual(census,[64,43,386]);assert.deepEqual(solve(base),[32,125568n]);
const ways=[0n,0n,0n],tested=[0,0,0],tops=[0,0,0],ties=[0,0,0];
function visit(r,add){
 if(pop(add)<r)return;
 tested[r]++;
 const [m,w]=solve(base|add),size=614-r+m;
 assert(size<=646);if(size===646){ways[r]+=w;ties[r]++;}
 tops[r]=Math.max(tops[r],size);
}
visit(0,0n);
for(let i=0;i<614;i++){visit(1,by1[i]);for(let j=i+1;j<614;j++)visit(2,by1[i]|by1[j]|(by2.get(i*614+j)??0n));}
assert.deepEqual(tested,[1,40,2545]);assert.deepEqual(tops,[646,646,646]);assert.deepEqual(ties,[1,20,169]);assert.deepEqual(ways,[125568n,1054176n,4172784n]);
console.log(JSON.stringify({census,tested,tops,ties,ways:ways.map(String),total:String(ways.reduce((x,y)=>x+y,0n)),states:mem.size}));
