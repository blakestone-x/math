// Independent exact four-state root-only obstruction, interval-set adjacency.
const max=7,T=[[],[{a:null,b:null,n:1,d:[]}]];
for(let n=2;n<=max;n++){T[n]=[];for(let i=1;i<n;i++)for(const a of T[i])for(const b of T[n-i]){let d=a.d.concat(b.d.map(([x,y])=>[x+i,y+i]));if(i>1)d.push([0,i-1]);if(n-i>1)d.push([i,n-1]);T[n].push({a,b,n,d})}}
const E=T.map(L=>{let e=[];for(let i=0;i<L.length;i++){let S=new Set(L[i].d.map(x=>x.join(',')));for(let j=i+1;j<L.length;j++)if(L[j].d.filter(x=>S.has(x.join(','))).length===L[i].d.length-1)e.push([i,j])}return e});
const Q=new Int8Array(16).fill(-1);Q[0]=1;
let nodes=0,prunes=Array(max+1).fill(0),survivors=0;
function value(t){if(!t.a)return 0;let a=value(t.a),b=value(t.b);if(a<0)return a;if(b<0)return b;let i=a*4+b;return Q[i]<0?-1-i:Q[i]}
function go(){nodes++;for(let n=3;n<=max;n++){let Z=T[n].map(value);for(let [i,j] of E[n])if(Z[i]>=0&&Z[i]===Z[j]){prunes[n]++;return}let freq=Array(16).fill(0);for(let z of Z)if(z<0)freq[-1-z]++;let m=Math.max(...freq);if(m){let k=freq.lastIndexOf(m);for(let v=0;v<4;v++){Q[k]=v;go()}Q[k]=-1;return}}survivors++}
go();console.log(JSON.stringify({nodes,prunes,survivors,graphs:T.map((L,n)=>[n,L.length,E[n].length])}));if(survivors)throw Error("survivor");

