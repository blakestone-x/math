// Node 20+, exact small diagnostic. No libraries or external data.
let summary=[];
for(let n=2;n<=4;n++){
 const N=(1<<n)-1, D=1<<(n*n);let assoc=0,checked=0,subsetChecks=0,left=0,right=0;
 for(let mask=1;mask<D-1;mask++){
  const a=(i,j)=>(mask>>>(i*n+j))&1;
  let ok=true;
  outer:for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++)if(a(a(i,j),k)!==a(i,a(j,k))){ok=false;break outer;}
  if(!ok)continue; assoc++;
  const prod=(X,Y)=>{let z=0;for(let i=0;i<n;i++)if(X&(1<<i))for(let j=0;j<n;j++)if(Y&(1<<j))z|=1<<a(i,j);return z;};
  const P=Array.from({length:N},(_,i)=>Array.from({length:N},(_,j)=>prod(i+1,j+1)));
  const counts=[0,0,0,0];for(const row of P)for(const y of row)counts[y]++;
  if(!counts[1]||!counts[2]||!counts[3])throw Error("missing output");
  const profiles=P.map((row,X)=>{let v=[0,0,0,0];for(let j=0;j<N;j++){if(row[j]!==3)v[row[j]-1]|=1<<j;let y=P[j][X];if(y!==3)v[2+y-1]|=1<<j;}return v;});
  const le=(x,y)=>x.every((v,i)=>(v&y[i])===v);
  const eq=(x,y)=>x.every((v,i)=>v===y[i]);
  const twin=(i,j)=>Array.from({length:n},(_,k)=>a(i,k)===a(j,k)&&a(k,i)===a(k,j)).every(Boolean);
  for(let X=1;X<=N;X++){
   const xs=Array.from({length:n},(_,i)=>i).filter(i=>X&(1<<i));
   const isTwin=xs.every(i=>twin(i,xs[0]));
   const maximal=!profiles.some(q=>le(profiles[X-1],q)&&!eq(profiles[X-1],q));
   if(isTwin!==maximal)throw Error("maximal profile");
   if(maximal){let size=0;for(let i=0;i<n;i++)size+=twin(i,xs[0]);let fiber=profiles.filter(q=>eq(q,profiles[X-1])).length;if(fiber!==(1<<size)-1)throw Error("fiber");}
   subsetChecks++;
  }
  const z=[0,1].find(i=>[0,1].every(j=>a(i,j)===i&&a(j,i)===i));
  if(z!==undefined && counts[3]<2*counts[1<<(1-z)])throw Error("mixed-count separation");
  const isLeft=[0,1].every(i=>[0,1].every(j=>a(i,j)===i)),isRight=[0,1].every(i=>[0,1].every(j=>a(i,j)===j));
  if(isLeft){left++;if(P.some(row=>row.some(y=>y!==row[0])))throw Error("left projection");}
  if(isRight){right++;if(P.some((row,i)=>row.some((y,j)=>y!==P[0][j])))throw Error("right projection");}
  checked++;
 }
 summary.push({n,allBinaryTables:D,assocSquareTwo:assoc,checked,subsetChecks,left,right});
}
console.log(JSON.stringify(summary));

