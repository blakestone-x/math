"use strict";
const ok=(b,m)=>{if(!b)throw Error(m);};
function isp(p){if(p<2)return false;for(let k=2;k*k<=p;k++)if(p%k===0)return false;return true;}
function pow(a,m,p){let x=1;while(m){if(m%2)x=x*a%p;a=a*a%p;m=Math.floor(m/2);}return x;}
function ceilLog2(n){let e=0,v=1;while(v<n){v*=2;e++;}return e;}
function pascal(q){
 const a=Array.from({length:q},()=>new Uint16Array(q));a[0][0]=1;
 for(let n=1;n<q;n++){a[n][0]=a[n][n]=1;for(let k=1;k<n;k++)a[n][k]=(a[n-1][k-1]+a[n-1][k])%q;}
 return a;
}
// Engine 1: Lucas with ordinary digit extraction.
function histogram(T,l,C){
 const N=3*T-1,adjust=pow((l+1)/2,N,l),out=new Int32Array(l);
 for(let j=0;j<=N;j++){
  let n=N,k=j,x=adjust;
  while(k&&x){x=x*C[n%l][k%l]%l;n=Math.floor(n/l);k=Math.floor(k/l);}
  if(x)out[x]+=((j%2===0)===(j<T||j>=2*T))?1:-1;
 }
 return out;
}
// Engine 2: enumerate the Cartesian product of Lucas-nonzero digit choices.
// Different update and normalization order, never evaluates zero binomials.
function histTree(T,l,C){
 const N=3*T-1,out=new Int32Array(l),base=pow((l+1)/2,N,l),digits=[];
 for(let a=N,v=1;a>0;a=Math.floor(a/l),v*=l)digits.push([a%l,v]);
 (function rec(i,j,value){
  if(i===digits.length){out[value*base%l]+=(((j+(j>=T&&j<2*T?1:0))%2)===0)?1:-1;return;}
  const [d,v]=digits[i];
  for(let k=0;k<=d;k++)rec(i+1,j+k*v,value*C[d][k]%l);
 })(0,0,1);
 return out;
}
function sieve(primes,engine){
 let total=0, pairs=0, certified=0, survivors=[], used=new Map();
 for(let p=5;p<450;p++)if(isp(p)){
  // Need only this phase when the order of 2 is odd. Compute it directly.
  let d=1,x=2%p;while(x!==1){x=x*2%p;d++;}
  if(!(d%2))continue;
  for(let U=p;U<450;U*=p){
   const P=p*U,B=(3*U+1)*ceilLog2(6*U);
   let left=Array.from({length:B-5},(_,i)=>i+5);
   total+=left.length;pairs++;
   for(const l of primes){
    if(!left.length)break;
    const C=pascal(l),a=engine(P,l,C),b=engine(U,l,C),delta=new Int32Array(l-1);
    for(let k=1;k<l;k++){
     const g=(a[k]-b[k])%l;if(!g)continue;
     for(let m=0,v=1;m<l-1;m++,v=v*k%l)delta[m]=(delta[m]+g*v)%l;
    }
    const prev=left.length;
    left=left.filter(m=>delta[m%(l-1)]===0);
    if(prev!==left.length)used.set(l,(used.get(l)??0)+prev-left.length);
   }
   certified+=B-5-left.length;
   if(left.length)survivors.push({p,U,left});
  }
 }
 return {pairs,total,certified,remaining:survivors.reduce((a,r)=>a+r.left.length,0),survivors,used:[...used]};
}
// Exact inequalities used in the Fourier cutoff.
const Xn=887n,Xd=2800n; // 22/70 + 1/400
const xn2=Xn*Xn,xd2=Xd*Xd;
ok(20n*(720n*xd2**3n-360n*xn2*xd2**2n+30n*xn2**2n*xd2-xn2**3n)>19n*720n*xd2**3n,"cosine lower bound");
ok(27n*200n**3n<32n*189n**3n,"binomial tail base");
ok(190n**1349n>1000n*189n**1349n&&1000n**5n>120n*629n**4n&&5000>4403,"growth constants");
const a=sieve([5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157],histogram);
ok(a.pairs===28&&a.total===187696&&a.certified===a.total&&!a.remaining,"first sieve coverage");
console.log(JSON.stringify(a));
const b=sieve([107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211],histTree);
ok(b.pairs===a.pairs&&b.total===a.total&&b.certified===b.total&&!b.remaining,"second sieve coverage");
console.log(JSON.stringify(b));
