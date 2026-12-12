'use strict';
const assert=(x)=>{if(!x)throw Error('failed')}, B=BigInt,gcd=(a,b)=>b?gcd(b,a%b):a;
const M=100001,spf=Array(M+1).fill(0),S=Array(M+1).fill(0),P=Array(M+1).fill(1);for(let i=2;i<=M;i++){if(!spf[i])for(let j=i;j<=M;j+=i)if(!spf[j])spf[j]=i;S[i]=S[i/spf[i]]+spf[i];P[i]=Math.max(P[i/spf[i]],spf[i])}
let norm=0,hits=0;for(let p=3;p<M;p+=2)if(spf[p]===p){let a=(p-1)/P[p-1],b=(p+1)/P[p+1],A=B(a),C=B(b),u=A*B(S[a])-1n,v=C*B(S[b])+1n,D=A*A+C*C,E=C*C*u+A*A*v,H=A*C*(u-v),U=D*B(p)+E,t2=S[p-1]**2+S[p+1]**2;assert(U*U-D*(A*C)**2n*B(t2)===-H*H);norm++;if(Math.floor(Math.sqrt(t2))**2===t2)hits++}
let split=0;for(let c=2;c<=24;c++)for(let t=1;t<=80;t++)for(let u=0;u<c*t;u++){let h2=(c*t)**2-u*u,h=Math.floor(Math.sqrt(h2));if(h*h===h2){let f=c*t-u;assert(h2%f===0&&h2/f-f===2*u&&h2/f+f===2*c*t);split++}}
let crt=0;for(let a=2;a<=50;a+=2)for(let b=2;b<=50;b+=2)if(gcd(a,b)===2){let l=a*b/2,x=1;while((x+1)%b)x+=a;for(let q of [5,7,11,13,17,19,23])if(a*b%q){let nr=0;for(let j=0;j<q;j++){let p=x+l*j,r=(p-1)/a,s=(p+1)/b;if(p*r*s%q===0)nr++}assert(nr===3);crt++}}
for(let e=0;e<=100;e++){let n=0;for(let a=0;a<=e;a++)for(let b=0;b<=e;b++)if(a+b===e)n++;assert(n===e+1&&Number(e%2===0)<=e+1)}
console.log('prime norm identities',norm,'square hits among these',hits,'split norm factorizations',split,'three-zero CRT periods',crt,'local exponent checks',101);
