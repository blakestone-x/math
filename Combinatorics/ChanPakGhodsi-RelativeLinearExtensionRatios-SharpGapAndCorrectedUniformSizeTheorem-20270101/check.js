
"use strict";
const assert=(x,msg)=>{if(!x)throw Error(msg||"assertion failed")};
function* posets(n){
  let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
  for(let m=0;m<2**pairs.length;m++){
    let R=Array.from({length:n},()=>Array(n).fill(false));
    for(let e=0;e<pairs.length;e++)if((m>>>e)&1){let[i,j]=pairs[e];R[i][j]=true}
    let valid=true;
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(R[i][j])for(let k=j+1;k<n;k++)if(R[j][k]&&!R[i][k])valid=false;
    if(valid)yield R;
  }
}
function extensions(R, omit=-1, callback){
  const n=R.length,pre=R.map((_,i)=>R.reduce((s,row,j)=>s|((row[i]&&j!==omit)?1<<j:0),0));
  const full=((1<<n)-1)^(omit<0?0:1<<omit);let count=0n;
  function rec(mask,L){if(mask===full){count++;if(callback)callback(L);return}
    for(let i=0;i<n;i++)if((full&(1<<i))&&!(mask&(1<<i))&&(pre[i]&mask)===pre[i])rec(mask|1<<i,[...L,i]);}
  rec(0,[]);return count;
}
function binom(n,k){let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-k+i)/BigInt(i);return x;}
let checks=0,strict=0,eq=0,upper=0,source=0,inv=0,widthChecks=0;
function width2(R){for(let i=0;i<R.length;i++)for(let j=i+1;j<R.length;j++)for(let k=j+1;k<R.length;k++)if(!R[i][j]&&!R[j][i]&&!R[i][k]&&!R[k][i]&&!R[j][k]&&!R[k][j])return false;return true;}
for(let n=1;n<=6;n++)for(const R of posets(n))for(let x=0;x<n;x++){
  const A=[],B=[],C=[];for(let y=0;y<n;y++)if(y!==x)(R[y][x]?A:R[x][y]?B:C).push(y);
  const k=C.length,M=n-1-k,counts=Array(k+1).fill(0n);
  const N=extensions(R,x,L=>{let a=-1,b=L.length;for(let i=0;i<L.length;i++){if(A.includes(L[i]))a=i;if(B.includes(L[i]))b=Math.min(i,b)}counts[b-a-1]++;});
  const E=counts.reduce((s,v,j)=>s+BigInt(j)*v,0n);
  assert(extensions(R)===N+E,"insertion identity");
  const hasCross=A.some(a=>C.some(c=>R[a][c]))||B.some(b=>C.some(c=>R[c][b]));
  assert(E*BigInt(M+1)>=BigInt(k)*N,"mean");
  assert((E*BigInt(M+1)===BigInt(k)*N)===!hasCross,"lower equality");
  if(hasCross)strict++;else eq++;
  assert(E<=BigInt(k)*N,"upper");
  const allCross=A.every(a=>C.every(c=>R[a][c]))&&B.every(b=>C.every(c=>R[c][b]));
  assert((E===BigInt(k)*N)===allCross,"upper equality");
  if(allCross)upper++;
  for(let j=0;j<=k;j++){
    let tail=counts.slice(j).reduce((s,v)=>s+v,0n);
    assert(tail*binom(k+M,M)>=N*binom(k-j+M,M),"stochastic tail");checks++;
  }
}
function close(R){for(let k=0;k<R.length;k++)for(let i=0;i<R.length;i++)for(let j=0;j<R.length;j++)if(R[i][k]&&R[k][j])R[i][j]=true;assert(R.every((r,i)=>!r[i]));}
const small=[];for(let n=1;n<=4;n++)for(const P of posets(n))for(let x=0;x<n;x++)if(P.every(r=>!r[x]))small.push([P,x,extensions(P),extensions(P,x)]);
for(const [P,x,eP,dP] of small)for(const [Q,y,eQ,dQ] of small){
 const A=Array.from({length:P.length},(_,i)=>i).filter(i=>i!==x),B=Array.from({length:Q.length},(_,i)=>i).filter(i=>i!==y),a=A.length,b=B.length,z=a+b;
 let R=Array.from({length:z+1},()=>Array(z+1).fill(false));
 for(let i=0;i<a;i++){for(let j=0;j<a;j++)R[i][j]=P[A[j]][A[i]];for(let j=0;j<b;j++)R[i][a+j]=true;R[i][z]=P[x][A[i]];}
 for(let i=0;i<b;i++){for(let j=0;j<b;j++)R[a+i][a+j]=Q[B[i]][B[j]];R[z][a+i]=Q[y][B[i]];}
 close(R);let er=extensions(R),dr=extensions(R,z);
 assert(dr===dP*dQ && er===eP*dQ+dP*eQ-dP*dQ,"overlap");source++;
 let S=R.map(r=>r.concat(false));S.push(Array(z+2).fill(false));let w=z+1;
 for(let i=0;i<a;i++)S[i][w]=true;
 for(let i=0;i<b;i++)S[w][a+i]=true;
 close(S);assert(!S[z][w]&&!S[w][z]);assert(extensions(S,w)===er&&extensions(S)===er+dr,"boundary inversion");inv++;
 if(width2(P)&&width2(Q)){assert(width2(R)&&width2(S),"width-two preservation");widthChecks++;}
}
console.log("PASS stochastic tail",checks,"lower strict",strict,"lower equality",eq,"upper equality",upper,"overlap",source,"boundary inversion",inv,"width-two",widthChecks);
