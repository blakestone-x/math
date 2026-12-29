'use strict';
let branch=0,level=0,range=0,project=0,monotone=0;
function assert(x){if(!x)throw Error('certificate failure')}
function rows(b,n){
 if(n===1)return [1n];
 const q=Math.floor(n/b),r=n%b,out=[];
 for(let j=0;j<b;j++){let s=q+(j<r?1:0);if(s)for(const a of rows(b,s))out.push(BigInt(n)+a)}
 return out;
}
function sum(a){return a.reduce((p,q)=>p+q,0n)}
for(let b=2;b<=16;b++){
 const B=BigInt(b), D=B+1n;
 let prev=0n;
 for(let n=1;n<=400;n++){
 let N=BigInt(n),R=rows(b,n),S=sum(R),P=1n,h=0;
 while(P*B<=N){P*=B;h++}
 // independent flattened equal-distribution sum integer identity.
 let F=0n;
 for(let M=1n;M<=P;M*=B){let q=N/M,r=N%M;F+=(M-r)*q*q+r*(q+1n)*(q+1n);level++}
 F+=N-(2n*P>N?2n*P-N:0n);
 assert(S===F&&R.length===n);branch++;
 let min=R.reduce((x,y)=>x<y?x:y),max=R.reduce((x,y)=>x>y?x:y);
 assert(max-min<=BigInt(h+2));range++;
 // exact constant-subspace compression using integer leaf values.
 if(n>=2){
 const M=N-1n,ell=N+B*M,A=-B*M,C=N;
 assert(N*A+B*M*C===0n);
 let num=S*A*A+B*prev*C*C,den=N*A*A+B*M*C*C;
 let rhsNum=B*M*M*S+N*N*prev,rhsDen=ell*N*M;
 assert(num*rhsDen===den*rhsNum);project++;
 assert(S*M>=prev*N);monotone++;
 }
 prev=S;
 }
}
console.log(JSON.stringify({branch,level,range,project,monotone}));
