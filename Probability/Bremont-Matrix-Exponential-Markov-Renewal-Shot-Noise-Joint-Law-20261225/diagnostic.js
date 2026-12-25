// Numerical cross-check, not a formal or rigorous integration certificate.
function mm(a,b){return a.map(r=>b[0].map((_,j)=>r.reduce((s,x,k)=>s+x*b[k][j],0)))}
function eye(n){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1:0))}
function solve(A,b){A=A.map((r,i)=>[...r,b[i]]);let n=b.length;for(let i=0;i<n;i++){let k=i;for(let j=i+1;j<n;j++)if(Math.abs(A[j][i])>Math.abs(A[k][i]))k=j;[A[k],A[i]]=[A[i],A[k]];let p=A[i][i];for(let j=i;j<=n;j++)A[i][j]/=p;for(let k=0;k<n;k++)if(k!==i){let q=A[k][i];for(let j=i;j<=n;j++)A[k][j]-=q*A[i][j]}}return A.map(r=>r[n])}
const b=2.3, s=.35,z=.82,v=.7,gamma=.6;
const scenarios=[
 {d:[2],S:[[[-1.4,1.4],[0,-1.4]]],t:[[0,1.4]],a:[[1,0]],tr:[[{p:1,w:.6}]]},
 {d:[1,2],S:[[[-1.2]],[[-2,2],[0,-2]]],t:[[1.2],[0,2]],a:[[1],[1,0]],tr:[[{p:.6,w:.35},{p:.4,w:1}],[{p:.3,w:.7},{p:.7,w:.2}]]}
];let results=[];
for(const sc of scenarios){let {d,S,t,a,tr}=sc,offset=[0];for(let k of d)offset.push(offset.at(-1)+k);let D=offset.at(-1);let M=[eye(D)];for(let n=0;n<100;n++){let A=Array.from({length:D},()=>Array(D).fill(0));for(let j=0;j<d.length;j++){for(let u=0;u<d[j];u++){for(let w=0;w<d[j];w++)A[offset[j]+u][offset[j]+w]-=S[j][u][w];for(let k=0;k<d.length;k++){let p=tr[j][k].p*Math.exp(-(s+n*gamma)*tr[j][k].w);for(let w=0;w<d[k];w++)A[offset[j]+u][offset[k]+w]-=z*t[j][u]*p*a[k][w]}}}M.push(mm(A,M.at(-1)).map(r=>r.map(x=>x/(n+1))))}
function evalM(x){let R=eye(D).map(r=>r.map(()=>0));for(let n=M.length-1;n>=0;n--)for(let i=0;i<D;i++)for(let j=0;j<D;j++)R[i][j]=x*R[i][j]+M[n][i][j];return R}
let w=[];for(let j=0;j<d.length;j++){w.push(...solve(S[j].map((r,k)=>r.map((x,l)=>(k===l?v:0)-x)),t[j]))}const c=solve(evalM(b),w);function exact(i,x){let val=0;for(let j=0;j<d.length;j++){let {p,w}=tr[i][j],Y=evalM(x*Math.exp(-gamma*w));let arr=Y.map(r=>r.reduce((s,x,k)=>s+x*c[k],0));val+=z*p*Math.exp(-s*w)*a[j].reduce((t,x,k)=>t+x*arr[offset[j]+k],0)}return val}
let N=300, H=500;let grid=Array.from({length:d.length},()=>Array(N+1).fill(0));function mark(j,x){let rate=-S[j][0][0];return d[j]===1?rate*Math.exp(-rate*x):rate**2*x*Math.exp(-rate*x)}
function tail(j,l){let rate=-S[j][0][0];return d[j]===1?Math.exp(-rate*l)*rate/(rate+v):Math.exp(-rate*l)*rate**2*(l/(rate+v)+1/(rate+v)**2)}
let it;for(it=0;it<100;it++){let next=grid.map(r=>r.map(()=>0)),err=0;for(let i=0;i<d.length;i++)for(let k=0;k<=N;k++){let x=b*k/N,F=0;for(let j=0;j<d.length;j++){let {p,w}=tr[i][j],a0=x*Math.exp(-gamma*w),l=b-a0,sum=tail(j,l);for(let q=0;q<H;q++){let h=(q+.5)*l/H,y=(a0+h)*N/b,k0=Math.min(N-1,Math.floor(y)),f=y-k0;sum+=l/H*mark(j,h)*((1-f)*grid[j][k0]+f*grid[j][k0+1])}F+=z*p*Math.exp(-s*w)*sum}next[i][k]=F;err=Math.max(err,Math.abs(F-grid[i][k]))}grid=next;if(err<1e-12)break}
let maxerr=0;for(let i=0;i<d.length;i++)for(let k=0;k<=N;k++)maxerr=Math.max(maxerr,Math.abs(grid[i][k]-exact(i,k*b/N)));results.push({D,iterations:it,maxerr,analytic0:exact(0,0),grid0:grid[0][0]})}
console.log(JSON.stringify(results,null,2));
if(results.some(x=>x.maxerr>1e-5))throw Error("grid diagnostic discrepancy");
