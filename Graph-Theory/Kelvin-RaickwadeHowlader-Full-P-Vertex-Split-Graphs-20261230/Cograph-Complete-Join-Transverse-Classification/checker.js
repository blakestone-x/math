// Exact integer-scaled diagnostics for transverse fan and join seeds.
// Does not prove the unrestricted theorem or certify analytic IFT.
function mat(n){return Array.from({length:n},()=>Array(n).fill(0n))}
function determinant(M){let a=M.map(x=>x.slice()),d=1n,sgn=1n,n=a.length;for(let k=0;k<n-1;k++){let z=k;while(z<n&&a[z][k]===0n)z++;if(z===n)return 0n;if(z!==k){[a[k],a[z]]=[a[z],a[k]];sgn=-sgn}let p=a[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let v=a[i][j]*p-a[i][k]*a[k][j];if(v%d!==0n)throw Error("nonexact Bareiss");a[i][j]=v/d;}d=p;}return n?sgn*a[n-1][n-1]:1n}
let counts={fan:0,join:0,AB_entries:0,inverse_diagonals:0,support_pairs:0,nonzero_square_dets:0}
function verify(A,B,factor,edge,kind){let n=A.length;for(let i=0;i<n;i++){if(B[i][i]!==0n)throw Error("inverse diag");counts.inverse_diagonals++;for(let j=0;j<n;j++){if(A[i][j]!==A[j][i]||B[i][j]!==B[j][i])throw Error("sym");if(i<j){if((A[i][j]!==0n)!==edge(i,j))throw Error("support");counts.support_pairs++}let z=0n;for(let k=0;k<n;k++)z+=A[i][k]*B[k][j];if(z!==(i===j?factor:0n))throw Error("AB");counts.AB_entries++}}let C=B.map(row=>row.map(x=>x*x));if(determinant(C)===0n)throw Error("square singular");counts.nonzero_square_dets++;counts[kind]++}
for(let N=1;N<=32;N++){if(N===2)continue;let m=BigInt(N),n=N+2,A=mat(n),B=mat(n);A[0][0]=A[1][1]=m;A[0][1]=A[1][0]=m-2n;B[0][1]=B[1][0]=-m*m;for(let i=2;i<n;i++){A[i][i]=m*m;for(let j=0;j<2;j++){A[i][j]=A[j][i]=m;B[i][j]=B[j][i]=m}for(let j=2;j<n;j++)if(i!==j)B[i][j]=-2n;}verify(A,B,2n*m*m,(i,j)=>i<2,"fan")}
for(let P=3;P<=32;P++){let p=BigInt(P),n=P+4,A=mat(n),B=mat(n),a=8n*(p-1n),b=2n*(p-2n); // core last: s,t,u,v
let s=P,t=P+1,u=P+2,v=P+3;for(let i=0;i<P;i++){A[i][i]=-2n*a;for(let j of [s,t])A[i][j]=A[j][i]=a;for(let j of [s,t])B[i][j]=B[j][i]=p-2n;for(let j of [u,v])B[i][j]=B[j][i]=b;for(let j=0;j<P;j++)if(i!==j)B[i][j]=p-2n}
A[s][s]=A[t][t]=-a;A[u][u]=A[v][v]=(p-2n)*(p-2n);A[u][v]=A[v][u]=p*(p-2n);
for(let i of [s,t])for(let j of [u,v]){A[i][j]=A[j][i]=-2n*(p-1n)*(p-2n);B[i][j]=B[j][i]=b}
B[s][t]=B[t][s]=b;B[u][v]=B[v][u]=8n*(p-1n);
verify(A,B,a*b,(i,j)=>(i<P&&(j===s||j===t))||(i===s||i===t)&&(j===u||j===v)||(i===u&&j===v),"join")}
console.log(JSON.stringify(counts))

