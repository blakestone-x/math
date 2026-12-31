
'use strict';
// Exact finite diagnostics for Li–Zhang coefficient criteria and marked prime law.
// No matrix equation simulation; all assertions are integer arithmetic.
const check=(x,msg)=>{if(!x)throw Error(msg)};
function gcd(a,b){while(b){let t=a%b;a=b;b=t}return a}
function isSquare(p,x){x=((x%p)+p)%p;for(let i=1;i<p;i++)if(i*i%p===x)return true;return false}
const choose2=l=>l*(l-1)/2;
let residueTuples=0,residueCases=0;
for(let [p,r,l] of [[3,1,3],[3,1,4],[3,2,3],[3,2,4],[3,3,3],[3,3,4],[5,1,3],[5,1,5],[5,2,3],[5,2,4],[7,1,5],[7,2,3],[11,1,4]]){
 let m=p**r,A=0,E=0,tot=0,a=Array(l);
 function rec(i){if(i<l){for(let v=0;v<m;v++){a[i]=v;rec(i+1)}return}
 tot++;let u=a.filter(x=>x%p!==0);if(u.length>=2)A++;
 if(u.length===2&&a.filter(x=>x%p===0).every(x=>x===0)&&!isSquare(p,-u[0]*u[1]))E++;
 }rec(0);
 check(A===(m/p)**l*(p**l-1-l*(p-1)),'odd A count');
 check(E===choose2(l)*(m-m/p)**2/2,'odd E count');
 residueTuples+=tot;residueCases++;
}
for(let l=3;l<=8;l++){let a=0,tot=0;for(let i=0;i<4**l;i++){let x=i,o=0,non=0;for(let j=0;j<l;j++){let v=x%4;x=x>>2;o+=v%2;non+=v!==0?1:0}if(o>=2&&non>=3)a++;tot++;}
check(a===4**l-(l+1)*2**l-4*choose2(l),'two-adic count');residueTuples+=tot;residueCases++;}
let total=0,eligible=0,rareChecks=0,maxChecks=0;
const primes=H=>Array.from({length:H-1},(_,i)=>i+2).filter(x=>{for(let d=2;d*d<=x;d++)if(x%d===0)return false;return true});
function AB(a){return a.filter(x=>x%4!==0).length>=3&&a.every((_,i)=>a.reduce((g,x,j)=>i===j?g:gcd(g,x),0)===1)}
function marks(a,ps){let o={};for(let p of ps){if(p===2)continue;let u=a.filter(x=>x%p!==0);if(u.length!==2||isSquare(p,-u[0]*u[1]))continue;
let e=Infinity;for(let x of a){let k=0;while(x%p===0){x/=p;k++}if(k)e=Math.min(e,k)}o[p]=e;
}return o}
function M(e){let n=Math.max(3,Math.ceil((2*e*e+e)/2));return n%2?n:n+1;}
for(let [l,Hmax] of [[3,80],[4,24],[5,12]]){
 let ps=primes(Hmax),m=Array(Hmax+1).fill(0),counts=Array(Hmax+1).fill(0);
 let eCounts=Array.from({length:6},()=>Array(Hmax+1).fill(0)),e3Counts=Array.from({length:6},()=>Array(Hmax+1).fill(0)),a=Array(l);
 function rec(i,h){if(i<l){for(let v=1;v<=Hmax;v++){a[i]=v;rec(i+1,Math.max(h,v))}return}
 total++;const good=AB(a);let local=(a.filter(x=>x%2!==0).length>=2&&a.filter(x=>x%4!==0).length>=3&&ps.every(p=>a.filter(x=>x%p!==0).length>=2));
 check(good===local,'AB independent');if(!good)return;
 eligible++;counts[h]++;let E=marks(a,ps),e=Math.max(1,...Object.values(E));m[h]=Math.max(m[h],e);
 for(let r=2;r<=5;r++){if(e>=r)eCounts[r][h]++;if((E[3]||0)>=r)e3Counts[r][h]++;}
 }rec(0,0);
 for(let H=1;H<=Hmax;H++){
 m[H]=Math.max(m[H],m[H-1]);counts[H]+=counts[H-1];
 let j=0;while(3**(j+1)<=H)j++;
 check(m[H]===Math.max(1,j),'box max exponent');check(M(m[H])===2*Math.ceil((2*m[H]**2+m[H]-2)/4)+1,'M exact');maxChecks++;
 for(let r=2;r<=5;r++){eCounts[r][H]+=eCounts[r][H-1];e3Counts[r][H]+=e3Counts[r][H-1];if(5**r>H)check(eCounts[r][H]===e3Counts[r][H],'only p3 rare');}
 }
 for(let H of [Math.floor(Hmax/2),Hmax])for(let r=2;r<=5;r++){
 let step=3**r,K=Math.floor(H/step),c=0,aa=Array(l);
 function small(j){if(j<l){for(let v=1;v<=K;v++){aa[j]=step*v;small(j+1)}return}if(AB(aa))c++}
 for(let u=1;u<=H;u++)if(u%3)for(let v=1;v<=H;v++)if(u%3===v%3){aa[0]=u;aa[1]=v;small(2)}
 check(choose2(l)*c===e3Counts[r][H],'scaled rare p3 count');rareChecks++;
 }
 console.log({l,Hmax,eligible:counts[Hmax],maxExponent:m[Hmax],rareR2:eCounts[2][Hmax],rareR3:eCounts[3][Hmax]});
}
console.log({residueCases,residueTuples,total,eligible,rareChecks,maxChecks,status:'PASS'});

