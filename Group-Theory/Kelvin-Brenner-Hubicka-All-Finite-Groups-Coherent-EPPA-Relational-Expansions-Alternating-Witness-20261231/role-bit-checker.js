// Exact group role-bit diagnostic (no external dependencies)
const assert=(v,m)=>{if(!v)throw Error(m)};
const makeC=n=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>(i+j)%n));
const S3perm=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]];
const S3=S3perm.map(p=>S3perm.map(q=>S3perm.findIndex(r=>r.every((v,i)=>v===p[q[i]]))));
const D8=Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>((i%4+(i>=4?-1:1)*(j%4)+4)%4)+4*((i>>2)^(j>>2))));
const V4=Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>i^j));
const arr=(n,k)=>Array.from({length:n**k},(_,i)=>Array.from({length:k},()=>{let x=i%n;i=Math.floor(i/n);return x}));
const tot={cases:0,patterns:0,tupleDecodings:0,subgroups:0,cosetMarginals:0,patternMarginals:0};
for(const [mul,k] of [[makeC(2),2],[makeC(3),2],[makeC(4),1],[V4,2],[S3,1],[S3,2],[D8,1]]) {
 const n=mul.length,H=2**((k+1)*n),T=arr(n,k),c=T.map((t,i)=>(i*i+7*i+3)%5),C=1+n*c.reduce((a,b)=>a+b,0);
 const mon=(t,x)=>1<<x|t.reduce((z,y,j)=>z|1<<((j+1)*n+mul[y][x]),0);
 const mm=T.map(t=>Array.from({length:n},(_,x)=>mon(t,x)));
 const parity=Array(H).fill(0);for(let i=1;i<H;i++)parity[i]=parity[i>>1]^(i&1);
 const psi=(w,ms)=>ms.reduce((z,m)=>z+(parity[w&m]?-1:1),0);
 const W=Array(H),corr=Array(T.length).fill(0);let sum=0;
 for(let w=0;w<H;w++){const p=mm.map(ms=>psi(w,ms));const wt=C+p.reduce((a,b,i)=>a+b*c[i],0);assert(wt>=1,"positive");W[w]=wt;sum+=wt;p.forEach((v,i)=>corr[i]+=wt*v)}
 assert(sum===H*C,"total mass");corr.forEach((v,i)=>assert(v===H*n*c[i],"decode"));tot.patterns+=H;tot.tupleDecodings+=T.length;
 for(let mask=1;mask<1<<n;mask+=2){const U=Array.from({length:n},(_,i)=>i).filter(i=>mask>>i&1);
 if(!U.every(i=>U.every(j=>mask>>mul[i][j]&1)))continue;
 tot.subgroups++;
 const unused=new Set(Array.from({length:n},(_,i)=>i)),uindex=new Map(U.map((v,i)=>[v,i]));
 const localMon=(t,x)=>1<<uindex.get(x)|t.reduce((z,y,j)=>z|1<<((j+1)*U.length+uindex.get(mul[y][x])),0);
 const mlocal=T.map(t=>t.every(y=>uindex.has(y))?U.map(x=>localMon(t,x)):null);
 while(unused.size){const x=unused.values().next().value,coset=U.map(u=>mul[u][x]);coset.forEach(v=>unused.delete(v));
 const bits=Array.from({length:k+1},(_,j)=>coset.map(y=>j*n+y)).flat(),L=2**bits.length,marg=Array(L).fill(0);
 for(let w=0;w<H;w++){let p=0;bits.forEach((v,j)=>p|=(w>>v&1)<<j);marg[p]+=W[w]}
 for(let p=0;p<L;p++){let expected=(H/L)*(C+mlocal.reduce((z,ms,i)=>z+(ms?c[i]*psi(p,ms):0),0));assert(marg[p]===expected,"marginal");tot.patternMarginals++}
 tot.cosetMarginals++;
 }}
 tot.cases++;
}
console.log(JSON.stringify(tot));
