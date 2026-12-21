console.log((()=>{
const Q=1n<<100n, MAX=24;
function add(a,b){return[a[0]+b[0],a[1]+b[1]]}
function neg(a){return[-a[1],-a[0]]}
function fl(a,b){let q=a/b;return a<0n&&a%b!==0n?q-1n:q}
function ce(a,b){return -fl(-a,b)}
function raw(n,d=1n){return[fl(n*Q,d),ce(n*Q,d)]}
function mul(a,b){let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];p.sort((x,y)=>x<y?-1:x>y?1:0);return[fl(p[0],Q),ce(p[3],Q)]}
function div(a,d){return[fl(a[0],d),ce(a[1],d)]}
function sc(a,d){return mul(a,raw(BigInt(d)))}
let fac=[1n];for(let i=1;i<2*MAX+5;i++)fac.push(fac.at(-1)*BigInt(i))
let sin=[],cos=[],sinHalfOverX=[];
for(let i=0;i<=MAX+1;i++){const sg=i%2?-1n:1n;sin.push(raw(sg,fac[2*i+1]));cos.push(raw(sg,fac[2*i]*(1n<<BigInt(2*i))));sinHalfOverX.push(raw(sg,fac[2*i+1]*(1n<<BigInt(2*i+1))))}
const zero=[0n,0n];
function inv(a){let r=[raw(1n)];for(let n=1;n<=MAX+1;n++){let z=zero;for(let k=1;k<=n;k++)z=add(z,mul(a[k],r[n-k]));r.push(neg(z));}return r;}
function prod(a,b){let r=[];for(let n=0;n<=MAX;n++){let z=zero;for(let k=0;k<=n;k++)z=add(z,mul(a[k],b[n-k]));r.push(z);}return r;}
const ics=inv(cos), A=prod(sinHalfOverX,ics),AA=prod(A,A);
const gp=prod(inv(sin).slice(1),ics);
const G=gp.map((a,j)=>div(a,BigInt(2*j+1)));
const gpp=gp.slice(1).map((a,j)=>sc(a,2*j+2));
const aapp=AA.slice(1).map((a,j)=>sc(a,(2*j+2)*(2*j+1)));
function ev(p,x){let v=zero;for(let j=p.length-1;j>=0;j--)v=add(mul(v,x),p[j]);return v;}
let min=raw(1n)[0], at=-1;
// all tails for G, G', G'' are < 2^-31 on 27/25; retain 25 coefficients.
// Bound from Cauchy |G'|<4 on |z|=2: G'' tail ≤ (8/x) Σ_{k≥25} k (x/2)^(2k),
// increasing in x; ≤ 8 Σ k(.54)^(2k) < 2^-31.
const eps=[0n,Q>>31n];
for(let j=0;j<1080;j++){
 let lo=raw(BigInt(j),1000n),hi=raw(BigInt(j+1),1000n),tl=mul(lo,lo),th=mul(hi,hi);
 let L=ev(aapp,tl)[0];
 let V=add(mul(hi,ev(G,th)),eps), W=add(ev(gp,th),eps), Z=add(mul(hi,ev(gpp,th)),eps);
 let U=div(sc(add(mul(W,W),mul(V,Z)),8),3n)[1];
 if(L-U<min){min=L-U;at=j}
}
return {lower:Number(min)/Number(Q),at,passed:min>raw(1n,250n)[1]};
})());