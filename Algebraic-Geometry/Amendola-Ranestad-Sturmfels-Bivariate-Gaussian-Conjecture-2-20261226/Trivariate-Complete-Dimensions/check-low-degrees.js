"use strict";
// Exact finite-field Gaussian cone Jacobian certificates; no dependencies.
const P=1009;
for(let q=2;q*q<=P;q++) if(P%q===0) throw Error("not prime");
const mod=x=>{x%=P;return x<0?x+P:x};
let seed=271828n;
const rnd=()=>Number(seed=(1664525n*seed+1013904223n)%4294967296n);
const params=[];
for(let l=0;l<29;l++){
  const mu=Array.from({length:3},()=>rnd()%101-50);
  const diag=Array.from({length:3},()=>25+rnd()%50);
  const off=Array.from({length:3},()=>rnd()%21-10);
  const [a,b,c]=diag,[f,g,h]=off;
  const S=[[a,f,g],[f,b,h],[g,h,c]];
  for(let i=0;i<3;i++)
    if(S[i][i]<=S[i].reduce((z,x,j)=>z+(j===i?0:Math.abs(x)),0))
      throw Error("not positive definite");
  params.push({mu,S});
}
function columns(d){
  const out=[];
  for(let h=0;h<=d;h++)for(let i=0;i<=h;i++)for(let j=0;j<=h-i;j++)
    out.push([i,j,h-i-j]);
  return out;
}
function matrix(d,k){
  const cl=columns(d),rows=[];
  for(const {mu,S} of params.slice(0,k)){
    const memo=new Map();
    function moment(v){
      if(v.some(x=>x<0))return 0;
      const key=v.join(",");
      if(memo.has(key))return memo.get(key);
      const i=v.findIndex(x=>x>0);
      if(i<0)return 1;
      const w=v.slice();w[i]--;
      let val=mu[i]*moment(w);
      for(let j=0;j<3;j++){
        const l=w.slice();l[j]--;
        val+=w[j]*S[i][j]*moment(l);
      }
      val=mod(val);memo.set(key,val);return val;
    }
    rows.push(cl.map(v=>moment(v)));
    for(let i=0;i<3;i++)
      rows.push(cl.map(v=>{const w=v.slice();w[i]--;return mod(v[i]*moment(w))}));
    for(let i=0;i<3;i++)for(let j=i;j<3;j++)
      rows.push(cl.map(v=>{
        const w=v.slice();w[i]--;w[j]--;
        return mod((i===j?v[i]*(v[i]-1)/2:v[i]*v[j])*moment(w));
      }));
  }
  return rows;
}
function inv(x){
  let y=1,b=x,e=P-2;
  while(e){if(e&1)y=y*b%P;b=b*b%P;e>>=1;}
  if(x*y%P!==1)throw Error("bad inverse");
  return y;
}
function rank(A){
  const n=A.length,m=A[0].length;
  let r=0,product=1;
  for(let j=0;j<m&&r<n;j++){
    let i=r;while(i<n&&!A[i][j])i++;
    if(i===n)continue;
    [A[i],A[r]]=[A[r],A[i]];
    const pivot=A[r][j],w=inv(pivot);
    product=product*pivot%P;
    for(let a=r+1;a<n;a++){
      const q=A[a][j]*w%P;
      if(q)for(let b=j;b<m;b++)A[a][b]=mod(A[a][b]-q*A[r][b]);
    }
    r++;
  }
  return [r,product];
}
const cases=[
 [3,2,18,468],[3,3,20,808],
 [4,3,30,772],[4,4,35,873],
 [5,5,50,370],[5,6,56,408],
 [6,8,80,39],[6,9,84,684],
 [7,12,120,568],
 [8,16,160,927],[8,17,165,748],
 [9,22,220,546],
 [10,28,280,496],[10,29,286,137]
];
for(const [d,k,R,V] of cases){
  const [r,v]=rank(matrix(d,k));
  if(r!==R||v!==V)throw Error("rank or pivot certificate mismatch");
  console.log("PASS",d,k,columns(d).length,r,v);
}
console.log("ALL 14 CASES PASS");
