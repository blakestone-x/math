const assert=require('node:assert/strict'),N=25;
let parts=0,hooks=0,checks=0,histChecks=0;
const p=Array(N+1).fill(0n);p[0]=1n;for(let a=1;a<=N;a++)for(let n=a;n<=N;n++)p[n]+=p[n-a];
const hist=Array.from({length:N+1},()=>Array.from({length:N+2},()=>[Array(N+1).fill(0n),Array(N+1).fill(0n)]));
function visit(n,a){parts++;const H=Array(n+1).fill(0);for(let i=0;i<a.length;i++)for(let j=1;j<=a[i];j++){let below=0;for(let k=i+1;k<a.length;k++)if(a[k]>=j)below++;let h=a[i]-j+below+1;H[h]++;hooks++;}
for(let t=1;t<=N+1;t++){let z=0;for(let h=t;h<=n;h+=t)z+=H[h];hist[n][t][0][H[t]||0]++;hist[n][t][1][z]++;}}
function enumP(n,r,a){if(!r){visit(n,a);return;}for(let x=Math.min(r,a.length?a.at(-1):r);x>=1;x--)enumP(n,r-x,[...a,x]);}
for(let n=0;n<=N;n++)enumP(n,n,[]);
function C(n,k){let a=1n;for(let j=1;j<=k;j++)a=a*BigInt(n-j+1)/BigInt(j);return a;}
for(let t=1;t<=N+1;t++){let F=Array.from({length:N+1},(_,n)=>[p[n],...Array(N).fill(0n)]),G=F.map(a=>a.slice());
for(let j=1;j*t<=N;j++)for(let copy=0;copy<t;copy++){let w=j*t;
// multiply F by 1+(u-1)q^w, G by (1-q^w)/(1-u^j q^w).
for(let n=N;n>=w;n--)for(let h=0;h<=N;h++)F[n][h]=(F[n][h]||0n)-F[n-w][h]+(h?F[n-w][h-1]:0n);
for(let n=N;n>=w;n--)for(let h=0;h<=N;h++)G[n][h]-=G[n-w][h];
for(let n=w;n<=N;n++)for(let h=j;h<=N;h++)G[n][h]+=G[n-w][h-j];
}
for(let n=0;n<=N;n++){let E1=0n,E2=0n,M1=0n,M2=0n;for(let h=0;h<=N;h++){assert.equal(F[n][h],hist[n][t][0][h]);assert.equal(G[n][h],hist[n][t][1][h]);histChecks+=2;E1+=BigInt(h)*F[n][h];E2+=BigInt(h)*G[n][h];}
for(let j=1;j*t<=n;j++){M1+=BigInt(t)*p[n-j*t];for(let d=1;d<=j;d++)if(j%d===0)M2+=BigInt(d*t)*p[n-j*t];}assert.equal(E1,M1);assert.equal(E2,M2);checks+=2;}}
console.log({N,parts,hooks,histChecks,checks});
