const primes=[];for(let n=5;n<=101;n++){let p=true;for(let i=2;i*i<=n;i++)if(n%i===0)p=false;if(p)primes.push(n)}
function mul(A,B,m){return A.map((row,i)=>row.map((_,j)=>A[i].reduce((s,v,k)=>(s+v*B[k][j])%m,0)))}
function add(A,B,m){return A.map((row,i)=>row.map((v,j)=>(v+B[i][j])%m))}
function norm(x,m){return ((x%m)+m)%m}
function modpow(x,n,m){let v=1;while(n-- >0)v=v*x%m;return v}
const N=[[1,-1,0],[0,1,-1],[0,0,1]],I=[[1,0,0],[0,1,0],[0,0,1]],Z=[[0,0,0],[0,0,0],[0,0,0]];
let tests=0,derivs=0;for(const p of primes){let m=p*p;const V=[[1,1,2],[1,1,2],[2,2,1]],dV=[[0,1,1],[1,0,-1],[1,-1,0]];let A=mul(N,V,m),dA=mul(N,dV,m),B=I,C=Z;for(let k=0;k<p;k++){C=add(mul(C,A,m),mul(B,dA,m),m);B=mul(B,A,m)}let tr=norm(B[0][0]+B[1][1]+B[2][2],m),dt=norm(C[0][0]+C[1][1]+C[2][2],m),expected=p*6*modpow(3,(p-3)/2,p)%m;if(tr!==0||dt!==expected||dt===0)throw Error(JSON.stringify({p,tr,dt,expected}));derivs++;
for(let x=0;x<p;x++)for(let y=0;y<p;y++){const a=mul(N,[[1,x,x*y%p],[x,1,y],[x*y%p,y,1]],p);let b=I;for(let k=0;k<p;k++)b=mul(b,a,p);let t=norm(b[0][0]+b[1][1]+b[2][2],p);if(t!==norm(3-x-y,p))throw Error("Frobenius");tests++}}
console.log(JSON.stringify({primes:primes.length,derivs,tests}));