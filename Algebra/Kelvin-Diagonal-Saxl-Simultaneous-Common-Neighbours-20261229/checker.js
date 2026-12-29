"use strict";
function C(n,k){if(k<0||k>n)return 0n;let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
let cycles=0,bounds=0,modechecks=0;
for(let n=2;n<=22;n++) {
 function visit(parts,left,min){
  if(left){for(let l=min;l<=left;l++)visit([...parts,l],left-l,l);return;}
  if(parts.every(x=>x===1))return;
  cycles++;
  let d=Array(n+1).fill(0n);d[0]=1n;
  for(let l of parts)for(let j=n;j>=l;j--)d[j]+=d[j-l];
  let moved=parts.filter(l=>l>1).reduce((s,x)=>s+x,0);
  for(let k=1;k<=n/2;k++){
   let N=BigInt(n),K=BigInt(k), den=N*N,num=den-2n*K*(N-K);
   // squared conditioned bound using N+1 factor
   if(d[k]**2n*den**BigInt(moved)>(N+1n)**2n*C(n,k)**2n*num**BigInt(moved))throw Error("cycle");
   // sharper unconditional weighted cycle index bound 
   let w=0n;for(let size=0;size<=n;size++)w+=d[size]*K**BigInt(size)*(N-K)**BigInt(n-size);
   if(w*w*den**BigInt(moved)>N**BigInt(2*n)*num**BigInt(moved))throw Error("bernoulli");
   bounds++;
  }
 }
 visit([],n,1);
 for(let k=1;k<=n/2;k++){
 let K=BigInt(k),N=BigInt(n), vals=Array.from({length:n+1},(_,j)=>C(n,j)*K**BigInt(j)*(N-K)**BigInt(n-j));
 if(vals.some(x=>x>vals[k])|| vals[k]*(N+1n)<N**N)throw Error("mode");
 modechecks++;
 }
}
console.log({cycles,bounds,modechecks});
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
function F(a,b){a=BigInt(a);b=BigInt(b);let g=gcd(a,b);return [a/g,b/g]}
function add(x,y){return F(x[0]*y[1]+y[0]*x[1],x[1]*y[1])}
function lt(x,y){return x[0]*y[1]<y[0]*x[1]}
function series(a,b,m){let z=F(0,1);for(let j=0;j<m;j++)z=add(z,F(2n*a**BigInt(2*j+1),BigInt(2*j+1)*b**BigInt(2*j+1)));return z}
let hi=add(series(6n,19n,8),F(2n*6n**17n*19n**2n,17n*19n**17n*(19n**2n-6n**2n)));
let low=series(2n,3n,20); low=F(2n*low[0],low[1]);
if(!lt(hi,F(654,1000))||!lt(F(3218,1000),low))throw Error("log");
console.log("exact atanh bounds PASS");
