const totals=[];
const expected = [[0,1,1,0,0,0],[1,1,4,2,2,1],[2,2,14,8,8,4],[3,6,48,27,27,12],[4,23,166,88,88,33],[5,98,584,287,287,88],[6,428,2092,948,948,232],[7,1855,7616,3185,3185,609],[8,7906,28102,10896,10896,1596],[9,33118,104824,37943,37943,4180]];
const limit = Number(process.argv[2] ?? 8);
if (!Number.isInteger(limit) || limit < 0 || limit > 9) throw Error("Choose a size from 0 through 9.");
for(let n=0;n<=limit;n++){
 const a=Array.from({length:n},(_,i)=>i+1);let N=0,V=0,H=0,W=0,Q=0;
 function go(k){
 if(k<n){for(let i=k;i<n;i++){[a[k],a[i]]=[a[i],a[k]];go(k+1);[a[k],a[i]]=[a[i],a[k]];}return;}
 const G=Array.from({length:n+1},()=>Array(n+1).fill(false));
 for(let x=0;x<=n;x++)for(let y=0;y<=n;y++){
  const q=[[],[],[],[]];for(let i=0;i<n;i++)q[2*(i>=x)+(a[i]>y?1:0)].push(a[i]);
  G[x][y]=q.every((w,j)=>w.every((u,i)=>i===0||(j===0?w[i-1]<u:w[i-1]>u)));
 }
 let v=0,h=0,w=0,q=0;
 for(let x=0;x<=n;x++)for(let y=0;y<=n;y++)if(G[x][y]){
  v++;if(G[x+1]?.[y])h++;if(G[x]?.[y+1])w++;
  if(G[x+1]?.[y]&&G[x]?.[y+1]&&G[x+1]?.[y+1])q++;
 }
 if(v-h-w+q!==(v>0?1:0))throw Error('Euler fails '+a);
 N+=v>0;V+=v;H+=h;W+=w;Q+=q;
 }
 go(0);
 const row=[n,N,V,H,W,Q];
 if (row.join() !== expected[n].join()) throw Error('Totals differ: '+row);
 totals.push(row);
}
console.log(totals);
