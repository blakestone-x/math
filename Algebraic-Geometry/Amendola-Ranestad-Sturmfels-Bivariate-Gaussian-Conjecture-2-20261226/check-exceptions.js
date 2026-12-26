// Exact integer certificate for the three exceptional plane triple-point systems.
// Run: node this-file.js ; no dependencies.
'use strict';
const components = [
  [0n,0n,1n,0n,2n], [1n,2n,3n,1n,1n], [-2n,1n,2n,-1n,3n],
  [3n,-1n,4n,1n,2n], [-1n,-3n,1n,0n,5n],
];
for (const [x,y,a,b,c] of components) {
  if (!(a>0n && a*c-b*b>0n)) throw Error('nonpositive covariance');
}
function monomials(d) {
  const out=[];
  for(let h=0;h<=d;h++) for(let i=0;i<=h;i++) out.push([i,h-i]);
  return out;
}
function matrix(d,k) {
  const cols=monomials(d), rows=[];
  for(const [x,y,a,b,c] of components.slice(0,k)) {
    const moments=new Map(), key=(i,j)=>i+','+j;
    const M=(i,j)=>i<0||j<0?0n:moments.get(key(i,j));
    for(const [i,j] of cols) {
      const v=i+j===0?1n:i>0?
        x*M(i-1,j)+BigInt(i-1)*a*M(i-2,j)+BigInt(j)*b*M(i-1,j-1):
        y*M(0,j-1)+BigInt(j-1)*c*M(0,j-2);
      moments.set(key(i,j),v);
    }
    for(let t=0;t<6;t++) rows.push(cols.map(([i,j])=>{
      const I=BigInt(i),J=BigInt(j);
      return [
        M(i,j), I*M(i-1,j), J*M(i,j-1),
        (I*(I-1n)/2n)*M(i-2,j), I*J*M(i-1,j-1),
        (J*(J-1n)/2n)*M(i,j-2)
      ][t];
    }));
  }
  return rows;
}
function bareiss(input) {
  const n=input.length, A=input.map(row=>row.slice());
  if(A.some(row=>row.length!==n)) throw Error('nonsquare');
  let prev=1n, sign=1n;
  for(let i=0;i<n-1;i++) {
    let p=i; while(p<n && A[p][i]===0n)p++;
    if(p===n)return 0n;
    if(p!==i){ [A[p],A[i]]=[A[i],A[p]]; sign=-sign; }
    for(let a=i+1;a<n;a++) for(let b=i+1;b<n;b++) {
      const z=A[a][b]*A[i][i]-A[a][i]*A[i][b];
      if(z%prev!==0n)throw Error('nonexact division');
      A[a][b]=z/prev;
    }
    for(let a=i+1;a<n;a++)A[a][i]=0n;
    prev=A[i][i];
  }
  return sign*A[n-1][n-1];
}
const tests=[
  [3,2,10,-216n],
  [4,2,12,8424n],
  [6,5,28,-204793237291908557949555276085639953600n],
];
for(const [d,k,n,expected] of tests){
  const J=matrix(d,k);
  const A=J.slice(0,n).map(row=>row.slice(0,n));
  const result=bareiss(A);
  if(result!==expected||result===0n)throw Error('failed d='+d+', k='+k);
  console.log('d='+d+', k='+k+', rank witness='+n+', det='+result);
}
console.log('PASS all three exact nonzero minors.');
