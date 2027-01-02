// Exact integer diagnostic for positive balanced cuts and rooted regularization.
const assert=require('node:assert/strict');
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function echelon(A){A=A.map(r=>r.map(BigInt));let k=0,P=[];for(let j=0;j<A[0].length&&k<A.length;j++){let i=k;while(i<A.length&&A[i][j]===0n)i++;if(i===A.length)continue;[A[k],A[i]]=[A[i],A[k]];for(let l=k+1;l<A.length;l++)if(A[l][j]!==0n){let p=A[k][j],q=A[l][j];A[l]=A[l].map((v,m)=>v*p-A[k][m]*q);let g=A[l].reduce(gcd,0n);if(g>1n)A[l]=A[l].map(v=>v/g)}P.push(j);k++}return{A:A.slice(0,k),P}}
function* binary(A){let n=A[0].length,{A:M,P}=echelon(A),ps=new Set(P),free=Array.from({length:n},(_,i)=>i).filter(i=>!ps.has(i));assert(free.length<22);for(let mask=0;mask<2**free.length;mask++){let x=Array(n).fill(0n);free.forEach((j,i)=>x[j]=BigInt(mask>>i&1));let ok=true;for(let j=P.length-1;j>=0;j--){let p=P[j],s=M[j].reduce((z,v,i)=>z+(i>p?v*x[i]:0n),0n),a=-s,b=M[j][p];if(a%b||a/b<0n||a/b>1n){ok=false;break}x[p]=a/b}if(ok)yield x.map(Number)}}
function stats(N,E,x){let inD=Array(N).fill(0),outD=Array(N).fill(0),S=Array(N).fill(0),K=Array(N).fill(0),seen=new Set;for(let [u,v]of E){assert(u!==v);let key=[Math.min(u,v),Math.max(u,v)].join(',');assert(!seen.has(key));seen.add(key);outD[u]++;inD[v]++;if(x){S[u]+=x[v];S[v]-=x[u];if(x[u]!==x[v])K[u]++}}assert(inD.every((v,i)=>v===outD[i]&&v<=2));return{S,K,inD,outD}}
let T=[];for(let i=0;i<5;i++)for(let d of [1,2])T.push([i,(i+d)%5]);
let H=T.filter(([u,v])=>u!==0||v!==2).concat([[0,5],[5,2]]);
let K=H.concat(H.map(([u,v])=>[u===5?5:u+6,v===5?5:v+6])).filter(([u,v])=>u!==3||v!==4).concat([[3,11],[11,4]]);
let Kgood=[];
for(let z=0;z<1<<11;z++){let x=Array.from({length:12},(_,i)=>z>>i&1),s=stats(12,K,x);assert(s.inD.every((v,i)=>v===(i===11?1:2)));if(s.S.every(v=>v===0)&&s.K.slice(0,11).every(v=>v>0)){assert.equal(s.K[11],0);Kgood.push(z)}}
assert.deepEqual(Kgood,[325]);
let Hneutral=T.filter(([u,v])=>u!==0||v!==1).concat([[0,5],[5,1]]);
let Hgood=[];
for(let z=0;z<1<<5;z++){let x=Array.from({length:6},(_,i)=>z>>i&1),s=stats(6,Hneutral,x);if(s.S.every(v=>v===0))Hgood.push(z)}
assert.deepEqual(Hgood,[0]);
function build(n,clauses){
 let t=2*n,r=t+1,N=r+1+3*clauses.length,C=[];
 for(let i=0;i<n;i++)C.push([[i,1],[n+i,1],[t,-1],[r,-1]]);
 clauses.forEach((c,i)=>{for(let j=0;j<3;j++){let a=c[j],b=c[(j+1)%3],cc=c[(j+2)%3],w=r+1+3*i+j;C.push([[a,1],[b,1],[w,-1],[r,-1]],[[w,1],[cc,1],[t,-1],[r,-1]])}});
 let h=C.length,cols=0,E=C.map(()=>[]),ends=[],paths=[],chains=[];
 for(let j=0;j<N;j++){
  let path=[cols++];for(let i=0;i<h;i++)for(let [v,s] of C[i])if(v===j){E[i].push([cols,s]);path.push(cols++)}
  path.push(cols++);ends.push([path[0],path.at(-1)]);paths.push(path);let start=E.length;
  for(let i=1;i<path.length;i++)E.push([[path[i-1],1],[path[i],-1]]);
  chains.push([start,E.length])
 }
 let base=E.length,opp=E.slice(0,h).map(a=>a.map(([j,s])=>[j,-s]));for(let [a,b] of ends)opp.push([[a,-1],[b,1]]);
 E.push(...opp);let B=E.map(row=>{let a=Array(cols).fill(0);for(let [i,s]of row)a[i]=s;return a});assert(B.every(a=>a.reduce((s,v)=>s+v,0)===0));
 for(let i=0;i<cols;i++)assert.equal(B.reduce((s,a)=>s+a[i],0),0);
 let m=E.length,NV=m+cols,A=[];
 for(let i=0;i<m;i++)for(let [j,s] of E[i])A.push(s===1?[i,m+j]:[m+j,i]);
 let r0=m+ends[r][0],t0=m+ends[t][0],a=NV++,b=NV++;A.push([r0,t0],[t0,a],[a,b],[b,r0]);
 let count=0n,first;
 for(let x of binary(B)){
  if(x[ends[r][0]]!==0||x[ends[t][0]]!==1)continue;
  let u=Array(m).fill(0),mixed=[];
  for(let i=0;i<h;i++){
   let bits=E[i].map(([j])=>x[j]);if(bits.every(v=>v===bits[0]))u[i]=u[base+i]=1-bits[0];else mixed.push(i)
  }
  for(let j=0;j<N;j++){let bit=1-x[ends[j][0]];for(let k=chains[j][0];k<chains[j][1];k++)u[k]=bit;u[base+h+j]=bit}
  assert.equal(mixed.length,n+5*clauses.length);
  for(let mask of mixed.length<=12?Array.from({length:2**mixed.length},(_,i)=>i):[0,2**mixed.length-1]){
   mixed.forEach((j,i)=>u[j]=u[base+j]=mask>>i&1);
   let z=u.concat(x,[0,1]),s=stats(NV,A,z);assert(s.S.every(v=>v===0)&&s.K.every(v=>v>0));if(!first)first=z
  }
  count+=1n<<BigInt(mixed.length)
 }
 let expected=0;for(let z=0;z<1<<n;z++)if(clauses.every(c=>c.reduce((s,i)=>s+(z>>i&1),0)===1))expected++;
 assert.equal(count,BigInt(expected)*(1n<<BigInt(n+5*clauses.length)));
 if(first){let s=stats(NV,A,first),N2=NV,E2=A.slice(),x=first.slice();for(let v=0;v<NV;v++)if(s.inD[v]===1){let map=Array.from({length:12},(_,i)=>i===11?v:N2++);for(let [u,w]of K)E2.push([map[u],map[w]]);for(let i=0;i<11;i++)x[map[i]]=first[v]^((325>>i)&1)}let r2=stats(N2,E2,x);assert(r2.inD.every(v=>v===2)&&r2.S.every(v=>v===0)&&r2.K.every(v=>v>0));}
 return{source:expected,count:String(count),NV}
}
let cases=[[1,[]],[3,[[0,1,2]]],[4,[[0,1,2],[1,2,3]]],[4,[[0,1,2],[0,1,3],[0,2,3],[1,2,3]]]];
for(let [n,c]of cases)console.log(JSON.stringify(build(n,c)));
console.log('PASS 2,048 positive-rooted and 32 neutral-rooted assignments; exact right kernels and left options, regularity transfer.');
