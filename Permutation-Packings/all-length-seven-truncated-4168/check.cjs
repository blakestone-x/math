'use strict';
const S=10n**200n, cap=140, f=[1n];
function requireThat(v){if(!v)throw Error('certificate failure');}
for(let i=1;i<=6*cap+1;i++)f.push(f[i-1]*BigInt(i));
let c=[0n,0n,0n,0n,1n];
const moments=[[1n,1n]]; // J³ x in divided powers
// Use the scaled compact B'_j=2^j B_j, for which the integrand has no factorial 2.
for(let n=1;n<=cap;n++){
  const K=6*n+1;
  let count=0n;
  for(let k=0;k<c.length;k++)count+=2n*c[k]*(f[K]/f[k+3]);
  requireThat(count>0n);
  moments.push([count*f[3*n+1],f[K]]);
  const d=Array(c.length+6).fill(0n);
  for(let k=0;k<c.length;k++){
    d[k+4]+=BigInt(k+1)*c[k];
    d[k+5]-=2n*BigInt((k+1)*(k+2))*c[k];
    d[k+6]+=BigInt((k+1)*(k+2)*(k+3))*c[k];
  }
  c=d;
}
requireThat(moments[1][0]===48n);
function atanRecip(k){
 let pow=k,sum=0n;
 for(let i=0;i<700;i++){
  let a=S/(BigInt(2*i+1)*pow);
  sum+=i%2?-a:a;
  pow*=k*k;
 }
 return sum;
}
function isqrt(n){
 let r=n;
 for(;;){const s=(r+n/r)/2n;if(s>=r)return r;r=s;}
}
const pi=16n*atanRecip(5n)-4n*atanRecip(239n);
const e=15000n,s=isqrt(3n*S*S);
requireThat(s*s<=3n*S*S&&(s+1n)*(s+1n)>3n*S*S);
const uLo=8n*(pi-e)**3n/(2187n*(s+1n)*S);
const uHi=8n*(pi+e)**3n/(2187n*s*S)+1n;
const x=[],y=[];
let loP=1n,hiP=1n,sP=S;
for(const [aa,bb] of moments){
  const num=aa*sP;
  x.push(num/(bb*hiP)); y.push(num/(bb*loP)+1n);
  sP*=S;loP*=uLo;hiP*=uHi;
}
let p=x.slice(),q=y.slice(),tests=0;
while(p.length){
 for(const v of p){requireThat(v>0n);tests++;}
 const nextP=p.slice(0,-1).map((v,i)=>v-q[i+1]);
 q=q.slice(0,-1).map((v,i)=>v-p[i+1]);p=nextP;
}
requireThat(tests===10011);
const pol=[[1n]];
for(let n=1;n<=70;n++){
 const row=[n%2?-1n:1n];
 for(let k=1;k<=n;k++)row.push(-row[k-1]*BigInt((n+k)*(n-k+1))/BigInt(k*k));
 pol.push(row);
}
const m=pol.map(row=>x.slice(0,x.length-row.length+1).map((_,k)=>{
 let l=0n,h=0n;
 for(let j=0;j<row.length;j++){
  const v=row[j]; l+=v*(v<0n?y:x)[j+k]; h+=v*(v<0n?x:y)[j+k];
 }
 return [l,h];
}));
function mat(n,w){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>{
 if(j<i)return null;
 let l=0n,h=0n;
 for(let k=0;k<pol[i].length;k++)for(let t=0;t<w.length;t++){
  const v=pol[i][k]*BigInt(w[t]);
  if(!v)continue;
  const pair=m[j][k+t];l+=v*pair[v<0n?1:0];h+=v*pair[v<0n?0:1];
 }
 return [l,h];
}));}
function bounds(a,b,c){
 let low=null,hi=null;
 for(const v of a)for(const w of b)for(const p of c){
  const d=v*w/p;
  if(low===null||d<low)low=d;
  if(hi===null||d>hi)hi=d;
 }
 return [low-1n,hi+1n];
}
const reports=[];
for(const [n,w,threshold] of [[71,[1],4282],[70,[0,1,-1],271],[70,[0,1],1081],[70,[1,-1],1088]]){
 const A=mat(n,w);
 let pmin=S;
 for(let k=0;k<n;k++){
  const pivot=A[k][k];
  requireThat(pivot[0]>BigInt(threshold)*S/1000000n);
  if(pivot[0]<pmin)pmin=pivot[0];
  for(let i=k+1;i<n;i++)for(let j=i;j<n;j++){
   const [l,h]=bounds(A[k][i],A[k][j],pivot);
   const v=A[i][j]; A[i][j]=[v[0]-h,v[1]-l];
  }
 }
 reports.push({dimension:n, weight:w, minPivotFloorE6:String(pmin*1000000n/S)});
}
console.log(JSON.stringify({tests,reports}));
