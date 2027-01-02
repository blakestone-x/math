// Exact finite diagnostic: rank-controlled Eulerian cut core and bounded-degree routes.
const assert=require('node:assert/strict');
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function rank(A){if(!A.length)return 0;A=A.map(r=>r.map(BigInt));let k=0;for(let j=0;j<A[0].length&&k<A.length;j++){let i=k;while(i<A.length&&A[i][j]===0n)i++;if(i===A.length)continue;[A[k],A[i]]=[A[i],A[k]];for(let l=k+1;l<A.length;l++)if(A[l][j]!==0n){let p=A[k][j],q=A[l][j];A[l]=A[l].map((v,m)=>v*p-A[k][m]*q);let g=A[l].reduce(gcd,0n);if(g>1n)A[l]=A[l].map(v=>v/g)}k++}return k}
const fac=x=>{let p=1n;for(let i=2;i<=x;i++)p*=BigInt(i);return p};
function core(n,clauses){
 let C=[],N=2*n+2,t=2*n,r=t+1;
 for(let i=0;i<n;i++){let a=Array(N).fill(0);a[i]=a[n+i]=1;a[t]=a[r]=-1;C.push(a)}
 for(let c of clauses){let a=Array(N).fill(0);for(let i of c)a[i]++;a[t]=-1;a[r]=-2;C.push(a)}
 let R=[];for(let row of C)if(rank([...R,row])>R.length)R.push(row);
 let h=R.length,cols=[],E=R.map(()=>[]);
 for(let j=0;j<N;j++){
  let path=[cols.length];cols.push(j);
  for(let i=0;i<h;i++)for(let k=0;k<Math.abs(R[i][j]);k++){path.push(cols.length);E[i].push([cols.length,Math.sign(R[i][j])]);cols.push(j)}
  path.push(cols.length);cols.push(j);
  for(let i=1;i<path.length;i++)E.push([[path[i-1],1],[path[i],-1]]);
 }
 let B=E.map(row=>{let a=Array(cols.length).fill(0);for(let [j,s] of row)a[j]=s;return a});
 assert.equal(rank(B),B.length);
 B.push(cols.map((_,j)=>-B.reduce((s,a)=>s+a[j],0)));
 assert(B.every(a=>a.reduce((s,v)=>s+v,0)===0&&a.every(v=>Math.abs(v)<=1)));
 assert.equal(rank(B),B.length-1);
 let m=B.length,r0=cols.indexOf(r),t0=cols.indexOf(t),A=[];
 for(let i=0;i<m;i++)for(let j=0;j<cols.length;j++)if(B[i][j])A.push(B[i][j]>0?[i,m+j]:[m+j,i]);
 let z=m+cols.length;assert.equal(B[0][r0],0);A.push([0,z],[z,m+r0],[m+r0,0]);
 let add=(v,w)=>A.push([v,w],[w,w+1],[w+1,v]);add(m+r0,z+1);add(m+t0,z+3);
 let size=z+5;let indeg=Array(size).fill(0),outdeg=Array(size).fill(0);
 for(let [u,v] of A){outdeg[u]++;indeg[v]++}
 assert(indeg.every((v,i)=>v===outdeg[i]));
 let count=0;
 for(let x=0;x<1<<n;x++){
  let bits=Array.from({length:n},(_,i)=>x>>i&1);bits.push(...bits.map(v=>1-v),1,0);
  let ok=clauses.every(c=>c.reduce((s,j)=>s+bits[j],0)===1);
  let colors=[...Array(m).fill(0),...cols.map(j=>bits[j]),0,0,0,1,1];
  let bal=Array(size).fill(0),k=Array(size).fill(0);
  for(let [u,v] of A)if(colors[u]!==colors[v]){bal[u]++;bal[v]--;k[u]++}
  assert.equal(bal.every(v=>v===0),ok);
  if(ok){count++;assert.equal(k.reduce((s,v)=>s*fac(v),1n),(1n<<BigInt(2*h))*fac(h+n+1))}
 }
 return count
}
let cases=[[3,[[0,1,2]]],[3,[[0,1,2],[0,1,2]]],[4,[[0,1,2],[1,2,3]]],[4,[[0,1,2],[0,1,3],[0,2,3],[1,2,3]]],[5,[[0,1,2],[0,3,4],[1,2,3]]]];
let solutions=cases.reduce((s,[n,c])=>s+core(n,c),0);
let flowchecks=0;
for(let d=1;d<=2;d++){
 let E=[],n=2*d;if(d===1){E.push([0,n],[n,1]);n++}
 else{let F=Array.from({length:d},()=>Array.from({length:d},()=>n++)),G=Array.from({length:d},()=>Array.from({length:d},()=>n++));for(let i=0;i<d;i++)for(let j=0;j<d;j++)E.push([i,F[i][j]],[F[i][j],G[i][j]],[G[i][j],d+j])}
 let C=new Map();
 for(let x=0;x<1<<E.length;x++){let b=Array(n).fill(0);for(let i=0;i<E.length;i++)if(x>>i&1){let [u,v]=E[i];b[u]++;b[v]--}if(b.slice(2*d).some(v=>v!==0)||b.slice(0,d).some(v=>v<0||v>1)||b.slice(d,2*d).some(v=>v>0||v<-1))continue;let key=b.slice(0,2*d).join(',');C.set(key,(C.get(key)||0)+1)}
 for(let x=0;x<1<<d;x++)for(let y=0;y<1<<d;y++){let a=Array.from({length:d},(_,i)=>x>>i&1),b=Array.from({length:d},(_,i)=>-(y>>i&1)),k=a.reduce((s,v)=>s+v,0),l=-b.reduce((s,v)=>s+v,0);assert.equal(C.get(a.concat(b).join(','))||0,k===l?Number(fac(k)):0);flowchecks++}
}
console.log('PASS '+cases.length+' exact formula cores, '+solutions+' satisfying cuts, '+flowchecks+' exhaustive d≤2 routing boundary counts.');
