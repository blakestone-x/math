'use strict';
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a),fact=n=>{let x=1n;for(let i=2n;i<=n;i++)x*=i;return x};function prime(n){for(let i=2;i*i<=n;i++)if(n%i===0)return false;return n>=2}
let deriv=0,edge=0;
for(let d=1;d<=111;d+=2){const z=BigInt(d),r=(z-1n)/2n;let L=1n;for(let i=1n;i<=z;i++)L=L*i/gcd(L,i);let B=1n,h=0n,A=[0n,0n,0n,0n];for(let k=1;k<=d;k++){B=B*BigInt(d-k+1)/BigInt(k);h+=L/BigInt(d-k+1);for(const m of [2,3])A[m]+=(k%2?-1n:1n)*BigInt(m)*B**BigInt(m)*h}
 let D=2n;for(let j=0n;j<=z;j++)D*=2n*j-z;
 if(A[2]*D!==fact(z)*2n**(z+1n)*L)throw Error('square derivative');let den=fact(3n*r+2n)*fact(2n*r+2n)**2n*fact(2n*r+1n),num=(r%2n?1n:-1n)*fact(r)*fact(6n*r+4n)*fact(r+1n)**2n;
 if(A[3]*den!==num*L)throw Error('cube derivative');deriv+=2;}
for(let a=5;a<=17;a+=2)for(const P of [19,23,29,31,37]){let N=a*P-1,B=[1n];for(let k=1;k<=N;k++)B.push(B[k-1]*BigInt(N-k+1)/BigInt(k));for(let ell=(a-1)*P+1;ell<a*P;ell++)if(prime(ell)){const l=BigInt(ell),l2=l*l;for(const m of [2,3]){let h=0n;for(let k=0;k<=N;k++){let j=Math.floor(k/P),phase=Math.min(j,a-j-1)%2?-1n:1n;h+=phase*(k%P%2?-1n:1n)*B[k]**BigInt(m)}if(h%l!==0n||h%l2===0n)throw Error('actual row valuation');edge++}}}
console.log('exact harmonic derivative identities:',deriv);console.log('actual signed-row exact-one valuations:',edge);
