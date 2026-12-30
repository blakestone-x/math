'use strict';
const assert=(b,m)=>{if(!b)throw Error(m)};
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a<0n?-a:a};
const q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);let g=gcd(a,b);if(b<0n)g=-g;return[a/g,b/g]};
const add=(x,y)=>q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const mul=(x,y)=>q(x[0]*y[0],x[1]*y[1]);
const neg=x=>[-x[0],x[1]];
const div=(x,y)=>q(x[0]*y[1],x[1]*y[0]);
const pw=(a,b)=>BigInt(a)**BigInt(b);
function prime(n){if(n<2)return false;for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true}
function divisors(n){return Array.from({length:n},(_,i)=>i+1).filter(i=>n%i===0)}
function gnum(a,b){while(b)[a,b]=[b,a%b];return a;}
function polydiv(a,e){ // exact division by (1-2T^e), constant-first
 let b=Array(a.length-e).fill(0n);
 for(let j=0;j<b.length;j++)b[j]=a[j]+(j>=e?2n*b[j-e]:0n);
 for(let j=b.length;j<a.length;j++)assert(a[j]===-(j>=e&&j-e<b.length?2n*b[j-e]:0n),'division');
 return b;
}
function probe(A,D,p,d){
 let l=4*D+1;while(!prime(l))l++;
 let f=d*l,T=pw(p,f),N=1n,M=0;
 for(const [a,n] of A){let g=gnum(a,d),e=a*n/g;N*=pw(2n*pw(T,e)-1n,g);M+=a*n;}
 let den=pw(T,2*M);assert(N%BigInt(p)!==0n,'reduced');let m=0,den0=den;while(den0>1n){den0/=BigInt(p);m++}assert(m%(2*f)===0,'valuation');M=m/(2*f);
 // decode signed balanced digits, even base ties never occur
 let cs=[];
 for(let j=0;j<=M;j++){let r=N%T;if(r<0n)r+=T;if(2n*r>T)r-=T;assert(2n*(r<0n?-r:r)<T,'digit tie');cs.push(r);N=(N-r)/T;}
 assert(N===0n,'carry');let sign=cs[0];assert(sign===1n||sign===-1n,'constant');cs=cs.map(x=>x*sign);
 let es=[];
 while(cs.length>1){let e=1;while(cs[e]===0n)e++;assert(e<cs.length&&cs[e]<0n&&cs[e]%2n===0n,'least coefficient');let c=Number(-cs[e]/2n);for(let i=0;i<c;i++){es.push(e);cs=polydiv(cs,e);}}
 assert(cs[0]===1n,'unit remainder');return es
}
function reconstruct(A,D,p){
 const t=Math.max(2,D*D),J=[null],S=[null],K=[null];
 for(let d=1;d<=D;d++){
   let val=q(1n,pw(d,t-1));for(let e of divisors(d))if(e<d)val=add(val,neg(J[e]));assert(val[0]!==0n,'Jordan');J[d]=val;
   let es=probe(A,D,p,d);let moment=es.reduce((s,e)=>s+pw(e,t),0n);K[d]=moment;
   let r=q(moment);for(let e of divisors(d))if(e<d)r=add(r,neg(mul(J[e],S[e])));S[d]=div(r,J[d]);assert(S[d][1]===1n&&S[d][0]>=0n,'moment integral');
 }
 const exact=Array(D+1).fill(0n),out=[];
 for(let a=D;a>=1;a--){let v=S[a][0];for(let b=2*a;b<=D;b+=a)v-=exact[b];exact[a]=v;assert(v>=0n,'upper invert');for(let m=D;m>=1;m--){let pow=pw(m,t),c=v/pow;v%=pow;if(c>0n){assert(m%a===0,'n integral');for(let j=0;j<Number(c);j++)out.push([a,m/a]);}}assert(v===0n,'decode end')}
 const norm=x=>JSON.stringify(x.sort((a,b)=>a[0]-b[0]||a[1]-b[1]));
 assert(norm(out)===norm(A.slice()),'quotient mismatch');return D;
}
function fixtures(D){
 let b=[];for(let a=1;a<=D;a++)for(let n=1;a*n*n<=D;n++)b.push([a,n]);
 let out=[];function go(i,rem,A){out.push(A.slice());for(let j=i;j<b.length;j++){let [a,n]=b[j],w=a*n*n;if(w<=rem){A.push(b[j]);go(j,rem-w,A);A.pop()}}}go(0,D,[]);return out
}
let count=0,probes=0;
for(let D=1;D<=8;D++)for(let p of [2,3,5])for(let A of fixtures(D)){count++;probes+=reconstruct(A,D,p)}
console.log(JSON.stringify({fixtures:count,scalarProbabilityProbes:probes,status:'PASS'}));
