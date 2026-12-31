"use strict";
const ok=(x,m)=>{if(!x)throw Error(m)},gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a},lcm=(a,b)=>a/gcd(a,b)*b;
function fac(n){let F=[];for(let q=2;q<=n;q++)if(n%q===0){let e=0;while(n%q===0){n/=q;e++}F.push([q,e])}return F}
function digit(x,q,j){return Math.floor(x/q**j)%q}
let atoms=[];for(let m=2;m<=8;m++)for(let a=1;a<m;a++)atoms.push([m,a]);
let fam=0,points=0,relax=0;
function check(A){let L=A.reduce((v,[m])=>lcm(v,m),1),bad=new Map();
 for(let [m,a] of A){let choice=null;for(let [q,e] of fac(m))for(let j=0;j<e;j++)if(digit(a,q,j)!==0&&!choice)choice=[q,j,digit(a,q,j)];ok(choice,"nonzero digit witness");let [q,j,t]=choice,k=q+","+j;if(!bad.has(k))bad.set(k,new Set());bad.get(k).add(t)}
 let c=0,d=0,prodN=1,prodD=1;
 for(let [k,S] of bad){let q=+k.split(",")[0],t=S.size;prodN*=q-t;prodD*=q;ok((q-t)*2**t>=q,"digit inequality")}
 for(let x=0;x<L;x++){let u=A.every(([m,a])=>x%m!==a),v=[...bad].every(([k,S])=>{let [q,j]=k.split(",").map(Number);return !S.has(digit(x,q,j))});ok(!v||u,"relax containment");if(u)c++;if(v)d++;points++}
 ok(d*prodD===L*prodN,"CRT product");ok(c*2**A.length>=L,"noncover 2^-r");ok(d*2**A.length>=L,"relaxed bound");fam++;relax+=bad.size}
function visit(A,j){check(A);if(A.length===4)return;for(let i=j;i<atoms.length;i++)visit(A.concat([atoms[i]]),i+1)}visit([],0);
const qs=[3,5,17,257,65537,641,274177];let modulus=2n,phi=1n,fermat=0,exps=0;
function modpow(a,b,q){let x=1n;for(;b;b>>=1n){if(b&1n)x=x*a%q;a=a*a%q}return x}
for(let i=1;i<=qs.length;i++){let q=qs[i-1],Q=BigInt(q);ok(fac(q).length===1&&fac(q)[0][1]===1,"prime");ok(modpow(2n,2n**BigInt(i-1),Q)===Q-1n,"Fermat divisor");ok(modpow(2n,2n**BigInt(i),Q)===1n,"order");modulus*=Q;phi*=Q-1n;ok(modulus<6n*phi,"bounded M/phi");fermat++;
 for(let e=0;e<2**i;e++){let valid=true;for(let j=0;j<i;j++){if(modpow(2n,BigInt(e),BigInt(qs[j]))===BigInt(qs[j]-1))valid=false}ok(valid===(e===0),"exact dyadic surviving class");exps++}
}
let pairbounds=0;for(let P=1;P<=12;P++)for(let mask=0;mask<2**P;mask++){let S=[];for(let i=0;i<P;i++)if(mask>>i&1)S.push(i);for(let g=1;g<=P;g++)if(P%g===0){let c=0;for(let a of S)for(let b of S)if((a-b)%g===0)c++;ok(g*c<=P*S.length,"linear pair upper");pairbounds++}}
console.log({fam,points,relax,fermat,exps,pairbounds})
