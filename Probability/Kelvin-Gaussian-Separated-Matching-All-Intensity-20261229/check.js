// Run with node gaussian_matching_checks.js. Exact BigInt/rational checks.
'use strict';
let candidates=0, admissible=0;
function perms(a){if(a.length===0)return [[]];return a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[x,...p]));}
for(let n=2;n<=5;n++){
 let es=[]; for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);
 let ps=perms([...Array(n).keys()]);
 for(let mask=0;mask<2**es.length;mask++){
  let edges=es.filter((_,i)=>mask&(1<<i)), T=edges.length,C=0;
  for(let i=0;i<T;i++)for(let j=i+1;j<T;j++)if(edges[i].some(x=>edges[j].includes(x)))C++;
  for(let p of ps){
   candidates++; let valid=true,swaps=0,V=0,M=0;
   for(let [a,b] of es){
    let e=edges.some(([c,d])=>a===c&&b===d);
    if(p[a]===b&&p[b]===a){if(!e){valid=false;break;}swaps++;}
    if(e&&p[a]===a&&p[b]===b){valid=false;break;}
   }
   if(!valid)continue;
   for(let i=0;i<n;i++)if(p[i]!==i){M++;if(p[p[i]]!==i)V++;}
   if(Math.abs(M-2*T)>4*C+3*V||T-swaps>2*C+V)throw Error('deterministic inequality');
   admissible++;
  }
 }
}
let traceChecks=0;
for(let n=2;n<=7;n++)for(let trial=0;trial<100;trial++){
 let W=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0n:BigInt(((Math.min(i,j)+1)*13+(Math.max(i,j)+1)*19+trial*17)%11)));
 let r=W.map(a=>a.reduce((v,u)=>v+u,0n));let X=W;
 for(let k=2;k<=9;k++){
  X=X.map(row=>r.map((_,j)=>row.reduce((s,a,l)=>s+a*W[l][j],0n)));
  let tr=X.reduce((s,row,i)=>s+row[i],0n);
  if(tr>r.reduce((s,v)=>s+v**BigInt(k),0n))throw Error('trace inequality');
  traceChecks++;
 }
}
const scale=10n**18n,a=59n,b=250n;
let upper=0n;
const cd=(a,b)=>(a+b-1n)/b;
for(let x=-3;x<=3;x++)for(let y=-3;y<=3;y++)if(x||y){
 let k=BigInt(x*x+y*y),num=a**k,den=b**k+num;
 upper+=cd(num*scale,den);
}
let tailNum=4n*a**16n*b**9n*(b**3n-a**3n+2n*a*b*b);
let tailDen=b**16n*(b**9n-a**9n)*(b**3n-a**3n);
upper+=cd(tailNum*scale,tailDen);
let z=31250n,w=21609n,d=w**8n*40320n,num=0n,f=1n;
for(let i=0;i<=8;i++){if(i>0)f*=BigInt(i);num+=z**BigInt(i)*w**BigInt(8-i)*(40320n/f);}
if(!(num*59n>d*250n&&upper<scale))throw Error('rational sigma certificate');
console.log({candidates,admissible,traceChecks,expLowerPass:true,upper:upper.toString(),scale:scale.toString(),upperPass:true});
