const w=[5,2,9,7,4,1,11,3,12,6,14,15,8,13],p=[3,2,5,6,1,4],S=[1,3,6,8];
const W=[[10,9,14,15,8,13],[5,2,9,10,1,6],[5,4,10,11,3,6],[11,10,14,15,8,13],[9,7,11,12,6,10]];
const rank=a=>a.map(x=>1+a.filter(y=>y<x).length).join(",");
function assert(x){if(!x)throw Error("check failed")}
let count=0;function scan(i,a){if(a.length===6){count++;assert(rank(a)!==p.join(","));return}for(let k=i;k<=w.length-6+a.length;k++)scan(k+1,[...a,w[k]])}scan(0,[]);
let pairs=[];for(let l=2;l<=5;l++)for(let i=0;i+l<=6;i++){let a=p.slice(i,i+l);if(Math.max(...a)-Math.min(...a)===l-1)pairs.push([i,l]);}assert(JSON.stringify(pairs)==="[[0,2],[2,2]]");
let intervals=W.map(v=>{assert(rank(v)===p.join(","));let i=v.indexOf(10),L=v.slice(0,i).map(x=>w.indexOf(x)),R=v.slice(i+1).map(x=>w.indexOf(x));assert(L.concat(R).every(x=>x>=0));assert(L.concat(R).every((x,j,a)=>!j||a[j-1]<x));return [L.length?L.at(-1)+1:0,R.length?R[0]:w.length]});
for(let i=0;i<=w.length;i++)assert(intervals.some(([a,b])=>a<=i&&i<=b));
let inside=S.map(x=>{let j=w.indexOf(x);assert(w.slice(j+1).every(y=>y>x));let ids=W.map((v,i)=>!v.includes(x)&&intervals[i][0]<=j&&j+1<=intervals[i][1]?i+1:null).filter(x=>x);assert(ids.length);return [x,ids]});
assert([...new Set(W.map(v=>Math.min(...v)))].sort((a,b)=>a-b).join(",")===S.join(","));
console.log({sourceSubsequences:count,properIntervals:pairs,blockingIntervals:intervals,coveredGaps:15,internalBlockWitnesses:inside});
