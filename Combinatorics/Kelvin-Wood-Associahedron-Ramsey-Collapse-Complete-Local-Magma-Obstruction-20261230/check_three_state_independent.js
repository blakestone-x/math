// Independent exact three-state odd-cycle obstruction, interval-set adjacency.
const max=9,T=[[],[{a:null,b:null,n:1,d:[]}]];
for(let n=2;n<=max;n++){T[n]=[];for(let i=1;i<n;i++)for(const a of T[i])for(const b of T[n-i]){let d=a.d.concat(b.d.map(([x,y])=>[x+i,y+i]));if(i>1)d.push([0,i-1]);if(n-i>1)d.push([i,n-1]);T[n].push({a,b,n,d})}}
const E=T.map(L=>{let e=[];for(let i=0;i<L.length;i++){let S=new Set(L[i].d.map(x=>x.join(',')));for(let j=i+1;j<L.length;j++)if(L[j].d.filter(x=>S.has(x.join(','))).length===L[i].d.length-1)e.push([i,j])}return e});

let Q=new Int8Array(9),remain=Array.from({length:19683},(_,i)=>i),counts=[];
function val(t){return t.a?Q[3*val(t.a)+val(t.b)]:0}
for(let n=4;n<=max;n++){
 const adj=T[n].map(()=>[]);for(const [i,j] of E[n]){adj[i].push(j);adj[j].push(i)}
 remain=remain.filter(id=>{let k=id;for(let i=0;i<9;i++){Q[i]=k%3;k=Math.floor(k/3)}let z=T[n].map(val),c=new Int8Array(z.length).fill(-1);for(let i=0;i<z.length;i++){if(c[i]>=0)continue;c[i]=0;let a=[i];for(let p=0;p<a.length;p++){let v=a[p];for(let u of adj[v]){if(z[v]!==z[u])continue;if(c[u]===c[v])return false;if(c[u]<0){c[u]=1-c[v];a.push(u)}}}}return true});counts.push([n,remain.length]);}
console.log(JSON.stringify({counts,remain}));if(remain.length)throw Error("survivor");

