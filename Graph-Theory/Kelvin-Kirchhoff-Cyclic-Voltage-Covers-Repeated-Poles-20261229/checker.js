// Run with Node.js; exact finite-field diagnostics, not a proof.
const p=1009, mod=x=>((x%p)+p)%p;
function pow(a,b){a=mod(a);b=((b%(p-1))+(p-1))%(p-1);let r=1;while(b){if(b&1)r=r*a%p;a=a*a%p;b>>=1}return r}
const inv=a=>{if(!mod(a))throw Error("zero");return pow(a,p-2)};
function trinv(A){const n=A.length;let B=A.map((r,i)=>[...r.map(mod),...Array.from({length:n},(_,j)=>+(i===j))]);for(let j=0;j<n;j++){let i=j;while(i<n&&!B[i][j])i++;if(i===n)return null;[B[i],B[j]]=[B[j],B[i]];let k=inv(B[j][j]);for(let t=j;t<2*n;t++)B[j][t]=B[j][t]*k%p;for(i=0;i<n;i++)if(i!==j){k=B[i][j];if(k)for(let t=j;t<2*n;t++)B[i][t]=mod(B[i][t]-k*B[j][t]);}}return mod(B.reduce((s,r,i)=>s+r[n+i],0))}
let r=2;while([504,336,144].some(k=>pow(r,k)===1))r++;let counts={direct:0,singular:0,repeated:0};
const mat=n=>Array.from({length:n},()=>Array(n).fill(0));
function add(A,u,v,c,z=1){A[u][u]=mod(A[u][u]+c);A[v][v]=mod(A[v][v]+c);A[u][v]=mod(A[u][v]-c*z);A[v][u]=mod(A[v][u]-c*inv(z));}
let seed=38112;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let m=1;m<=5;m++)for(let b=0;b<15;b++){let E=[[0,0,1,1+rnd(7)]];for(let i=1;i<m;i++)E.push([i-1,i,0,1+rnd(7)]);for(let j=0;j<m+2;j++)E.push([rnd(m),rnd(m),rnd(7)-3,1+rnd(7)]);
for(let n of [1,2,3,4,6,7,8,9,12]){let N=m*n,A=mat(N);for(let [u,v,a,c] of E)for(let j=0;j<n;j++)add(A,u*n+j,v*n+((j+a)%n+n)%n,c);A=A.map(row=>row.map(x=>mod(x+inv(N))));
let actual=trinv(A);if(actual===null){counts.singular++;continue}
let s=0,failed=false;for(let j=0;j<n;j++){let B=mat(m),z=pow(r,j*(p-1)/n);for(let [u,v,a,c]of E)add(B,u,v,c,pow(z,a));if(j===0)B=B.map(row=>row.map(x=>mod(x+inv(m))));let t=trinv(B);if(t===null){failed=true;break}s=mod(s+t-(j===0?1:0))}
if(failed||s!==mod(actual-1))throw Error("Fourier mismatch");counts.direct++;
}}
for(let n of [1,2,3,4,6,7,8,9,12,14,16,18,21,24,28,36,42,48]){let A=mat(n);for(let [a,c]of [[1,3],[2,6],[3,1]])for(let j=0;j<n;j++)add(A,j,(j+a)%n,c);A=A.map(row=>row.map(x=>mod(x+inv(n))));let actual=trinv(A);if(actual===null)continue;let U=[1,0,0],V=[mod(-2),1,0];for(let i=2;i<=n;i++){let W=[mod(-4*V[0]-U[0]),mod(2*V[0]-4*V[1]-U[1]),mod(4*V[1]-4*V[2]-U[2])];U=V;V=W}
let [T,T1,T2]=V,den=mod(T-1);let rhs=mod((n*n-1)*inv(432)-inv(108)-T1*inv(72)*inv(den)-mod(T2*den-T1*T1)*inv(24)*inv(den)**2);if(rhs!==mod(actual-1))throw Error("repeated-pole mismatch");counts.repeated++}
console.log(counts);
// Expected { direct: 674, singular: 1, repeated: 18 }.
