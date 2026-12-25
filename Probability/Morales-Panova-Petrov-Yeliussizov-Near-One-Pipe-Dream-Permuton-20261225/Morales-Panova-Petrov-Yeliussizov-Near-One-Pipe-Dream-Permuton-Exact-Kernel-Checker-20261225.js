// Exact rational recurrence and Proposition 5.1 check (common power denominators).
function C(n,k){if(k<0||k>n)return 0n;let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n-i+1)/BigInt(i);return c}
function form(n,i,j,a,b,D){let z=0n,e=b-a;function term(k,l){return e**BigInt(k)*a**BigInt(l)*b**BigInt(D-k-l)}
 for(let k=0;k<=Math.min(i-1,j-1);k++)z+=C(i-1,k)*C(j-1,k)*term(2*k+1,i+j-2-2*k);
 if(i+j==n+1)z+=term(0,n);
 if(i+j>n+1){let s=i+j-n;for(let k=0;k<=Math.min(s-2,n-1);k++)z+=C(s-2,k)*C(n,k+1)*term(2*k+2,n+s-3-2*k)}
 return z
}
let tests=0;
for(let [a,b] of [[1n,10n],[37n,100n],[4n,5n],[999n,1000n]]){let old,e=b-a;
for(let n=1;n<=16;n++){let A=[],D=n*(n+1),step=2*n;function t(k,l,d){return e**BigInt(k)*a**BigInt(l)*b**BigInt(d-k-l)}
 A[1]=[...Array(n+1)].map((_,j)=>j===0?0n:j===n?t(0,n-1,D):t(1,j-1,D));
 for(let i=2;i<=n;i++){A[i]=Array(n+1).fill(0n);for(let r=1;r<n;r++){let v=old[i-1][r];A[i][r]+=v*t(0,1,step);for(let j=r+1;j<n;j++)A[i][j]+=v*t(2,j-r-1,step);A[i][n]+=v*t(1,n-r-1,step)}}
 for(let i=1;i<=n;i++){if(A[i].reduce((x,y)=>x+y,0n)!==b**BigInt(D))throw Error("row normalization");
 for(let j=1;j<=n;j++){if(A[i][j]!==form(n,i,j,a,b,D))throw Error(JSON.stringify({n,i,j}));tests++}}old=A
}}
console.log({exactRationalChecks:tests});
