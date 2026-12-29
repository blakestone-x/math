function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function B(n,k){if(k<0||k>n)return 0n;let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
function R(A,t){let n=0n,d=1n;for(let j=1;j<=Math.floor(A/2);j++){let c=B(t,A-2*j);if(!c)continue;n=n*BigInt(j)+c*d;d*=BigInt(j);let g=gcd(n,d);n/=g;d/=g;}return [n,d]}
function fac(n){let a=[];for(let p=2n;p*p<=n;p+=p===2n?1n:2n)if(n%p===0n){a.push(p);while(n%p===0n)n/=p}if(n>1n)a.push(n);return a}
function prime(k){let f=fac(BigInt(k));return f.length===1&&f[0]===BigInt(k)}
function F(A,k,t){k=BigInt(k);t=BigInt(t);let N=2n*k+t,P=1n,Q=t;for(let j=1;j<A;j++){let Z=t*Q-BigInt(j)*(N-BigInt(j)+1n)*P;P=Q;Q=Z;}return Q}
let small=0,large=0,zeros=[],maxP=0n,maxR=0n,rows=[];
for(let A=9;A<=30;A++){let s=0,l=0;for(let k=A;k<=12*(A-1);k++)if(prime(k))for(let t=9;t*t<=4*(A-1)*(2*k+t);t++){s++;small++;if(F(A,k,t)===0n)zeros.push([A,k,t])}for(let t=9;t<A;t++){let [n]=R(A,t);if(n>maxR)maxR=n;for(let k of fac(n))if(k>BigInt(12*(A-1))){l++;large++;if(k>maxP)maxP=k;if(F(A,k,t)===0n)zeros.push([A,k.toString(),t])}}rows.push([A,s,l])}
console.log({small,large,zeros,rows,maxP:maxP.toString(),maxR:maxR.toString()});
