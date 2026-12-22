
const results=[];
for(let back=0;back<3;back++){
let arcs=[];const add=(a,b)=>arcs.push([a,b]),und=(a,b)=>{add(a,b);add(b,a)};
for(let i=0;i<4;i++)und(i,(i+1)%4);und(1,4);und(3,5);
for(let i=0;i<3;i++){let pa=i===0?[4,0,5]:i===1?[4,2,5]:[4,5];if(i===back)pa.reverse();for(let j=1;j<pa.length;j++)add(pa[j-1],pa[j])}
let cand=[],deg=Array(6).fill(0),chosen=[];
function gen(i){if(i===arcs.length){if(chosen.length>=2&&deg.every(x=>x===0||x===2))cand.push(chosen.reduce((m,j)=>m|1<<j,0));return;}gen(i+1);let[a,b]=arcs[i];if(deg[a]<2&&deg[b]<2){deg[a]++;deg[b]++;chosen.push(i);gen(i+1);chosen.pop();deg[a]--;deg[b]--;}}
gen(0);cand.sort((a,b)=>a.toString(2).replace(/0/g,'').length-b.toString(2).replace(/0/g,'').length);
let out=Array.from({length:6},(_,v)=>arcs.map((a,j)=>a[0]===v?j:-1).filter(j=>j>=0)),path=[],count=0,fail=0,certCounts={};
function check(){count++;for(let mask of cand){let seq=path.filter(i=>mask>>i&1),parent=[0,1,2,3,4,5],root=i=>parent[i]===i?i:root(parent[i]);for(let i=0;i<seq.length;i++)parent[root(arcs[seq[i]][1])]=root(arcs[seq[(i+1)%seq.length]][0]);if(seq.every(j=>root(arcs[j][0])===root(arcs[seq[0]][0])&&root(arcs[j][1])===root(arcs[seq[0]][0]))){certCounts[seq.length]=(certCounts[seq.length]||0)+1;return;}}fail++;throw Error("unspliced trail "+JSON.stringify(path.map(i=>arcs[i])));}
function dfs(v,used){if(path.length===arcs.length){if(v!==5)throw Error("end");check();return;}for(let i of out[v])if(!(used>>i&1)){path.push(i);dfs(arcs[i][1],used|1<<i);path.pop();}}
dfs(4,0);if(cand.length!==428||count!==[5760,5760,6144][back]||fail!==0)throw Error("count");results.push({back,count,fail,candidates:cand.length,certCounts});}
console.log(JSON.stringify(results));
