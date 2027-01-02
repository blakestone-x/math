// Portable exact diagnostic for degree-splittability threshold proofs.
"use strict";
function assert(x,msg){if(!x)throw Error(msg)}
function deg(n,E){const d=Array(n).fill(0);for(const[u,v]of E){d[u]++;d[v]++}return d}
function conn(n,E){const a=Array.from({length:n},()=>[]);for(const[u,v]of E){a[u].push(v);a[v].push(u)}const seen=new Set([0]),q=[0];for(let i=0;i<q.length;i++)for(const v of a[q[i]])if(!seen.has(v)){seen.add(v);q.push(v)}return seen.size===n}
function split(n,E){
 if(E.length%2===1){for(let i=0;i<E.length;i++)if(split(n,E.filter((e,j)=>i!==j)))return true;return false}
 const m=E.length,h=m/2,d=deg(n,E),r=Array(n).fill(0);
 function rec(i,k){if(k>h||k+m-i<h)return false;if(i===m){const z=Array(n+1).fill(0);for(let v=0;v<n;v++){z[r[v]]++;z[d[v]-r[v]]--}return z.every(x=>x===0)}
   const[u,v]=E[i];r[u]++;r[v]++;if(rec(i+1,k+1))return true;r[u]--;r[v]--;return rec(i+1,k)}
 return rec(0,0)
}
function cyc(a,ds){let t=0;const E=[];for(let j=0;j<ds.length;j++){for(let i=0;i<ds[j];i++)E.push([(t+i)%a,a+j]);t+=ds[j]}return [a+ds.length,E]}
function cb(k){if(k===1)return [6,[[0,1],[1,2],[2,0],[0,3],[1,4],[2,5]]];if(k%2===1)return cyc(2*k+2,[...Array(k).fill(k+2),...Array(k).fill(k)]);return k===2?cyc(7,[5,3,3,3]):cyc(2*k,[k+3,...Array(2*k-3).fill(k+1)])}
function dis(k){let d,e;if(k%4===1){d=k;e=k+1}else if(k%4===2){d=k+1;e=k}else if(k%4===3)return cb(k);else{d=k+1;e=k+2}
 let n=2*d,E=[];for(let i=0;i<d;i++)for(let j=0;j<d;j++)E.push([i,d+j]);function clique(s){for(let i=0;i<s;i++)for(let j=i+1;j<s;j++)E.push([n+i,n+j]);n+=s}clique(e+1);if(k%4===0)clique(k+1);return[n,E]}
let graphs=0,connected=0,below=0,witnesses=0;
for(let n=2;n<=6;n++){
 const all=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)all.push([i,j]);
 for(let m=0;m<2**all.length;m++){
   const E=all.filter((e,j)=>m>>j&1),d=deg(n,E),k=Math.min(...d),D=Math.max(...d);
   if(k===0)continue;graphs++;const c=conn(n,E);if(c)connected++;
   const bound=c?k+(k%2?2:3):k+([1,2].includes(k%4)?1:2);
   if(D<bound){below++;assert(split(n,E),"threshold violation n="+n+" mask="+m)}
 }
}
for(let k=1;k<=100;k++){
 const[n,E]=cb(k),d=deg(n,E);assert(conn(n,E),"connected witness");assert(Math.min(...d)===k&&Math.max(...d)===k+(k%2?2:3),"connected degrees");assert(E.length%2===0,"connected even");assert(new Set(E.map(e=>e.join(","))).size===E.length,"simple");
 if(k===1||k===2)assert(!split(n,E),"small connected witness must fail");
 if(k%2===1){assert(d.every(x=>x%2===1)&&d.filter(x=>x===k).length%2===1&&d.filter(x=>x===k+2).length%2===1,"odd-degree counts")}
 else{const a=k===2?7:2*k;assert(d.slice(0,a).every(x=>x===k)&&d.slice(a).filter(x=>x===k+1).length%2===1&&d.slice(a).filter(x=>x===k+3).length%2===1,"even-degree parity counts")}
 const[N,F]=dis(k),f=deg(N,F);assert(Math.min(...f)===k&&Math.max(...f)===k+([1,2].includes(k%4)?1:2),"unrestricted degrees");assert(F.length%2===0,"unrestricted even");if(k<=2)assert(!split(N,F),"small unrestricted witness fails");witnesses+=2;
}
console.log(JSON.stringify({graphs,connected,below,witnesses,result:"PASS"}));
