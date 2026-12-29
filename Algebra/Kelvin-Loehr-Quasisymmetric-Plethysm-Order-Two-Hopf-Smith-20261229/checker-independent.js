"use strict";
const P=2521,G=17,R=18;
const mod=x=>((x%P)+P)%P;
function pow(a,n){let r=1;while(n){if(n&1)r=r*a%P;a=a*a%P;n>>=1}return r}
function choose(n,k){let x=1;for(let j=1;j<=k;j++)x=x*(n-j+1)/j;if(!Number.isSafeInteger(x))throw Error("binomial");return x}
const zero=()=>Array(R).fill(0);
function poly(j,z){let t=zero();for(let k=0;k<=j&&k<R;k++)t[k]=choose(j,k)*pow(z,j-k)%P;return t}
function sub(a,b){return a.map((x,i)=>mod(x-b[i]))}
function mul(a,b){let r=zero();for(let i=0;i<R;i++)if(a[i])for(let j=0;i+j<R;j++)if(b[j])r[i+j]=mod(r[i+j]+a[i]*b[j]);return r}
function pp(a,k){let r=zero();r[0]=1;for(let j=0;j<k;j++)r=mul(r,a);return r}
function val(a){let i=a.findIndex(x=>x!==0);return i<0?R:i}
function divUnit(a,b,v){let q=zero(),inv=pow(b[v],P-2);for(let i=0;i+v<R;i++){let x=a[i+v];for(let j=0;j<i;j++)x-=q[j]*b[i+v-j];q[i]=mod(mod(x)*inv)}return q}
function smith(A){let d=A.length,vs=[];for(let k=0;k<d;k++){let best=R,x=-1,y=-1;for(let i=k;i<d;i++)for(let j=k;j<d;j++){let v=val(A[i][j]);if(v<best){best=v;x=i;y=j}}if(best===R){while(vs.length<d)vs.push(R);break}vs.push(best);[A[k],A[x]]=[A[x],A[k]];for(let row of A)[row[k],row[y]]=[row[y],row[k]];for(let i=k+1;i<d;i++){let q=divUnit(A[i][k],A[k][k],best);for(let j=k;j<d;j++)A[i][j]=sub(A[i][j],mul(q,A[k][j]));if(val(A[i][k])!==R)throw Error("clear");}}return vs}
let cases=0,pivots=0,monomials=0,terms=0;
for(let a=1;a<=4;a++)for(let b=1;b<=4;b++)for(let n=1;n<=16;n++){
let basis=[];for(let k=0;k*(a+b)<=n;k++)for(let i=0;i*a+k*(a+b)<=n;i++){let rem=n-i*a-k*(a+b);if(rem%b===0)basis.push([i,rem/b,k])}
if(!basis.length)continue;let index=new Map(basis.map((v,i)=>[v.join(),i]));
for(let m=1;m<=a+b;m++){if(a%m&&b%m&&(a+b)%m)continue;
let z=pow(G,(P-1)/m);if(pow(z,m)!==1||Array.from({length:m-1},(_,i)=>i+1).some(i=>pow(z,i)===1))throw Error("order");
let one=zero();one[0]=1;let pa=sub(poly(a,z),one),pb=sub(poly(b,z),one),pc=sub(poly(a+b,z),one),cross=sub(poly(b,z),poly(a,z));
let A=Array.from({length:basis.length},()=>Array.from({length:basis.length},zero));
for(let col=0;col<basis.length;col++){let [i,j,k]=basis[col],pref=mul(pp(pa,i),pp(pb,j));for(let h=0;h<=k;h++){let row=index.get([i+h,j+h,k-h].join());let p=mul(pref,mul(pp(pc,k-h),pp(cross,h))).map(x=>mod(x*choose(k,h)));A[row][col]=p;terms++}}
let expect=basis.map(([i,j,k])=>(a%m===0?i:0)+(b%m===0?j:0)+((a+b)%m===0?k:0)).sort((x,y)=>x-y);
let got=smith(A);if(got.join()!==expect.join())throw Error(JSON.stringify({a,b,n,m,got,expect}));cases++;pivots+=got.length;monomials+=basis.length;
}}
console.log({cases,pivots,monomials,terms});
