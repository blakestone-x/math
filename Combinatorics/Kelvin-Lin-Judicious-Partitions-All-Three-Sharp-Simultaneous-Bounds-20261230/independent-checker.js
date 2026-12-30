// Independent exact finite corroboration; no theorem reliance.
let count=0, edgeChecks=0, maxN=7;
for(let n=2;n<=maxN;n++){
  let E=[];
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
  let d=Array(n).fill(0),w=0,prev=0;
  for(let t=1;t<(1<<E.length);t++){
    let mask=t^(t>>1),diff=prev^mask,idx=31-Math.clz32(diff),sgn=(mask&diff)?1:-1;
    let [i,j]=E[idx];d[i]+=sgn;d[j]+=sgn;w+=sgn;prev=mask;
    let num=0;
    for(let a of d)if(a>0&&a*(a+1)<=2*w)num++;
    if(num<2)throw new Error(JSON.stringify({n,mask,w,d}));
    count++;edgeChecks+=n;
  }
}
let K=0;
for(let k=7n;k<=100000n;k++){
  let q=k-1n,gammaNum=(k-2n)**2n-k%2n,gammaQ=(q-2n)**2n-q%2n,diff=gammaNum*q-gammaQ*k;
  if(!(diff>gammaNum&&2n*diff>k*q&&gammaNum<k*k))throw new Error(String(k));
  K++;
}
console.log({graphs:count,vertexDegreePredicates:edgeChecks,gammaChecks:K});
