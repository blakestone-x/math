const L=[
[0,0,2,3,3,3,3,1],[0,0,2,1,4,5,5,3],
[0,0,-4,0,3,2,1,1],[0,0,0,-4,2,2,1,5],
[0,0,0,0,-12,0,2,2],[0,0,0,0,0,-12,4,4],
[0,0,0,0,0,0,-16,0],[0,0,0,0,0,0,0,-16]];
const rs=[2,3,4,5,6,7,64,65,10,11,12,13,14,15,72,73,
16,17,20,21,22,23,66,67,24,25,28,29,30,31,74,75,
32,33,34,35,38,68,39,69,40,41,42,43,46,76,47,77,
48,49,50,51,52,53,80,81,56,57,58,59,60,61,82];
const n=8,p=101,M=[];
const mod=x=>((x%p)+p)%p;
function inv(a){for(let b=1;b<p;b++)if(mod(a*b)===1)return b;
throw Error('noninvertible');}
for(let j=0;j<n;j++){
  if(L.reduce((s,r)=>s+r[j],0)!==0)throw Error('column sum');
  for(let i=0;i<n;i++)if(i!==j&&L[i][j]<0)throw Error('rate');
}
for(const tr of [false,true])for(let i=0;i<n;i++)for(let j=0;j<n;j++){
  const row=Array(n*n).fill(0);
  for(let k=0;k<n;k++){
    row[i*n+k]+=tr?L[j][k]:L[k][j];
    row[k*n+j]-=tr?L[k][i]:L[i][k];
  }
  M.push(row);
}
const B=rs.map(i=>M[i].slice(0,63).map(mod));
let det=1;
for(let c=0;c<63;c++){
  let r=B.findIndex((row,j)=>j>=c&&row[c]!==0);
  if(r<0)throw Error('zero pivot');
  if(r!==c){[B[c],B[r]]=[B[r],B[c]];det=mod(-det);}
  const d=B[c][c];det=mod(det*d);
  const iv=inv(d);
  for(let j=c+1;j<63;j++){
    const m=mod(B[j][c]*iv);
    B[j]=B[j].map((x,k)=>mod(x-m*B[c][k]));
  }
}
if(det!==27)throw Error('determinant');
console.log('PASS: Markov generator; centralizer minor mod101 =',det);
