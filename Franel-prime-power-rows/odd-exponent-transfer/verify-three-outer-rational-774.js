"use strict";
const pow=e=>3n**BigInt(e), mod=(a,M)=>(a%M+M)%M;
function ck(x,m){if(!x)throw Error(m);}
function valuation(a){let v=0;while(a&&a%3n===0n){a/=3n;v++;}return v;}
function inv(a,m){let b=m,u=1n,v=0n;a=mod(a,m);while(b){const q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v];}ck(a===1n,"nonunit");return mod(u,m);}
const M=pow(15),extra=pow(20);
function log(x){const y=mod(x-1n,extra);ck(y%3n===0n,"not principal");let s=0n,n=y;
 for(let j=1;j<=30;j++){const J=BigInt(j),g=pow(valuation(J));ck(n%g===0n,"division");s=mod(s+(j%2?1n:-1n)*(n/g)*inv(J/g,M),M);n=n*y%extra;}return s;
}
function signedRow(a,P){let x=1n,out=[x];
 for(let k=1;k<P;k++){x=x*BigInt(a*P-k)/BigInt(k);out.push(k%2?-x:x);}return out;
}
for(const [a,l,F] of [[4,5,6],[5,13,6],[7,19,3],[8,11,3]])for(let q=1;q<=2;q++){
 const P=3**q,U=P/3,S=pow(3*q-1),R=1n<<BigInt(a*(P-U)),A=signedRow(a,P),B=signedRow(a,U).map(x=>x*R);
 if(q===1){
  const [,b,c]=A,L=BigInt(l);
  ck(c%L===0n&&c%(L*L)!==0n&&b%L!==0n&&R%L!==0n,"prime isolation");
  ck(1n-b+c<R&&-b>=11n&&R>=256n,"real bounds");
 }
 let F1=0n;for(const [sign,L] of [[1n,A],[-1n,B]])for(let k=0;k<L.length;k++)F1+=sign*(k%2?-1n:1n)*L[k];
 ck(F1%S===0n,"evaluation scale");
 const ev=Number(mod(F1/S,9n));if(q===2)ck(ev===F,"q2 evaluation");
 const AA=A.map(log),BB=B.map(log);let f=1n;const coefficients=[];
 for(let j=1;j<=12;j++){
  f*=BigInt(j);let ss=0n;for(const [sign,L] of [[1n,AA],[-1n,BB]])for(let k=0;k<L.length;k++)ss+=sign*(k%2?-1n:1n)*(L[k]**BigInt(j)%M);
  ss=mod(ss,M);const g=pow(valuation(f));ck(ss%(S*g)===0n,"coefficient scale");
  coefficients.push(Number(mod(ss/(S*g)*inv(f/g,3n),3n)));
 }
 ck(coefficients.join()===(q===1?[1,2,0,0,0,0,0,0,0,0,0,0]:[1,0,0,2,0,0,0,0,0,0,0,0]).join(),"leading polynomial");
 console.log(JSON.stringify({a,q,mod3:coefficients,f1mod9:ev,prime:q===1?l:null}));
}
