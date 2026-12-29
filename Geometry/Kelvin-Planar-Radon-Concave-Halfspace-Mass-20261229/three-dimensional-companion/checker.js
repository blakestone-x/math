// Exact BigInt rational diagnostics; Node.js, no dependencies.
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a<0n?-a:a};
const r=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]},add=(a,b)=>r(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),mul=(a,b)=>r(a[0]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),pow=(a,n)=>r(a[0]**BigInt(n),a[1]**BigInt(n)),str=a=>a.map(String).join("/");
function bin(n,k){let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z}
function assert(c,m){if(!c)throw Error(m)}
function a(N,k){if(k===0||k===N)return r(0);let l=N-k;return r(BigInt(k*(k+1)*l*(l+1)),BigInt((N+1)*(N+2)*(N+3))*bin(N,k));}
let counts={aDiff:0,poly:0,elevation:0,boundaryPoly:0,rootSigns:0,lower:0};
for(let N=6;N<=200;N++){for(let j=2;j<=Math.floor(N/2);j++){let h=N-j,k=BigInt(j),l=BigInt(h),x=k-2n,s=l-k;
let num=(k-1n)*(l+1n)**2n*(l+2n)+(l-1n)*(k+1n)**2n*(k+2n)-2n*k*l*(k+1n)*(l+1n);
let pol=2n*x**3n+12n*x*x+3n*x*x*s+x*x*s*s+18n*x+12n*x*s+3n*x*s*s+x*s**3n+s*((s-1n)**2n+8n);
assert(num===pol&&num>0n,`poly ${N},${j}`);counts.poly++;
let aj=a(N,j),d=sub(add(a(N,j-1),a(N,j+1)),mul(r(2),aj));assert(d[0]>0n,`diff ${N},${j}`);counts.aDiff++;
assert(str(d)===str(mul(aj,r(num,k*l*(k+1n)*(l+1n)))),`ratio ${N},${j}`);}
let n=N+1,B=k=>add(mul(r(n-k),a(N,k)),mul(r(k),a(N,k-1))),dA=k=>sub(add(a(N,k-1),a(N,k+1)),mul(r(2),a(N,k)));
for(let k=3;k<=n-3;k++){let lhs=sub(add(B(k-1),B(k+1)),mul(r(2),B(k))),rhs=add(mul(r(n-k-1),dA(k)),mul(r(k-1),dA(k-1)));assert(str(lhs)===str(rhs)&&lhs[0]>0n,"elevation");counts.elevation++;}
if(n>=10){let z=BigInt(n-10),D=sub(add(B(1),B(3)),mul(r(2),B(2))),p=2n*z**4n+36n*z**3n+222n*z*z+484n*z+48n;assert(str(mul(D,r(BigInt(n*(n+1)*(n+2)*(n-1)*(n-2)))))===str(r(p))&&D[0]>0n,"boundary");counts.boundaryPoly++;}
}
const P=(n,x)=>{let A=(n-5)*(n-2),B=2*(2*n-7)*(n-3),C=3*(n-3)*(n-4);return add(add(sub(r(A),mul(r(B),x)),mul(r(C),pow(x,2))),mul(pow(x,n-5),add(sub(r(C),mul(r(B),x)),mul(r(A),pow(x,2)))))};
for(let n=7;n<=9;n++){let N=n-1,b=add(add(mul(r(n-5),a(N,1)),mul(r(-(2*n-7)),a(N,2))),mul(r(n-3),a(N,3)));
let dc=mul(r(2),add(add(r(1,bin(n,1)),r(1,bin(n,3))),r(-2,bin(n,2))));
let maxlam=r(7*10000*10000,5*1539*1539),lower=add(dc,mul(r(1,6),mul(maxlam,b)));
assert(P(n,r(19,81))[0]>0n&&P(n,r(1,3))[0]<0n,"root");counts.rootSigns+=2;
assert(b[0]<0n&&lower[0]>0n,"lower");counts.lower++;
console.log({n,b:str(b),dc:str(dc),lower:str(lower)})}
console.log(counts);
