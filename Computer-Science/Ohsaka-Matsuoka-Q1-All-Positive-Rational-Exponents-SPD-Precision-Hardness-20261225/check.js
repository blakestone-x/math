// Node.js, no dependencies. Exact arithmetic modulo 1009; p=11/10.
// Finite sign/identity tests only, not a proof of #P-hardness.
'use strict';
const mod=1009;
function pow(a,b){let x=1;while(b){if(b&1)x=x*a%mod;a=a*a%mod;b>>=1}return x}
const P=11*pow(10,mod-2)%mod;
const norm=x=>(x%mod+mod)%mod,inv=x=>pow(x,mod-2);
function check(cond,msg){if(!cond)throw Error(msg)}
function det(B){
  let A=B.map(r=>r.map(norm)),n=A.length,d=1;
  for(let i=0;i<n;i++){
    let j=i;while(j<n&&A[j][i]===0)j++;if(j===n)return 0;
    if(j!==i){[A[i],A[j]]=[A[j],A[i]];d=norm(-d)}
    let c=A[i][i];d=d*c%mod;
    for(let j=i+1;j<n;j++){
      let v=A[j][i]*inv(c)%mod;
      for(let k=i+1;k<n;k++)A[j][k]=norm(A[j][k]-v*A[i][k]);
      A[j][i]=0;
    }
  }return d;
}
function idx(mask,n){let a=[];for(let i=0;i<n;i++)if((mask>>i)&1)a.push(i);return a}
function multiply(A,B,n){let C=Array(n+1).fill(0);for(let i=0;i<=n;i++)if(A[i])for(let j=0;j+i<=n;j++)if(B[j])C[i+j]=norm(C[i+j]+A[i]*B[j]);return C}
function directFerm(A){
  let n=A.length,used=Array(n).fill(false),f=Array(n).fill(-1),sum=0,count=0;
  let adj=A.map(row=>row.map((x,j)=>x?j:-1).filter(j=>j>=0));
  function rec(depth,weight){
    if(depth===n){
      let seen=new Set,c=0;
      for(let i=0;i<n;i++)if(!seen.has(i)){c++;let j=i;while(!seen.has(j)){seen.add(j);j=f[j]}}
      sum=norm(sum+weight*pow(norm(-P),c));count++;return;
    }
    let a=-1,ls;
    for(let i=0;i<n;i++)if(f[i]<0){
      let cand=adj[i].filter(j=>!used[j]);if(!cand.length)return;
      if(a<0||cand.length<ls.length){a=i;ls=cand;if(ls.length===1)break}
    }
    for(let b of ls){f[a]=b;used[b]=true;rec(depth+1,norm(weight*A[a][b]));used[b]=false;f[a]=-1}
  }
  rec(0,1);return {sum,count};
}
let seed=134;
function rand(){seed=(seed*1664525+1013904223)>>>0;return seed%9-4}
let checked=0;
for(let n=1;n<=5;n++)for(let test=0;test<20;test++){
  let B=Array.from({length:n},()=>Array.from({length:n},rand));
  if(test%2===0)for(let i=0;i<n;i++)for(let j=0;j<i;j++)B[i][j]=B[j][i];
  let minor=Array.from({length:1<<n},(_,m)=>{let I=idx(m,n);return det(I.map(i=>I.map(j=>B[i][j])))});
  let lhs=Array(n+1).fill(0);
  for(let S=0;S<(1<<n);S++){
    // Compute det(I_S+t B_S) by the principal-minor identity; not trace-log.
    let poly=Array(n+1).fill(0);
    for(let U=S;;U=(U-1)&S){let k=idx(U,n).length;poly[k]=norm(poly[k]+minor[U]);if(U===0)break}
    poly[0]=0; // F(t)-1; use generalized binomial expansion.
    let pp=Array(n+1).fill(0);pp[0]=1;let coeff=1,cur=pp.slice();
    for(let k=1;k<=n;k++){
      cur=multiply(cur,poly,n);coeff=norm(coeff*norm(P-(k-1))*inv(k));
      for(let j=0;j<=n;j++)pp[j]=norm(pp[j]+coeff*cur[j]);
    }
    let sign=idx(S,n).length%2?-1:1;
    for(let j=0;j<=n;j++)lhs[j]=norm(lhs[j]+sign*pp[j]);
  }
  check(lhs.slice(0,n).every(x=>x===0),'lower coefficient failed');
  check(lhs[n]===directFerm(B).sum,'cycle coefficient failed');
  checked++;
}
console.log('p=11/10 modular coefficient cases incl lower cancellation: '+checked+' PASS');
let graphs=[
  ['C4',[[0,1],[1,2],[2,3],[3,0]],2],
  ['P4',[[0,1],[1,2],[2,3]],1],
  ['K1,3',[[0,1],[0,2],[0,3]],0],
  ['triangle+leaf',[[0,1],[1,2],[2,0],[2,3]],1]
];
for(let [label,E,expected] of graphs){
  let n=4,vals=[];
  for(let ell=1;ell<=n+1;ell++){
    let N=n+2*ell*E.length,A=Array.from({length:N},()=>Array(N).fill(0)),nd=n;
    for(let[u,v] of E){let prev=u;for(let j=0;j<2*ell;j++){A[prev][nd]=A[nd][prev]=1;prev=nd++}A[prev][v]=A[v][prev]=1}
    let {sum,count}=directFerm(A),z=inv(pow(norm(-P),ell));
    vals.push([z,norm(sum*inv(pow(norm(-P),ell*E.length))),count]);
  }
  check(new Set(vals.map(v=>v[0])).size===vals.length,'nodes not distinct');
  let c=0;
  for(let [z,y]of vals){let w=1;for(let [x]of vals)if(x!==z)w=norm(w*norm(-x)*inv(norm(z-x)));c=norm(c+y*w)}
  let pm=norm(c*inv(pow(norm(-P),n/2)));
  check(pm===expected,'subdivision interpolation failed');
  console.log(label+' cover counts '+vals.map(x=>x[2]).join(',')+' matching count '+pm+' PASS');
}
