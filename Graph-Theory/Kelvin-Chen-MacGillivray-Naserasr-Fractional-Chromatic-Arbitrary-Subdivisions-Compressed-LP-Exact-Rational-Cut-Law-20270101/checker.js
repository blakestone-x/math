"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
const Q=(a,b=1n)=>{if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]};
const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]);
const sub=(a,b)=>add(a,[-b[0],b[1]]);
const div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
const cmp=(a,b)=>{let x=a[0]*b[1]-b[0]*a[1];return x<0n?-1:x>0n?1:0};
const eq=(a,b)=>cmp(a,b)===0;
function check(x,msg){if(!x)throw Error(msg)}
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n};
let walk=0;
for(let p=2;p<=10;p++)for(let q=1;q*2<=p;q++){
 let sets=[];for(let x=0;x<(1<<p);x++)if(pop(x)===q)sets.push(x);
 let adj=sets.map(a=>sets.map((b,j)=>!(a&b)?j:-1).filter(j=>j>=0));
 for(let i=0;i<sets.length;i++){
  let cur=new Set([i]);
  for(let L=0;L<=12;L++){
   for(let j=0;j<sets.length;j++){
    let d=pop(sets[i]&sets[j]),r=p-2*q;
    let expected=L%2===0?d>=q-L/2*r:d<=(L-1)/2*r;
    check(cur.has(j)===expected,"walk");walk++;
   }
   let next=new Set;for(let u of cur)for(let j of adj[u])next.add(j);cur=next;
  }
 }
}
let cliques=0,eventual=0;
for(let n0=3;n0<=64;n0++)for(let T0=1;T0<=63;T0+=2){
 let n=BigInt(n0),T=BigInt(T0),delta=null;
 if(T===1n)delta=Q(n-2n,n);
 else for(let k=1n;k<=n/2n;k++){
  let A=Q(2n*k*(n-k-1n),n*(n-1n)),B=Q(n-2n*k-1n,n-1n),D=div(A,sub(Q(T),B));
  let s=mul(Q(n,2n),sub(Q(1n),D));
  if(cmp(s,Q(k))>=0&&cmp(s,Q(k+1n))<=0){if(delta)check(eq(delta,D),"boundary");delta=D;}
 }
 check(delta!==null,"solution");
 let s=mul(Q(n,2n),sub(Q(1n),delta)),k=s[0]/s[1];
 let sizeChord=add(Q(k*(n-k)),mul(sub(s,Q(k)),Q(n-2n*k-1n)));
 let error=sub(Q(1n),mul(Q(2n,n*(n-1n)),sizeChord));
 check(eq(error,mul(Q(T),delta)),"cut equation");
 for(let j=0n;j<n;j++){
  let chord=add(Q(j*(n-j)),mul(sub(s,Q(j)),Q(n-2n*j-1n)));
  check(cmp(sizeChord,chord)<=0,"support line");
 }
 if(n%2n===1n&&T>=(n-1n)/2n){check(eq(delta,Q(n-1n,2n*n*T)),"odd eventual");eventual++}
 if(n%2n===0n&&cmp(Q(T),Q(n*(n-2n)+4n,4n*(n-1n)))>=0){check(eq(delta,Q(n-2n,2n*((n-1n)*T-1n))),"even eventual");eventual++}
 cliques++;
}
const out="exact walk comparisons="+walk+"\ncomplete graph cases="+cliques+" eventual formulas="+eventual+"\nPASS\n";
if(typeof process!=="undefined")process.stdout.write(out);else text(out);