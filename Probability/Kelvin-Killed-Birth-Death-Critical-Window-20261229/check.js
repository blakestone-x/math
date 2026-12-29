
function gcd(a,b){a=a<0n?-a:a; b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a;}
function q(a,b=1){a=BigInt(a);b=BigInt(b);let g=gcd(a,b);if(b<0n)g=-g;return [a/g,b/g]}
function ad(a,b){return q(a[0]*b[1]+a[1]*b[0],a[1]*b[1])}
function ng(a){return [-a[0],a[1]]}
function su(a,b){return ad(a,ng(b))}
function mu(a,b){return q(a[0]*b[0],a[1]*b[1])}
function di(a,b){return q(a[0]*b[1],a[1]*b[0])}
function sq(a){return mu(a,a)}
function abs(a){return [a[0]<0n?-a[0]:a[0],a[1]]}
function le(a,b){return a[0]*b[1]<=b[0]*a[1]}
const f=n=>BigInt(n*n-n+1);let checks=0,maxL=0,maxM=0,maxPA=0,maxQD=0;
for(const N of [10,20,50,100,250,500,1000,2000])for(let i=2;i<N;i++){
 let e=q(1,N),z=q(i,N),twoz=ad(q(2),z),ee=sq(e),zs=sq(z);
 function pg(n){let a=q(f(n)),g=q(f(n+1)),h=mu(mu(e,q(n+1)),a),l=ad(a,mu(e,q(n,n+1))),D=ad(mu(a,g),mu(l,ad(g,h)));return [di(mu(a,g),D),di(mu(h,l),D)]}
 let pa=pg(i)[0],qd=pg(i-1)[1],pa0=di(q(1),twoz),pa1=di(q(1),sq(twoz)),qd0=di(z,twoz),qd1=di(q(-4),sq(twoz));
 let denom=ad(ee,di(e,q(i*i)));
 let erPA=di(abs(su(pa,ad(pa0,mu(e,pa1)))),denom),erQD=di(abs(su(qd,ad(qd0,mu(e,qd1)))),denom);
 if(!le(erPA,q(4))||!le(erQD,q(4)))throw Error("block "+N+","+i);
 checks+=2;maxPA=Math.max(maxPA,Number(erPA[0])/Number(erPA[1])); maxQD=Math.max(maxQD,Number(erQD[0])/Number(erQD[1]));
 let actualL=mu(mu(ee,ad(q(100n*f(i)),q(i,i+1))),pa),L0=di(mu(q(100),zs),twoz),L1=di(mu(q(-200),z),sq(twoz));
 let actualM=ad(z,mu(mu(ee,q(f(i))),qd)),M0=ad(z,di(mu(z,zs),twoz)),M1=di(mu(ng(zs),ad(z,q(6))),sq(twoz));
 let erL=di(abs(su(actualL,ad(L0,mu(e,L1)))),ee),erM=di(abs(su(actualM,ad(M0,mu(e,M1)))),ee);
 if(!le(erL,q(1000))||!le(erM,q(20))) throw Error("scaled rate "+N+","+i);
 maxL=Math.max(maxL,Number(erL[0])/Number(erL[1]));maxM=Math.max(maxM,Number(erM[0])/Number(erM[1]));checks+=2;
}
console.log({checks,maxL,maxM,maxPA,maxQD});


