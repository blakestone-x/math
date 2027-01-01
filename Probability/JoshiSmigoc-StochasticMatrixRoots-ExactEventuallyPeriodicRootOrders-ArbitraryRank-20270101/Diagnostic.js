// Exact integer and rational diagnostics; not substitutes for the proof.
"use strict";
let checks=0;function ck(x){if(!x)throw Error("check "+checks);checks++}
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t;}return a;}
function rat(a,b=1n){if(!b)throw Error("zero");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const add=(x,y)=>rat(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const mul=(x,y)=>rat(x[0]*y[0],x[1]*y[1]);
const eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
function conv(a,b,d){let c=Array.from({length:d},()=>rat(0n));for(let i=0;i<d;i++)for(let j=0;i+j<d;j++)c[i+j]=add(c[i+j],mul(a[i],b[j]));return c}
function binom(t,d){let a=[rat(1n)];for(let j=1;j<d;j++)a.push(mul(a[j-1],mul(add(t,rat(-BigInt(j-1))),rat(1n,BigInt(j)))));return a}
const one=d=>[rat(1n),...Array.from({length:d-1},()=>rat(0n))];
for(let d=1;d<=9;d++)for(let n=1;n<=12;n++){
 let a=binom(rat(1n,BigInt(n)),d),b=one(d);
 for(let j=0;j<n;j++)b=conv(a,b,d);
 for(let i=0;i<d;i++)ck(eq(b[i],rat(i<=1?1n:0n)));
 let inv=conv(a,binom(rat(-1n,BigInt(n)),d),d);
 for(let i=0;i<d;i++)ck(eq(inv[i],one(d)[i]));
}
function rankChain(d,n){let a=new Set;for(let i=0;i<d;i++)a.add(Math.min(i+n,d-1));return a.size}
let ranks=[];for(let n=0;n<=4;n++){ranks.push(rankChain(5,n));ck(ranks[n]===5-n)}
// Exact single-cycle root orders and residue/gcd core.
for(let d=1;d<=16;d++)for(let n=1;n<=64;n++){let found=false;for(let a=0;a<d;a++)if((a*n-1)%d===0)found=true;ck(found===(gcd(BigInt(d),BigInt(n))===1n))}
let downsets=0;
for(let d=1;d<=5;d++){
 let L=1;for(let i=2;i<=d;i++)L=L*i/Number(gcd(BigInt(L),BigInt(i)));
 let div=[];for(let a=1;a<=L;a++)if(L%a===0)div.push(a);
 for(let mask=0;mask<(1<<div.length);mask++){
  let D=div.filter((_,i)=>mask>>i&1);
  if(!D.every(a=>div.every(b=>a%b!==0||D.includes(b))))continue;
  downsets++;
  let sum=0;for(let r=0;r<L;r++)if(D.includes(Number(gcd(BigInt(r),BigInt(L)))))sum++;
  let phiSum=0;for(let a of D){let q=L/a;for(let b=1;b<=q;b++)if(gcd(BigInt(b),BigInt(q))===1n)phiSum++}
  ck(sum===phiSum);
  for(let n=1;n<=2*L;n++)if(D.includes(Number(gcd(BigInt(n),BigInt(L)))))for(let b=1;b<=n;b++)if(n%b===0)ck(D.includes(Number(gcd(BigInt(b),BigInt(L)))));
 }
}
// Exact rational stochastic projector compression, including transient state.
const M=x=>x.map(row=>row.map(([a,b=1])=>rat(BigInt(a),BigInt(b))));
function mm(a,b){return a.map(row=>b[0].map((_,j)=>row.reduce((s,x,i)=>add(s,mul(x,b[i][j])),rat(0n))))}
function me(a,b){return a.length===b.length&&a.every((row,i)=>row.length===b[i].length&&row.every((x,j)=>eq(x,b[i][j])))}
const I=M([[[1],[0]],[[0],[1]]]);
const U=M([[[1],[0]],[[1],[0]],[[0],[1]],[[0],[1]],[[1,3],[2,3]]]);
const V=M([[[1,2],[1,2],[0],[0],[0]],[[0],[0],[1,3],[2,3],[0]]]);
const B=M([[[1,3],[2,3]],[[2,3],[1,3]]]),A=mm(mm(B,B),B);
const E=mm(U,V),P=mm(mm(U,A),V),R=mm(mm(U,B),V);
ck(me(mm(V,U),I));ck(me(mm(E,E),E));ck(me(mm(mm(E,P),E),P));ck(me(mm(mm(R,R),R),P));ck(me(mm(mm(V,P),U),A));
for(const T of [U,V,E,P,R,A,B])for(const row of T){ck(row.every(x=>x[0]>=0n));ck(eq(row.reduce(add,rat(0n)),rat(1n)))}
// Semisimple-zero finite order fixture: 1/8 <= (2/3)^n.
for(let n=1n;n<=20n;n++)ck((3n**n<=8n*2n**n)===(n<=5n));
console.log(JSON.stringify({status:"PASS",checks,chain_ranks:ranks,divisor_downsets:downsets},null,2));
