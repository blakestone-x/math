// Exact standalone diagnostic for parsimonious semi-degree-two Eulerian cuts.
const assert=require('node:assert/strict');
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function echelon(A){
 if(!A.length)return{A:[],P:[]};A=A.map(r=>r.map(BigInt));let k=0,P=[];
 for(let j=0;j<A[0].length&&k<A.length;j++){
  let i=k;while(i<A.length&&A[i][j]===0n)i++;if(i===A.length)continue;
  [A[k],A[i]]=[A[i],A[k]];
  for(let l=k+1;l<A.length;l++)if(A[l][j]!==0n){
   let p=A[k][j],q=A[l][j];A[l]=A[l].map((v,m)=>v*p-A[k][m]*q);
   let g=A[l].reduce(gcd,0n);if(g>1n)A[l]=A[l].map(v=>v/g)
  }
  P.push(j);k++
 }
 return{A:A.slice(0,k),P}
}
function construct(n,clauses){
 let t=2*n,r=t+1,N=r+1+clauses.length,C=[];
 function row(entries){let a=Array(N).fill(0);for(let [i,s] of entries)a[i]+=s;C.push(a)}
 for(let i=0;i<n;i++)row([[i,1],[n+i,1],[t,-1],[r,-1]]);
 clauses.forEach(([i,j,k],v)=>{let w=r+1+v;row([[i,1],[j,1],[w,-1],[r,-1]]);row([[w,1],[k,1],[t,-1],[r,-1]])});
 let R=[];for(let a of C)if(echelon([...R,a]).P.length>R.length)R.push(a);
 let h=R.length,cols=0,E=R.map(()=>[]),ends=[],paths=[];
 for(let j=0;j<N;j++){
  let path=[cols++];for(let i=0;i<h;i++)if(R[i][j]){E[i].push([cols,R[i][j]]);path.push(cols++)}
  path.push(cols++);ends.push([path[0],path.at(-1)]);paths.push(path);
  for(let i=1;i<path.length;i++)E.push([[path[i-1],1],[path[i],-1]]);
 }
 let base=E.length,groups=E.slice(0,h).map(a=>a.map(([j,s])=>[j,-s]));for(let [a,b] of ends)groups.push([[a,-1],[b,1]]);
 let stubs=[];
 for(let R of groups){
  let core=R.map(x=>x.slice()),old=cols,stub1=[[R[0][0],R[0][1]],[cols,-R[0][1]]];core[0]=[cols++,R[0][1]];
  let stub2=[[R[1][0],R[1][1]],[cols,-R[1][1]]];core[1]=[cols++,R[1][1]];
  E.push(core,stub1,stub2);stubs.push([E.length-2,E.length-1]);
 }
 let m=E.length,NV=m+cols,A=[];
 for(let i=0;i<m;i++)for(let [j,s] of E[i])A.push(s===1?[i,m+j]:[m+j,i]);
 for(let i=0;i+1<stubs.length;i++){let a=stubs[i][1],b=stubs[i+1][0],z=NV++;A.push([a,b],[b,z],[z,a])}
 let a=stubs[0][0],r0=m+ends[r][0],z=NV++;A.push([a,z],[z,r0],[r0,a]);
 for(let v of [m+ends[r][1],m+ends[t][0]]){let b=NV++,c=NV++;A.push([v,b],[b,c],[c,v])}
 let arcs=new Set,ind=Array(NV).fill(0),out=Array(NV).fill(0),S=Array.from({length:NV},()=>Array(NV).fill(0));
 for(let [u,v] of A){assert(u!==v);let key=[Math.min(u,v),Math.max(u,v)].join(',');assert(!arcs.has(key));arcs.add(key);ind[v]++;out[u]++;S[u][v]=1;S[v][u]=-1}
 assert(ind.every((v,i)=>v===out[i]&&v<=2));
 let seen=new Set([0]),Q=[0];for(let u of Q)for(let v=0;v<NV;v++)if(S[u][v]&&!seen.has(v)){seen.add(v);Q.push(v)}assert.equal(seen.size,NV);
 let {A:M,P}=echelon(S),ps=new Set(P),free=Array.from({length:NV},(_,i)=>i).filter(i=>!ps.has(i));assert(free.length<24);
 let count=0,truths=new Set();
 for(let mask=0;mask<2**free.length;mask++){
  let x=Array(NV).fill(0n);for(let i=0;i<free.length;i++)x[free[i]]=BigInt(mask>>i&1);
  let ok=true;
  for(let j=P.length-1;j>=0;j--){let p=P[j],s=M[j].reduce((z,v,i)=>z+(i>p?v*x[i]:0n),0n),a=-s,b=M[j][p];if(a%b||a/b<0n||a/b>1n){ok=false;break}x[p]=a/b}
  if(!ok||x[r0]!==0n||x.every(v=>v===0n))continue;
  assert(A.some(([a,b])=>x[a]===x[b]&&x[a]===0n)&&A.some(([a,b])=>x[a]===x[b]&&x[a]===1n));
  let bits=Array.from({length:n},(_,i)=>Number(x[m+ends[i][0]]));
  assert(clauses.every(c=>c.reduce((s,j)=>s+bits[j],0)===1));let key=bits.join('');assert(!truths.has(key));truths.add(key);count++
 }
 let expected=0;for(let z=0;z<1<<n;z++)if(clauses.every(c=>c.reduce((s,i)=>s+(z>>i&1),0)===1))expected++;
 assert.equal(count,expected);return{count,NV,free:free.length}
}
let cases=[[1,[]],[3,[[0,1,2]]],[3,[[0,1,2],[0,1,2]]],[4,[[0,1,2],[1,2,3]]],[4,[[0,1,2],[0,1,3],[0,2,3],[1,2,3]]],[5,[[0,1,2],[0,3,4],[1,2,3]]]];
for(let [n,clauses] of cases)console.log(JSON.stringify(construct(n,clauses)));
console.log('PASS exact full binary skew-kernel enumeration, simplicity/degree/balance/connectivity and Q37 arc witness, '+cases.length+' formulae.');
