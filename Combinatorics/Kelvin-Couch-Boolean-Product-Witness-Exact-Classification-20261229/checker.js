"use strict";
function two(a){let v=1;while(a%(2*v)===0)v*=2;return v;}
function scale(i,t,Q){if(i===1)return t*Q;let l=Math.floor(i/2);return t<=l?scale(l,t,Q/2):Q/2+scale(i-l,t-l,Q/2);}
function assert(c,s){if(!c)throw Error(JSON.stringify(s))}
let cases=0,products=0,factorchecks=0,classes=[0,0,0],summary=[];
for(let n=0;n<=20;n++){let h=Math.floor(n/2),kap=n%2?2:1,K=2**h,M=kap*K,N=kap*K*K,count=0;
for(let k=1;k<=K;k++){let i=2*kap*k,T=k===K?kap*K:i-1,P=new Map();
function put(t,j){if(t<0||t>T||(!t&&k===1))return;assert(!P.has(t),{n,k,t,j,old:P.get(t)});P.set(t,j);}
let d=two(k),o=k/d;for(let a=0;a<2*kap*d;a++)put(o*a,0);
if(k>1){d=two(k-1);o=(k-1)/d;for(let a=1;a<d;a++)put(o*a,-1);}
if(k<K){d=two(k+1);o=(k+1)/d;for(let a=1;a<d-(o===1?1:0);a++)put(i-o*a,1);}
for(let t=0;t<=T;t++){let m=kap*k*(k-1)+t;if(m===0)continue;cases++;
let L=M*(2*k-1)+scale(i,t,2*M),D=L*L-4*N*m;assert(Number.isSafeInteger(D)&&D>=0,{n,k,t,D});
let z=Math.floor(Math.sqrt(D));while((z+1)*(z+1)<=D)z++;while(z*z>D)z--;let yes=z*z===D&&(L+z)%2===0&&(L+z)/2<=N&&(L-z)/2>0;
assert(yes===P.has(t),{n,k,t,m,L,D,yes,pred:P.has(t)});
if(yes){let u=(L+z)/2,v=(L-z)/2,j=P.get(t),a=M*(k+j);assert(a===u||a===v,{n,k,t,j,u,v});assert(u*v===N*m,{n,k,t,u,v});factorchecks++;count++;classes[j+1]++;}
}
}
assert(count===((kap+1)*h+kap-1)*K-h+1,{n,count});products+=count;summary.push(count);
}
console.log(JSON.stringify({cases,products,factorchecks,classes,summary}));
