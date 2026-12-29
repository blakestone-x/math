'use strict';function assert(x){if(!x)throw Error("FAIL")}
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a), mod=(a,b)=>(a%b+b)%b;
function fac(n){let r=[];for(let p=2;p*p<=n;p++)if(n%p===0){r.push(p);while(n%p===0)n/=p}if(n>1)r.push(n);return r}
let checks=0,good=[],norms=0,cong=0,fullPow=0;
let seed=271828182;function rand(n){seed= (Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let m=1;m<=100;m++){let a=m*(m+1),d=2*m+1,P=fac(a),Q=fac(d);if(Q.some(q=>q%4!==1))continue;let strip=i=>{i=Math.abs(i);if(!i)return 0;for(let p of P)while(i%p===0)i/=p;return i};let E=new Set([d-1]),N=new Set();
for(let x=0;x<=80;x++)for(let y=0;y<=40;y++){let t=x*x-a*y*y,s=strip(t);if(s===1){E.add(mod(t,d));norms++}if(Q.includes(s))N.add(s)}
let G=new Set([1]),R=[1];for(let i=0;i<R.length;i++)for(let e of E){let b=mod(R[i]*e,d);if(!G.has(b)){G.add(b);R.push(b)}}let phi=0;for(let i=1;i<d;i++)if(gcd(i,d)===1)phi++;
if(G.size===phi&&N.size===Q.length)good.push(m);
let mul=(u,v)=>[mod(u[0]*v[0]+a*u[1]*v[1],d),mod(u[0]*v[1]+u[1]*v[0],d)],neg=v=>[v[0],mod(-v[1],d)];
for(let i=0;i<1000;i++){let u=[rand(d),rand(d)],v=i%2?neg(u):[rand(d),rand(d)];let A=[mod((m+1)*v[0]-m*u[0],d),mod((m+1)*v[1]-m*u[1],d)],C=mul([0,1],[mod(u[0]-v[0],d),mod(u[1]-v[1],d)]);assert((A[1]===0&&C[1]===0)===(u[0]===v[0]&&mod(u[1]+v[1],d)===0));cong++}
for(let q of Q){let f=q;while(d%(f*q)===0)f*=q;let sq=[];for(let s=0;s<f;s++)if(mod(s*s-a,f)===0)sq.push(s);assert(sq.length===2&&gcd(sq[0]-sq[1],f)===1);for(let i=0;i<1000;i++){let c=rand(f);if(gcd(c,f)!==1)continue;let U=rand(f),V=rand(f);while(gcd(V,f)!==1)V=rand(f);let X=mod(c*V,f),Y=mod(c*U,f);let delta=i%2?-1:1;
// u0=(U,V),v0=(X,Y), choose e+=(δc), e-=1; inverse through exhaustive unit scan.
let e=mod(delta*c,f),iv=1;while(mod(iv*e,f)!==1)iv++;let u=[mod(e*U,f),V],v=[mod(delta*X*iv,f),mod(delta*Y,f)];assert(u[0]===v[1]&&u[1]===v[0]);assert(mod(u[0]*v[0],f)===mod(delta*U*X,f));fullPow++}
}checks++}
console.log({checks,good,norms,cong,fullPow});
