const assert=require('node:assert/strict');
const G=1000000000n,B=20000n,N=1000n,L=5200n,scale=B*N;
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b,abs=a=>a<0n?-a:a,floor=(a,b)=>a>=0n?a/b:(a-b+1n)/b;
let sum=0n,V=0n,last=0n;
for(let a=0n;a<L;a++){
 let b=a+1n;
 const sh=max(0n,2n*b-B/2n), sl=max(0n,(2n*a-B/2n)*N-B);
 const A=(B+2n*a-8n*sh)*N-5n*B, J=b*N-2n*sl;
 const good=q=>2n*A*q*scale*G-8n*q*q*scale*scale>=3n*J*J*G*G;
 let lo=0n,hi=G/4n;
 if(!good(hi))hi=(J*G+2n*scale-1n)/(2n*scale);
 else {while(hi-lo>1n){let m=(lo+hi)/2n;if(good(m))hi=m;else lo=m;}assert(good(hi));}
 let u=((2n*B-5n*b-2n*sh)*G-2n*B*hi)*(B-a),v=2n*G*(B-2n*a)**2n;
 assert(u>0n);
 let d=u-v,M=min(u,v),l=floor(G*(2n*M*M*d-d*d*v),2n*M*M*v);
 let f=a<B/5n?max(l,0n):min(l,0n);
 sum+=f;V+=abs(f-last);last=f;
}
assert(sum>0n&&N*sum>B*(V-last));assert.deepEqual([sum,V,last],[17147111802n,253183194n,-178745444n]);
let count=0,F=10n**6n;
for(let n=4n;n<N;n+=2n){let score=10n**20n,K=13n*n/50n;for(let j=0n;j<K;j++){
 let s=max(0n,2n*j-n/2n-1n),t=j-2n*s;
 let q=0n;
 if(t>=2n){let lo=0n,hi=t*F/2n;
 let good=q=>2n*(n+2n*j-8n*s-5n)*q*F-8n*q*q>=3n*t*(t-1n)*F*F;
 if(!good(hi))hi+=1n;else {while(hi-lo>1n){let m=(lo+hi)/2n;if(good(m))hi=m;else lo=m;}assert(good(hi));}q=hi;}
 let num=((2n*n-5n*j-2n*s)*F-2n*q)*(n-j),den=2n*F*(n-2n*j)*(n-2n*j-1n);
 assert(num>0n&&den>0n);score=score*num/den;
 if(j>=n/5n+1n){count++;assert(score>=10n**20n);}
}}
assert.equal(count,14434);console.log('14434 finite ranks and 5200 bins pass');
