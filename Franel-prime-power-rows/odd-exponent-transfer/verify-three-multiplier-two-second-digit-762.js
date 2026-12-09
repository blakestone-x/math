"use strict";
function mod(x,m){return (x%m+m)%m}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}
function compute(q,z=1,J=3,first=1){
 const pw=Array.from({length:4*q+55},(_,i)=>3n**BigInt(i));
 const prec=3*q+4,M=pw[prec],V=pw[prec+q+10],S=pw[3*q-1],P=3**q,U=P/3;
 const li=[null];
 function unitInv(d){return inv(BigInt(d),V);}
 for(let j=1;j<=prec+q+10;j++){let n=j,v=0;while(n%3===0){n/=3;v++}li[j]=[v,pw[v],inv(BigInt(n),M)]}
 function log(y,v0){let s=0n,yp=1n;for(let j=1;j<li.length&&j*v0<prec+q+10;j++){const [v,d,c]=li[j];yp=yp*y%V;if(j*v0-v>=prec)continue;s+=BigInt(j%2?1:-1)*(yp/d%M)*c;}return mod(s,M);}
 function pow(x,e){let y=1n;while(e){if(e%2)y=y*x%M;x=x*x%M;e=Math.floor(e/2);}return y;}
 const logR=BigInt(2*(P-U))*log(V-3n,1), R=pow(2n,2*(P-U));
 function calc(n,Pf,offset){
  let C=Pf,L=mod(offset,M),s=Array(J).fill(0n);
  for(let k=0;k<3**n;k++){
   if(k){
    let d=k,v=n;while(d%3===0){d/=3;v--}
    let y=mod(-2n*pw[v]*unitInv(d),V);
    C=C*(1n+y)%M;L=mod(L+log(y,v),M);
   }
   let t=1n;if(k%2)t=-t;if(first)t=t*L%M;for(let j=0;j<J;j++){s[j]=(s[j]+t)%M;t=t*L%M;}
  }return s;
 }
 const x=calc(q,1n,0n), y=calc(q-1,R,logR);
 return x.map((v,j)=>{const N=mod(v-y[j],M),fac=[1n,1n,2n,6n,24n,120n,720n,5040n][j+first],g=j+first>=6?9n:(j+first>=3?3n:1n);if(N%(S*g))throw Error("scale");return Number(mod(N/(S*g)*inv(fac/g,M),27n));});
}


for(const q of [3,4,5,6,7,8]){const r=compute(q,0,8,0);const target=q===3?[0,19,12,21,17,21,0,18]:[0,19,21,21,8,21,0,18];if(r.join()!=target.join())throw Error("unexpected raw polynomial");console.log(JSON.stringify({q,r}));}
