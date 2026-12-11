// Independent marking census and reused rank check, 2026-12-11.
// Place one-masks-8.json and rank.cjs from the pinned batch 977 alongside this file:
// https://github.com/blakestone-x/math/blob/d0d56558c71c9d4188b964715e212e1f8dad085c/Erdos-132-convex-lattice/n17-diameter-cover/h10-one-tree-next22-977/one-masks-8.json
// https://github.com/blakestone-x/math/blob/d0d56558c71c9d4188b964715e212e1f8dad085c/Erdos-132-convex-lattice/n17-diameter-cover/h10-one-tree-next22-977/rank.cjs
// Run node erdos132-ten-hull-eight-diameters-layer-replay.cjs.
// The marking code independently regenerates batch 977's pairs-input.py masks.
// The optional/proof terminal here reuses the pinned rank rules, with trapezoid,
// product-order and circle-union refinements disabled (making the test weaker).
'use strict';
const fs=require('node:fs'), assert=require('node:assert/strict'), p=require('node:path');
const input=JSON.parse(fs.readFileSync(p.join(__dirname,'one-masks-8.json'),'utf8'));

const n=10, V=Array.from({length:n},(_,i)=>i), E=V.flatMap((a)=>V.filter(b=>b>a).map(b=>[a,b]));
const md=a=>(a+n)%n,key=(a,b)=>10*Math.min(md(a),md(b))+Math.max(md(a),md(b)),ab=e=>[Math.floor(e/10),e%10];
function enumerate(U,min,recv){
 const S=new Set(U.map(x=>key(...x))),has=(a,b)=>S.has(key(a,b)), four=(e,f)=>new Set(e.concat(f)).size===4;
 const X=([a,b],[c,d])=>new Set([a,b,c,d]).size<4||((a<c&&c<b)!==(a<d&&d<b));
 const diag=(e,f)=>{const[a,b,c,d]=[...e,...f].sort((x,y)=>x-y);return [key(a,c),key(b,d)];};
 const tip=(a,b,c,d)=>V.some(t=>{let w=md(t-a);return w>0&&w<md(b-a)&&!has(t,c)&&!has(t,d);});
 const Q=E.filter(e=>!S.has(key(...e))&&U.every(f=>X(e,f)||diag(e,f).every(k=>S.has(k))));
 const F=new Set();for(const e of U)for(const [a,b] of [e,[e[1],e[0]]]){let d=md(b-a);for(let i=0;i<=d;i++)for(let j=i+1;j<=d;j++){if(i===0&&j===d)continue;let k=key(a+i,a+j);if(j-i>8||(j-i===8&&!S.has(k)))return;if(j-i>=7&&!S.has(k))F.add(k);}}
 const qids=new Set(Q.map(e=>key(...e)));if([...F].some(k=>!qids.has(k)))return;
 const fkey=(x,y)=>Math.min(x,y)*100+Math.max(x,y), forb=new Set();
 U.forEach((e,i)=>U.slice(i+1).forEach(f=>{if(!four(e,f))return;const[a,b,c,d]=[...e,...f].sort((x,y)=>x-y);if(tip(a,b,c,d)&&tip(c,d,a,b))forb.add(fkey(key(a,d),key(b,c)));if(tip(b,c,a,d)&&tip(d,a,b,c))forb.add(fkey(key(a,b),key(c,d)));}));
 const cp=(x,y)=>!forb.has(fkey(x,y))&&(X(ab(x),ab(y))||diag(ab(x),ab(y)).some(k=>S.has(k)));
 const Fa=[...F];if(Fa.some((e,i)=>Fa.slice(i+1).some(f=>!cp(e,f))))return;
 const Qk=[...qids].filter(k=>!F.has(k)&&Fa.every(f=>cp(k,f)));
 function rec(q,w){if(q.length+w.length<min)return;if(!q.length){recv(w);return;}let[e,...r]=q;rec(r,w);rec(r.filter(f=>cp(e,f)),[...w,e]);}
 rec(Qk,Fa);
}
function c4(W){let A=V.map(()=>0);for(let e of W){let[a,b]=ab(e);A[a]|=1<<b;A[b]|=1<<a;}return V.some(a=>V.some(b=>{let c=A[a]&A[b];return a<b&&(c&(c-1))!==0;}));}

const eligible={}, large=[];
let total=0;
assert.equal(input.length,91);
input.forEach(([U,,min,,known],i)=>{
 let seen=0;
 enumerate(U,min,W=>{
  seen++;
  if(!c4(W)){ eligible[W.length]=(eligible[W.length]??0)+1; if(W.length>=10)large.push([i,U,W.map(ab)]); }
 });
 assert.equal(seen,known,'census for type '+i);
 total+=seen;
});
assert.equal(total,7875);
assert.deepEqual(eligible,{4:2184,5:2835,6:1918,7:752,8:165,9:20,10:1});
assert.equal(large.length,1);
assert.equal(large[0][0],86);
assert.deepEqual(large[0][2],[[0,3],[0,6],[1,4],[1,7],[2,5],[2,8],[3,6],[3,9],[4,8],[4,9]]);
const ninePlus=[];
input.forEach(([U,,min],i)=>enumerate(U,min,W=>{
 if(W.length>=9&&!c4(W))ninePlus.push([i,U,W.map(ab)]);
}));
assert.equal(ninePlus.length,21);
if (process.argv.includes('--list')) {
 console.log(JSON.stringify(ninePlus));
 process.exit(0);
}
console.log(JSON.stringify({total,eligible,large}));
const rankFile=fs.readFileSync(p.join(__dirname,'rank.cjs'),'utf8');
let rank=rankFile.replace("require('node:assert/strict')","assertArg").replace("Number(process.argv.at(-1))","8").replace("JSON.parse(require('node:fs').readFileSync(__dirname+'/rows.json','utf8'))","rows").replace("let x=trap(L,H,true);if(x<0)return null;let y=ordProd(L,H);if(y<0)return null;","let x=0,y=0;").replace("!z||!circleOK(z.L,z.H)","!z");
assert.notEqual(rank,rankFile);
const logs=[];
Function("rows","console","assertArg",rank)(large,{log:(...line)=>logs.push(line)},assert);
assert.equal(logs.length,3);
assert.deepEqual(logs.slice(1).map(s=>JSON.parse(s[1])),[{c:0,visits:722,leaves:0,complete:true},{c:1,visits:1393,leaves:0,complete:true}]);
logs.forEach(s=>console.log(...s));

// Full high-mark sweep (all pinned necessary hull-rank rules enabled).
const full=rankFile.replace("require('node:assert/strict')","assertArg").replace("Number(process.argv.at(-1))","8").replace("JSON.parse(require('node:fs').readFileSync(__dirname+'/rows.json','utf8'))","rows").replace("budget=90000","budget=16000");
const all=[];
Function("rows","console","assertArg",full)(ninePlus,{log:(...line)=>all.push(line)},assert);
assert.equal(all.filter(s=>s[0]==="START").length,21);
assert.equal(all.filter(s=>s[0]==="ASSIGN").length,0);
const totalVisits=[0,0], completeCounts=[0,0];
for(const line of all.filter(s=>typeof s[0]==="number")){
 const x=JSON.parse(line[1]); assert.equal(x.complete,true); assert.equal(x.leaves,0);
 totalVisits[x.c]+=x.visits; completeCounts[x.c]++;
}
assert.deepEqual(totalVisits,[12998,13606]);
assert.deepEqual(completeCounts,[21,21]);
console.log(JSON.stringify({totalVisits,completeCounts}));

