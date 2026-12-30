
const w=[5,2,9,7,4,1,11,3,12,6,14,15,8,13], S=new Set([1,3,6,8]), pat=[3,2,5,6,1,4];
let stats={baseCombinations:0,baseGapCombinations:0,invalidBaseGaps:0,intervals:[],inflatedCombinations:0,inflatedGapCount:0,invalidInflatedGaps:0};
function match(a,p){for(let j=0;j<a.length;j++)for(let i=0;i<j;i++)if((a[i]<a[j])!=(p[i]<p[j]))return false;return true}
function contains(w,p,field){let a=[];function rec(i){if(a.length===p.length){stats[field]++;return match(a,p)}for(let j=i;j<=w.length-(p.length-a.length);j++){a.push(w[j]);if(rec(j+1)){a.pop();return true}a.pop()}return false}return rec(0)}
if(contains(w,pat,"baseCombinations"))throw Error("base avoiding failed");
for(let i=0;i<=w.length;i++)if(!contains([...w.slice(0,i),10,...w.slice(i)],pat,"baseGapCombinations"))stats.invalidBaseGaps++;
for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){let a=pat.slice(i,j+1);if(Math.max(...a)-Math.min(...a)===j-i)stats.intervals.push([i+1,j+1])}
for(let tau of [[1,2],[2,1],[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]]){
 let t=tau.length,base=x=>x+[...S].filter(y=>y<x).length*(t-1)-1;
 let W=w.flatMap(x=>S.has(x)?tau.map(y=>base(x)+y):[base(x)+1]), p=[t+2,t+1,t+4,t+5,...tau,t+3], j=base(10)+1;
 if(contains(W,p,"inflatedCombinations"))throw Error("inflated avoidance failed");
 for(let i=0;i<=W.length;i++){stats.inflatedGapCount++;if(!contains([...W.slice(0,i),j,...W.slice(i)],p,"inflatedCombinations"))stats.invalidInflatedGaps++}
}
if(stats.invalidBaseGaps||stats.invalidInflatedGaps)throw Error("blocking failed");
console.log(JSON.stringify(stats))
