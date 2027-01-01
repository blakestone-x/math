"use strict";
let checks=0, instances=0, orientations=0, graphChecks=0;
function bases(D,C){D=BigInt(D);C=BigInt(C);return[D+1n,2n*D*C+1n,D*C*C+1n,2n*D*C*C+1n]}
function label(a,b,bs){a=BigInt(a);b=BigInt(b);let [b0,b1,b2,b3]=bs;return 1n+b0*(a+b)+b0*b1*a*b+b0*b1*b2*(a*a+b*b)+b0*b1*b2*b3*a*b*(a+b)}
function subsets(L,D){let out=[];function r(i,S){if(i===L.length){out.push(S.slice());return}r(i+1,S);if(S.length<D){S.push(L[i]);r(i+1,S);S.pop()}}r(0,[]);return out}
for(let C=2;C<=8;C++)for(let D=1;D<=Math.min(4,C-1);D++){let bs=bases(D,C);for(let a=1;a<=C;a++)for(let b=a+1;b<=C;b++){
 let sa=subsets(Array.from({length:C},(_,i)=>i+1).filter(i=>i!==a),D);
 let sb=subsets(Array.from({length:C},(_,i)=>i+1).filter(i=>i!==b),D);
 const sum=(v,S)=>S.reduce((s,w)=>s+label(v,w,bs),0n);
 let ua=sa.map(S=>[S.includes(b),sum(a,S)]),ub=sb.map(S=>[S.includes(a),sum(b,S)]);
 for(let [x,s] of ua)for(let [y,t] of ub){if(x===y)continue;checks++;if(s===t)throw Error("collision")}
 instances++;
}}
for(let n=1;n<=5;n++){let all=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)all.push([i,j]);for(let mask=0;mask<2**all.length;mask++){let E=all.filter((_,j)=>mask>>j&1);let deg=Array(n).fill(0);for(let [i,j]of E){deg[i]++;deg[j]++}let D=Math.max(...deg);if(D===0)continue;
 let A=Array.from({length:n},()=>new Set());for(let [i,j]of E){A[i].add(j);A[j].add(i)}let col=[];for(let i=0;i<n;i++){let used=new Set();for(let j of A[i]){if(col[j])used.add(col[j]);for(let k of A[j])if(col[k])used.add(col[k])}let c=1;while(used.has(c))c++;col.push(c)}let C=Math.max(...col),bs=bases(D,C),W=E.map(([i,j])=>label(col[i],col[j],bs));
 for(let o=0;o<2**E.length;o++){let sums=Array(n).fill(0n);E.forEach(([i,j],k)=>sums[(o>>k&1)?i:j]+=W[k]);for(let [i,j] of E){graphChecks++;if(sums[i]===sums[j])throw Error("graph collision")};orientations++}
 }}
console.log(JSON.stringify({instances,checks,orientations,graphChecks}));

