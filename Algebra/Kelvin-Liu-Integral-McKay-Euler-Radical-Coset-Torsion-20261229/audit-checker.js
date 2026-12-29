"use strict";
const assert=(x)=>{if(!x)throw Error("failure")};
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a<0n?-a:a};
function smith(A){
 A=A.map(row=>row.map(BigInt));const n=A.length,m=A[0].length,diag=[];
 const swapRow=(i,j)=>{[A[i],A[j]]=[A[j],A[i]]};
 const swapCol=(i,j)=>{for(let r=0;r<n;r++){[A[r][i],A[r][j]]=[A[r][j],A[r][i]]}};
 for(let k=0;k<Math.min(n,m);k++){
  let hit=false;for(let i=k;i<n&&!hit;i++)for(let j=k;j<m;j++)if(A[i][j]){swapRow(k,i);swapCol(k,j);hit=true;break}
  if(!hit)break;
  while(true){
   let repair=false;
   for(let i=k+1;i<n;i++)if(A[i][k]){let q=A[i][k]/A[k][k];for(let j=k;j<m;j++)A[i][j]-=q*A[k][j];if(A[i][k])swapRow(k,i);repair=true;break}
   if(repair)continue;
   for(let j=k+1;j<m;j++)if(A[k][j]){let q=A[k][j]/A[k][k];for(let i=k;i<n;i++)A[i][j]-=q*A[i][k];if(A[k][j])swapCol(k,j);repair=true;break}
   if(repair)continue;
   for(let i=k+1;i<n&&!repair;i++)for(let j=k+1;j<m;j++)if(A[i][j]%A[k][k]){for(let jj=k;jj<m;jj++)A[k][jj]+=A[i][jj];repair=true;break}
   if(!repair)break;
  }
  let a=A[k][k];if(a<0n)a=-a;assert(!diag.length||a%diag.at(-1)===0n);diag.push(a)
 }
 return diag
}
let groupCount=0,subgroups=0,triples=0,tests=0,nontriv=0,noncyclic=0,sl3=0,eulerRanks=0;
for(const dims of [[2],[3],[4],[6],[2,2],[2,3],[3,3],[2,4],[4,4],[2,6],[2,2,2],[2,2,2,2]]){
 const n=dims.reduce((a,b)=>a*b,1),E=[...Array(n).keys()],coords=x=>dims.map(d=>{let a=x%d;x=Math.floor(x/d);return a}),C=E.map(coords);
 const encode=a=>a.reduceRight((x,v,i)=>x*dims[i]+v,0);
 const add=(x,y)=>encode(C[x].map((v,i)=>(v+C[y][i])%dims[i])),neg=x=>encode(C[x].map((v,i)=>(dims[i]-v)%dims[i]));
 const phase=(x,y)=>C[x].reduce((s,v,i)=>s+v*C[y][i]*(n/dims[i]),0)%n;
 const bits=m=>E.filter(x=>m>>x&1);
 const cyc=E.map(x=>{let m=1;for(let y=x;y;y=add(y,x))m|=1<<y;return m});
 const plus=(a,b)=>{let m=0;for(let x of bits(a))for(let y of bits(b))m|=1<<add(x,y);return m};
 const sg=[1],seen=new Set(sg);
 for(let i=0;i<sg.length;i++)for(let x of E){let m=plus(sg[i],cyc[x]);if(!seen.has(m)){seen.add(m);sg.push(m)}}
 const ann=m=>E.filter(x=>bits(m).every(y=>phase(x,y)===0));
 const coset=m=>{let H=ann(m),a=new Array(n).fill(-1),q=0;for(let x of E)if(a[x]<0){for(let h of H)a[add(x,h)]=q;q++}return {a,q}};
 const cache=new Map(sg.map(m=>[m,coset(m)]));
 groupCount++;subgroups+=sg.length;
 for(let i=0;i<sg.length;i++)for(let j=i;j<sg.length;j++)if((sg[i]&sg[j])===1)for(let k=j;k<sg.length;k++)if((sg[i]&sg[k])===1&&(sg[j]&sg[k])===1){
  const A=sg[i],B=sg[j],D=sg[k],T=plus(A,B)&D,Tv=bits(T);
  const Q=[A,B,D].map(x=>cache.get(x)),mat=E.map(x=>Q.flatMap(({a,q})=>Array.from({length:q},(_,j)=>+(a[x]===j))));
  const ss=smith(mat),rank=Q.reduce((s,{q})=>s+q,0)-2;
  assert(ss.length===rank&&ss.reduce((a,b)=>a*b,1n)===BigInt(Tv.length));triples++;
  if(Tv.length>1)nontriv++;if(ss.filter(x=>x>1n).length>1)noncyclic++;
  for(let p of [2,3,5])for(let e=p;e<=n;e*=p){const cnt=Tv.filter(x=>{let y=0;for(let i=0;i<e;i++)y=add(y,x);return !y}).length;
   assert(BigInt(cnt)===ss.reduce((a,b)=>a*gcd(b,BigInt(e)),1n));tests++;
  }
 }
 if(dims.length<=2)for(let u of E)for(let v of E)if(bits(plus(cyc[u],cyc[v])).length===n){
  let w=neg(add(u,v)),Qs=[u,v,w].map(x=>bits(cyc[x]).length).map(x=>n/x),r=Qs.reduce((a,b)=>a+b,0)-2;
  let mat=E.map(x=>{let row=Array(n).fill(0);for(let y of [u,v,w]){row[add(x,y)]++;row[add(x,neg(y))]--}return row});
  assert(smith(mat).length===n-r);eulerRanks++;
  const Ks=[u,v,w].map(x=>E.reduce((m,y)=>phase(y,x)===0?m|(1<<y):m,0)),t=bits(plus(Ks[0],Ks[1])&Ks[2]).length;
  assert(BigInt(t)===gcd(gcd(BigInt(Qs[0]),BigInt(Qs[1])),BigInt(Qs[2])));sl3++;
 }
}
console.log({groupCount,subgroups,triples,tests,nontriv,noncyclic,sl3,eulerRanks});
