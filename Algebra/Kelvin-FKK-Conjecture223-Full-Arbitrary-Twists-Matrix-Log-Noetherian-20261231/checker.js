// Exact integer diagnostic for matrix-log cokernel residues.
let cases=0,rels=0,compat=0;
const zero=(m,n=m)=>Array.from({length:m},()=>Array(n).fill(0));
const add=(a,b)=>a.map((r,i)=>r.map((x,j)=>x+b[i][j]));
const sub=(a,b)=>a.map((r,i)=>r.map((x,j)=>x-b[i][j]));
const mul=(a,b)=>a.map(r=>b[0].map((_,j)=>r.reduce((s,x,k)=>s+x*b[k][j],0)));
const eq=(a,b)=>a.every((r,i)=>r.every((x,j)=>x===b[i][j]));
const comm=(a,b)=>sub(mul(a,b),mul(b,a));
const I=n=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>+(i===j)));
for(let m=3;m<=6;m++){
 let x=m-1,r=m-1,A=(a,b)=>Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>+((i===a?b:i===b?a:i)===j)));
 let B=Array.from({length:r},(_,a)=>add(A(x,a),I(m)));
 let R0=B.flat(),mats={};
 for(let a=0;a<r;a++)for(let b=a+1;b<r;b++){
  let M=zero(r*m);
  const block=(i,j,C,sgn=1)=>{for(let p=0;p<m;p++)for(let q=0;q<m;q++)M[i*m+p][j*m+q]+=sgn*C[p][q]};
  for(let i=0;i<r;i++)block(i,i,A(a,b));
  block(a,a,B[b]);block(b,a,B[b],-1);
  block(b,b,B[a]);block(a,b,B[a],-1);
  if(!eq(mul(M,R0),mul(R0,A(a,b))))throw Error("R0");
  compat++;mats[[a,b]]=mats[[b,a]]=M;
 }
 for(let a=0;a<r;a++)for(let b=a+1;b<r;b++)for(let c=0;c<r;c++)if(c!==a&&c!==b){
  if(!eq(comm(mats[[a,b]],add(mats[[a,c]],mats[[b,c]])),zero(r*m)))throw Error("triple");
  rels++;
  for(let d=c+1;d<r;d++)if(d!==a&&d!==b){
   if(!eq(comm(mats[[a,b]],mats[[c,d]]),zero(r*m)))throw Error("disjoint");
   rels++;
  }
 }
 cases++;
}
console.log({cases,compat,rels});
