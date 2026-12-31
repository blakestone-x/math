
function bin(n,k){if(k<0||k>n)return 0;let r=1;for(let i=1;i<=k;i++)r=r*(n-i+1)/i;return Math.round(r)}
function evalH(x,k,p){let h=Array(k+1).fill(0);h[0]=1;for(const a of x)for(let j=1;j<=k;j++)h[j]=(h[j]+a*h[j-1])%p;return h}
function singular(x,k,p){let h=evalH(x,k,p);if(h[k])return false;for(let a of x){let d=0;for(let j=1;j<=k;j++)d=(h[j-1]+a*d)%p;if(d)return false}return true}
function multiplicity(f,v,p){let a=[...f],m=0;while(a.length>1){let b=Array(a.length-1);b[b.length-1]=a.at(-1);for(let i=b.length-2;i>=0;i--)b[i]=(a[i+1]+v*b[i+1])%p;if((a[0]+v*b[0])%p!==0)break;m++;a=b}return m}
function formula(n,k,p){let N=n+k-1,a=N%p,M=(N-a)/p,B=Math.floor((n-2-a)/p);if(B<0)return 1;let count=0;for(let i=0;i<p**(B+1);i++){let z=i,T=Array(M+1).fill(0);T[M]=1;for(let j=0;j<=B;j++){T[j]=(p-z%p)%p;z=Math.floor(z/p)}let f=Array(n+1).fill(0);f[0]=1;for(let v=0;v<p;v++){let mu=p*multiplicity(T,v,p)+(v===0?a:0),cap=Math.max(0,mu-1),g=Array(n+1).fill(0);for(let j=0;j<=n;j++)for(let m=0;m<=Math.min(cap,n-j);m++)g[j+m]+=f[j]*bin(j+m,m);f=g}count+=f[n]}return count}
let cases=0,tuples=0,sings=0;
for(const p of [2,3,5,7])for(let n=2;n<=6;n++)if(p**n<=2500)for(let k=2;k<=12;k++){let direct=0;for(let j=0;j<p**n;j++){let z=j,x=[];for(let i=0;i<n;i++){x.push(z%p);z=Math.floor(z/p)}if(singular(x,k,p))direct++;tuples++}let exact=formula(n,k,p);if(direct!==exact)throw Error(JSON.stringify({p,n,k,direct,exact}));cases++;sings+=direct}
let result={status:'PASS',cases,tuples,singular_points:sings};if(typeof text==='function')text(result);else console.log(JSON.stringify(result));

