function run(n){
const edges=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)edges.push([a,b]);const m=n+2;let total=0,connected=0,eq=0,shockSets=0,cacheMasks=0;
const pop=x=>{let c=0;while(x){x&=x-1;c++}return c};
function visit(E){total++;const memo=new Map();function conn(mask){if(memo.has(mask))return memo.get(mask);let reach=1,old;do{old=reach;for(let i=0;i<m;i++)if(!(mask>>i&1)){const [a,b]=E[i];if((reach>>a&1)||(reach>>b&1))reach|=(1<<a)|(1<<b)}}while(old!==reach);const v=reach===(1<<n)-1;memo.set(mask,v);return v}
if(!conn(0))return;connected++;const shocks=[];const d=Array(n).fill(0);for(let i=0;i<m;i++){const [a,b]=E[i];d[a]++;d[b]++;for(let j=0;j<i;j++)if(E[j].includes(a)||E[j].includes(b))shocks.push((1<<i)|(1<<j))}
let C=[1,0,0,0];function select(start,mask,k){for(let i=start;i<shocks.length;i++){const z=mask|shocks[i];if(pop(z)>3)continue;shockSets++;if(!conn(z))continue;C[k]++;if(k<3)select(i+1,z,k+1)}}select(0,0,1);cacheMasks+=memo.size;
const s=shocks.length-(n+8),goal=n===4?[1,12,24,4]:[1,12,20,2];let p=goal.slice();for(let i=0;i<s;i++){let a=[0,...p];p.push(0);p=p.map((v,j)=>v+a[j])}if(s<0||C.some((v,j)=>v>p[j]))throw Error(JSON.stringify({E,C,p,s}));if(s===0&&C.every((v,j)=>v===goal[j]))eq++;
}
function rec(i,E){if(E.length===m)return visit(E);for(let j=i;j<=edges.length-m+E.length;j++){E.push(edges[j]);rec(j+1,E);E.pop()}}rec(0,[]);return{n,total,connected,eq,shockSets,cacheMasks}}
console.log(JSON.stringify([4,5,6,7].map(run)));