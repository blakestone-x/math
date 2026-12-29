// Self-conjugate Young diagrams via distinct odd diagonal hooks.
// Exact BigInt certificate of the double-transposition quartic test.
function choose(n,k){if(n<k)return 0n;let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a}
function fact(n){let a=1n;for(let i=1;i<=n;i++)a*=BigInt(i);return a}
function enumerate(d,visit){
 function rec(left,max,arms){
  if(left===0){
   const L=arms[0]+1, p=Array(L).fill(0);
   for(let i=0;i<arms.length;i++)for(let j=i;j<=i+arms[i];j++){
    p[i]=Math.max(p[i],j+1);p[j]=Math.max(p[j],i+1);
   }
   if(p.reduce((a,b)=>a+b,0)!==d||p.some((m,i)=>m<1||m!==p.filter(t=>t>i).length))
      throw Error("invalid diagram");
   visit(p);return;
  }
  let h=Math.min(max,left);if(h%2===0)h--;
  for(;h>0;h-=2)rec(left-h,h-2,[...arms,(h-1)/2]);
 }
 rec(d,d,[]);
}
let count=0, real=0,minSlack=null, maxd=99;
for(let d=10;d<=maxd;d++){
 const N=choose(d,2), M=3n*choose(d,4), F=fact(d);
 enumerate(d,p=>{
  let S2=0n,C=0n,tri=0n,hook=1n;
  for(let i=0;i<p.length;i++){
   C+=choose(p[i],2);tri+=choose(p[i],3);
   for(let j=0;j<p[i];j++){S2+=BigInt((i-j)**2);hook*=BigInt(p[i]-j+p[j]-i-1);}
  }
  if(F%hook!==0n)throw Error("nonintegral hook length formula");
  const f=F/hook;if(f%2n)throw Error("nonintegral half");
  const n=f/2n,B=C*(C-1n)/2n-3n*tri,t=3n*S2-2n*N;
  // Strict B > M*(2n+(n*t/(2M))^2)/(n(n+2)).
  const slack=4n*M*B*(n+2n)-8n*M*M-n*t*t;
  if(slack<=0n)throw Error("quartic comparison failed d="+d+" p="+p);
  count++;
  let diag=p.filter((m,i)=>m>i).length;if((d-diag)%4===0)real++;
  if(minSlack===null||slack<minSlack)minSlack=slack;
 });
}
console.log({count,realSplit:real,minSlack:minSlack.toString(),maxd});

