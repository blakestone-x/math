const N=239, W=[[1n]], C=[[1n]], fac=[1n];
let tests=0;
for(let n=1;n<=N;n++){
 fac.push(fac[n-1]*BigInt(n));
 C.push(Array.from({length:n+1},(_,j)=>(C[n-1][j-1]||0n)+(C[n-1][j]||0n)));
 const row=Array(n+1).fill(0n); row[0]=1n;
 for(let k=0;k<=n-1-k;k++){
  let d=n-1-k,a=W[k],b=W[d],i=0,j=0,mul=k===d?1n:2n;
  for(let t=0;t<=n-1;t++){
   row[t+1]+=mul*C[t][i]*a[i]*b[j];
   if(t===n-1)break;
   if(j===d || (i<k && a[i+1]*BigInt(j+1)*b[j]>=b[j+1]*BigInt(i+1)*a[i]))i++;else j++;
  }
 }
 for(let b=1;b<n;b++)if(row[b]*row[b]*BigInt(b+1)<row[b-1]*row[b+1]*BigInt(b))throw Error("logconcavity");
 W.push(row);
 for(let s=0;s<=n;s++){
  let b=n-s;
  if(row[b]*BigInt(n+16)**BigInt(s)>fac[b]*BigInt(6*(n+8))**BigInt(s))throw Error("barrier");
  tests++;
 }
}
console.log({tests}); // 28919

