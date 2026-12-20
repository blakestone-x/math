'use strict';
const S=10n**200n, cap=140, f=[1n];
function requireThat(v){if(!v)throw Error('certificate failure');}
for(let i=1;i<=6*cap+1;i++)f.push(f[i-1]*BigInt(i));
let c=Array(6).fill(0n);c[5]=1n;
const moments=[[1n,1n]];
for(let n=1;n<=cap;n++){
  const K=6*n+1;
  let count=0n;
  for(let k=0;k<c.length;k++)count+=c[k]*(f[K]/f[k+2]);
  requireThat(count>0n);
  moments.push([count*f[4*n+1],f[K]]);
  const d=Array(c.length+6).fill(0n);
  for(let k=0;k<c.length;k++){
    d[k+5]+=BigInt(k+1)*c[k];
    d[k+6]-=BigInt((k+1)*(k+2))*c[k];
  }
  c=d;
}
requireThat(moments[1][0]===120n&&moments[2][0]===13063680n);
let t=S,a=0n;
for(let i=0;i<700;i++){
  a+=4n*t/BigInt(4*i+5);
  t=t*BigInt(4*i-1)/BigInt(8*(i+1));
}
requireThat(0n<=a&&a<=S);
const u=a**4n/(2n*S**3n),d=10000n;
requireThat(u>d);
const x=[],y=[];
let loP=1n,hiP=1n,sP=S;
for(const [aa,bb] of moments){
  const num=aa*sP;
  x.push(num/(bb*hiP)); y.push(num/(bb*loP)+1n);
  sP*=S;loP*=u-d;hiP*=u+d;
}
let p=x.slice(),q=y.slice(),tests=0;
while(p.length){
 for(const v of p){requireThat(v>2n*10n**156n);tests++;}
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
for(const [n,w,threshold] of [[71,[1],4744],[70,[0,1,-1],299],[70,[0,1],1198],[70,[1,-1],1204]]){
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
