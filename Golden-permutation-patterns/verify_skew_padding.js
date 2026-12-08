"use strict";
function patterns(p) {const ans=new Set();for(let s=0;s<2**p.length;s++){let w=p.filter((_,j)=>s&(1<<j)),z=[...w].sort((a,b)=>a-b);ans.add(String.fromCharCode(...w.map(a=>65+z.indexOf(a))));}return ans;}
function direct(u,v){return u+String.fromCharCode(...Array.from(v,c=>c.charCodeAt(0)+u.length));}
function skewComponents(v){let min=Infinity,start=0,ans=[];for(let i=0;i<v.length;i++){min=Math.min(min,v.charCodeAt(i)-65);if(min===v.length-i-1){ans.push(String.fromCharCode(...Array.from(v.slice(start,i+1),c=>c.charCodeAt(0)-min))); start=i+1;}}return ans;}
const G=[1,8,5,2,9,6,3,10,7,4],pg=patterns(G),old=[9,6,3,10,7,4,1,8,5,2];
const qs=[1,2,3].map(g=>old.slice(0,g).concat([11],old.slice(g))),ps=qs.map(patterns);
const B=new Set([...pg,...ps[0],...ps[1],...ps[2]]);

function skew(u,v){return String.fromCharCode(...Array.from(u,c=>c.charCodeAt(0)+v.length))+v;}
function blocks(u){
 const a=skewComponents(u),D=[0];for(let j=1;j<=a.length;j++){let val=Infinity;let w='';for(let i=j-1;i>=0;i--){w=skew(a[i],w);if(pg.has(w))val=Math.min(val,D[i]+1);}D[j]=val;}return D[a.length];
}
const exceptions=[...B].filter(s=>skewComponents(s).every(z=>pg.has(z)));
for(const t of [0,1,2,3]){const pref=exceptions.filter(u=>blocks(u)<=t);const residual=ps.map(C=>{let seen=new Set();for(let u of pref)for(let v of C)seen.add(direct(u,v));return seen.size;});

const expected=[[708,719,630],[285627,290082,253703],[525327,533560,467052],[540881,549371,480912]];
if(B.size!==1311||exceptions.length!==766||exceptions.some(u=>blocks(u)>3)||String(residual)!==String(expected[t])||String(ps.map(C=>C.size-1))!=='707,718,629')throw Error("padding certificate");
console.log({t,prefixes:pref.length,residual});}
