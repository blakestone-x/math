const assert = require('node:assert/strict');
const p=2521, mod=x=>((x%p)+p)%p;
function pow(a,n){let b=1;while(n){if(n%2)b=mod(b*a);a=mod(a*a);n=Math.floor(n/2)}return b}
for(let j=2;j*j<=p;j++)assert(p%j!==0);
let g=2;while([2,3,5,7].some(l=>pow(g,(p-1)/l)===1))g++;
function comp(n){if(!n)return [[]];let a=[];for(let k=1;k<=n;k++)for(const b of comp(n-k))a.push([k,...b]);return a}
function mul(a,b,r){let c=Array(r).fill(0);for(let i=0;i<r;i++)for(let j=0;j+i<r;j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c}
function binom(n,k){let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return v}
function jet(k,z,r){let a=Array(r).fill(0);for(let i=0;i<=Math.min(r-1,k);i++)a[i]=mod(binom(k,i)*pow(z,k-i));a[0]=mod(a[0]-1);return a}
function entry(a,b,z,r){let u=0,v=0,c=Array(r).fill(0);c[0]=1;while(u<a.length){if(v>=b.length)return null;let first=b[v],s=0;while(s<a[u]&&v<b.length)s+=b[v++];if(s!==a[u])return null;c=mul(c,jet(first,z,r),r);u++}if(v!==b.length)return null;if((b.length-a.length)%2)c=c.map(x=>mod(-x));return c}
function rank(A){const n=A.length;let row=0;for(let j=0;j<n&&row<n;j++){let k=row;while(k<n&&!A[k][j])k++;if(k===n)continue;[A[k],A[row]]=[A[row],A[k]];let inv=pow(A[row][j],p-2);for(let c=j;c<n;c++)A[row][c]=mod(A[row][c]*inv);for(let k=row+1;k<n;k++){let x=A[k][j];if(x)for(let c=j;c<n;c++)A[k][c]=mod(A[k][c]-x*A[row][c]);}row++}return row}
let cases=0,entries=0,degree=0;
for(let n=1;n<=7;n++){const C=comp(n),d=C.length;for(let m=1;m<=n+1;m++){let z=pow(g,(p-1)/m);assert(pow(z,m)===1);for(let i=1;i<m;i++)assert(pow(z,i)!==1);for(let r=1;r<=Math.floor(n/m)+1;r++){let A=Array.from({length:d*r},()=>new Int32Array(d*r));for(let i=0;i<d;i++)for(let j=0;j<d;j++){let h=entry(C[j],C[i],z,r);if(h){entries+=r;for(let k=0;k<r;k++)for(let l=k;l<r;l++)A[l*d+i][k*d+j]=h[l-k]}}let expected=C.reduce((s,a)=>s+Math.max(0,r-a.filter(k=>k%m===0).length),0);assert(rank(A)===expected);cases++;degree+=d*r;}}}
console.log(JSON.stringify({p,g,cases,entries,degree}));

