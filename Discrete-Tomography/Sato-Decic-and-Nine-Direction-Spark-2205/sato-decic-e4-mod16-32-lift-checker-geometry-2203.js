// Universal degree-10 binary catalecticant rank e=4.
// Exact 2-adic residue check modulo 16, with affine single-bit lifts to mod32.
"use strict";
const assert=(b,s)=>{if(!b)throw Error(s||"assertion")};
const choose=[1,10,45,120,210,252,210,120,45,10,1];
function setup(M){
  const inv=Array(M).fill(0);
  for(let a=1;a<M;a+=2)for(let b=1;b<M;b+=2)if(a*b%M===1){inv[a]=b;break;}
  const mul=choose.map(x=>{let v=0;while(x%2===0){x/=2;v++;}assert(v<=3);return (1<<(3-v))*inv[x%M]%M;});
  const roots=Array.from({length:M},(_,a)=>[1,a]).concat(Array.from({length:M/2},(_,a)=>[2*a,1]));
  return {M,inv,mul,roots};
}
const S16=setup(16),S32=setup(32), cls=S16.roots.map(([a,b])=>a%2?b%2:2);
let count=0,full16=0,lifted=0,singleLifts=0,histogram={};
function matrix(a,{M,mul,roots}){
  let c=[1];for(const i of a){const [x,y]=roots[i],b=Array(c.length+1).fill(0);for(let j=0;j<c.length;j++){b[j]=(b[j]+x*c[j])%M;b[j+1]=(b[j+1]+y*c[j])%M;}c=b;}
  const h=c.map((x,i)=>x*mul[i]%M);return Array.from({length:7},(_,r)=>h.slice(r,r+5));
}
function eliminate(A,k,S,unitOnly){
  const {M,inv}=S;
  let i0=-1,j0=-1,u0=M;
  outer:for(let i=k;i<7;i++)for(let j=k;j<5;j++){const x=A[i][j],v=x&-x;if(x&&v<u0){u0=v;i0=i;j0=j;if(v===1)break outer;}}
  if(i0<0)return false;
  if(unitOnly)assert(u0===1,"nonunit lift pivot");
  [A[k],A[i0]]=[A[i0],A[k]];
  for(let i=0;i<7;i++)[A[i][k],A[i][j0]]=[A[i][j0],A[i][k]];
  const v=inv[A[k][k]/u0];
  assert(v!==0);
  for(let i=k+1;i<7;i++){assert(A[i][k]%u0===0);const r=A[i][k]/u0*v%M;
    for(let j=k;j<5;j++){assert(A[k][j]%u0===0);A[i][j]=(A[i][j]-r*A[k][j]+M*M)%M;}
    assert(A[i][k]===0);}
  return true;
}
function unitResidual(a){
  const A=matrix(a,S32);
  for(let k=0;k<4;k++)assert(eliminate(A,k,S32,true));
  let out=0;for(let i=4;i<7;i++){assert(A[i][4]%16===0);out|=A[i][4]/16<<(i-4);}
  return out;
}
function check(a,fixed){
  count++;
  let A=matrix(a,S16),r=0;
  for(;r<5;r++)if(!eliminate(A,r,S16,false))break;
  if(r===5){full16++;return;}
  assert(r===4,"unexpected residue rank");
  const base=a.map(x=>x<16?x:x+16);
  const w=unitResidual(base);assert(w!==0,"base lift lacks rank");
  for(let j=fixed;j<a.length;j++){
    const b=base.slice();b[j]+=b[j]<32?16:8;
    assert(unitResidual(b)===w,"nonconstant residual");
    singleLifts++;
  }
  histogram[w]=(histogram[w]||0)+1;lifted++;
}
function rec(a,min,nc,allow,fixed){
  if(a.length===10){check(a,fixed);return;}
  for(let x=min;x<S16.roots.length;x++)if(allow.includes(cls[x])&&nc[cls[x]]<5){nc[cls[x]]++;a.push(x);rec(a,x,nc,allow,fixed);a.pop();nc[cls[x]]--;}
}
rec([0,1,16],0,[1,1,1],[0,1,2],3);
rec([0,16],0,[1,0,1],[0,2],2);
assert(count===1728900 && full16===1495620 && lifted===233280 && singleLifts===1632960);
console.log(JSON.stringify({status:"PASS",normalized:count,fullMod16:full16,liftedMod32:lifted,singleLifts,histogram}));

