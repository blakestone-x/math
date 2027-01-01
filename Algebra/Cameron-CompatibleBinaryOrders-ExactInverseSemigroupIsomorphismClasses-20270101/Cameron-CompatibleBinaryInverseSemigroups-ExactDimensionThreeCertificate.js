// Exact finite exhaustive certificate for Cameron H88, binary field.
"use strict";
function eq(a,b){if(JSON.stringify(a)!==JSON.stringify(b))throw Error(JSON.stringify([a,b]));}
function norm(seq){let sp=[0],m=new Map([[0,0]]),r=1,a=[];for(let x of seq){if(!m.has(x)){for(let y of sp.slice()){let z=y^x;sp.push(z);m.set(z,m.get(y)^r)}r<<=1}a.push(m.get(x))}return a}
const key=a=>norm(a).join("");
let types=new Set();
function per(a,p){if(!a.length){types.add(key(p));return}for(let i=0;i<a.length;i++)per(a.filter((_,j)=>i!==j),p.concat(a[i]))}
per([1,2,3,4,5,6,7],[]);eq(types.size,30);
let lines=[];for(let a=1;a<=7;a++)for(let b=a+1;b<=7;b++){let c=a^b;if(c>b)lines.push([a,b,c])}eq(lines.length,7);
let perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]],adj=new Map();
for(let t of types){let a=t.split("").map(Number),map=new Set();for(let tau of perms){let score=Array(8).fill(0);for(let l of lines){let sorted=l.slice().sort((x,y)=>a.indexOf(x)-a.indexOf(y)),b=tau.map(i=>sorted[i]);for(let i=0;i<3;i++)score[b[i]]+=i}let seq=[1,2,3,4,5,6,7].sort((x,y)=>score[x]-score[y]);if(seq.every((x,i)=>score[x]===i))map.add(key(seq))}
 adj.set(t,[...map].sort())}
let seen=new Set(),classes=[];for(let t of [...types].sort())if(!seen.has(t)){let comp=adj.get(t);for(let x of comp){eq(adj.get(x),comp);if(seen.has(x))throw Error("duplicate class");seen.add(x)}classes.push(comp)}
eq(seen.size,30);
eq(classes,[["1234567","1234576","1247563","1247653"],["1234657","1234756","1247365","1247635"],["1234675","1234765","1247356","1247536"],["1243567","1246753"],["1243576","1245763"],["1243657","1246735"],["1243675","1245736"],["1243756","1243765"],["1245367","1246573"],["1245376","1245673"],["1245637","1246375"],["1246357","1246537"]]);
console.log("PASS: dimension 3 thirty normalized orders, twelve semigroup classes.");
