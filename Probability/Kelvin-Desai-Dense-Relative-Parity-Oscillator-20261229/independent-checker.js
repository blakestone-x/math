function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b];}return a;}
const lcm=(a,b)=>a/gcd(a,b)*b, abs=x=>x<0n?-x:x;
function binom(n,k){if(k<0||k>n)return 0n;k=Math.min(k,n-k);let r=1n;for(let j=1;j<=k;j++)r=r*BigInt(n-j+1)/BigInt(j);return r;}
let tests=0, terms=0, identity=0, bounds=0,max=0;
for(let n=4;n<=280;n++){let D=1n;for(let m=1;m<=n+2;m++)D=lcm(D,BigInt(m));for(let c=0;c<=Math.floor(n/20);c++){let k=n-c,b=n-2*c,N=BigInt(n),K=BigInt(k),C=BigInt(c),S=0n,T=0n;for(let j=0;j<=c;j++){let m=b+j,M=BigInt(m),A=K-M,W=binom(c,j)*binom(n-c,c-j)*((j&1)?-1n:1n);S+=W;let num=M*M*(M+1n)+2n*A*(A-1n)*M+2n*A*(M+K)*(M+1n),den=M*(M+1n)*(M+2n);
let V=D+K*K*(D/M)+2n*K*(K+1n)*(D/(M+1n))-(3n*K*K+6n*K+2n)*(D/(M+2n));
if(V*den!==num*D)throw Error('identity');identity++;T+=W*V;terms++;
}if(S<=0n)throw Error('sign');if(c<=Math.floor(n/32)){if(abs(T-D*S)*N>40n*(C+1n)*D*S)throw Error('bound');if(T<=0n)throw Error('osc sign');bounds++;}tests++;
}}
console.log({tests,terms,identity,bounds});