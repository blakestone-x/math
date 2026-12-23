// Exact finite regression for the explicit internal hom in the path-lifting game category.
// Run with node checker.js. This checks finite examples, not a substitute for the symbolic proof.
const assert=require("node:assert/strict");
function range(n){return Array.from({length:n},(_,i)=>i)}
function uniq(a){return [...new Set(a)].sort((x,y)=>x-y)}
function eq(a,b){return a.length===b.length&&a.every((x,i)=>x===b[i])}
function subs(a){let z=[[]];for(const x of a)z=z.concat(z.map(s=>[...s,x]));return z}
function tuples(n,d){let a=[[]];for(let i=0;i<d;i++)a=a.flatMap(x=>range(n).map(j=>[...x,j]));return a}
function games(n){let pairs=[];for(let i=0;i<n;i++)for(let j=0;j<i;j++)pairs.push([i,j]);return subs(pairs).map(E=>{let A=range(n).map(()=>[]);for(let [i,j] of E)A[i].push(j);return A.map(uniq)})}
function rank(A){let b=[];for(let s of A)b.push(s.length?1+Math.max(...s.map(x=>b[x])):0);return b}
function image(a,f){return uniq(a.map(x=>f[x]))}
function homs(A,B){let out=[],f=[];function rec(x){if(x===A.length){out.push(f.slice());return}let I=image(A[x],f);for(let y=0;y<B.length;y++)if(eq(I,B[y])){f.push(y);rec(x+1);f.pop()}}rec(0);return out}
function product(A,B,selective){let E=[];for(let i=0;i<A.length;i++)for(let j=0;j<B.length;j++)E.push(uniq([...A[i].map(k=>k*B.length+j),...B[j].map(k=>i*B.length+k),...(selective?A[i].flatMap(u=>B[j].map(v=>u*B.length+v)):[])]));return E}
function internal(A,B,selective){let b=rank(B),D=tuples(B.length,A.length),r=c=>Math.min(...c.map(x=>b[x]));D.sort((x,y)=>r(x)-r(y));let T=[],counts=new Map;
for(let c of D){let base=A.map(s=>image(s,c)),good=base.every((s,x)=>s.every(y=>B[c[x]].includes(y)));
if(!good){counts.set(c.join(),0n);continue}
function contrib(d,x){return uniq([d[x],...(selective?A[x].map(y=>d[y]):[])])}
let candidates=range(T.length).filter(i=>c.every((_,x)=>contrib(T[i].c,x).every(y=>B[c[x]].includes(y))));
let deficit=[];for(let x=0;x<A.length;x++)for(let y of B[c[x]])if(!base[x].includes(y))deficit.push([x,y]);
let num=0n;for(let J of subs(deficit)){let m=candidates.filter(i=>J.every(([x,y])=>!contrib(T[i].c,x).includes(y))).length;num+=(J.length%2===0?1n:-1n)*(1n<<BigInt(m))}
let set=candidates.length>22?null:subs(candidates);if(!set)throw Error("test size exceeded");let start=T.length;
for(let S of set)if(deficit.every(([x,y])=>S.some(i=>contrib(T[i].c,x).includes(y))))T.push({c,S});
assert.equal(BigInt(T.length-start),num);counts.set(c.join(),num);
}
return T}
let xs=range(3).flatMap(i=>games(i+1)),cases=0,comparisons=0,curries=0,terms=0,maxTerms=0;
for(let selective of [false,true])for(let X of xs)for(let Y of xs){let T=internal(X,Y,selective),E=T.map(a=>a.S);terms+=T.length;maxTerms=Math.max(maxTerms,T.length);cases++;
// Check every evaluation option image.
let P=product(X,E,selective),ev=range(X.length).flatMap(x=>T.map(w=>w.c[x]));assert(P.every((s,u)=>eq(image(s,ev),Y[ev[u]])));
for(let Z of xs){let W=product(X,Z,selective);if(Y.length**W.length>2e5||E.length**Z.length>2e5)continue;let fs=homs(W,Y),gs=homs(Z,E);assert.equal(fs.length,gs.length);comparisons++;
let imageG=gs.map(g=>range(X.length).flatMap(x=>g.map(k=>T[k].c[x])).join()).sort();
assert.deepEqual(imageG,fs.map(f=>f.join()).sort());curries+=fs.length;
}}
console.log({cases,comparisons,curries,terms,maxTerms});

