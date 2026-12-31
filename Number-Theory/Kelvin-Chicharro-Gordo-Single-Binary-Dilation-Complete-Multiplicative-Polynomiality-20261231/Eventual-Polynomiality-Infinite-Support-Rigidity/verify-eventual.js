function assert(x,s){if(!x)throw Error(s)}
function val(n){let i=0;while(n%2n===0n){n/=2n;i++}return i}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
let seed=193;function rnd(n){seed=(1664525*seed+1013904223)>>>0;return seed%n}
let cases=0, constant=0, early=0, pair=0, escapes=0, fixed=0;
for(let z=0;z<60;z++){
 const ps=[3,5,7], lists=ps.map(p=>[1n,BigInt(rnd(7)-3),BigInt(rnd(7)-3)]);
 const M=ps.reduce((a,p)=>a*p*p,1);const cutoff=2+rnd(3),a=[1n];
 for(let i=1;i<=cutoff;i++)a.push(BigInt(rnd(9)-4));
 const finite=z%2===0;if(finite)a[cutoff]=0n;for(let i=cutoff+1;i<40;i++)a.push(2n*a[i-1]);
 let G=lists.reduce((x,v)=>x*v.reduce((b,c)=>b+c,0n),1n);
 let C=0n;for(let i=0;i<cutoff;i++)C+=2n*a[i]-a[i+1];let expected=G*(1n-C);
 function g(n){let j=0;while(n%2===0){n/=2;j++}let out=a[j];for(let k=0;k<ps.length;k++){const p=ps[k];let e=0;while(n%p===0){n/=p;e++}if(e>2)return 0n;out*=lists[k][e]}return n===1?out:0n}
 // eventual T2 via sum of finite c support, and explicit actual binary tail.
 for(let n=1;n<=Math.min(4000,M*2**cutoff);n++){if(n>=M*2**cutoff){assert(g(2*n-1)+g(2*n)-2n*g(n)===0n,'tail');constant++}else early++}
 for(let j=0;j<100;j++){let n=M*2**cutoff+1+rnd(100000);assert(g(2*n-1)+g(2*n)-2n*g(n)===0n,'eventual derivative');constant++}
 // independently sum over all supported odds, loop a finite c inventory for T2 by identity.
 let total=0n,cSum=0n;for(let m=1;m<=M;m+=2){let h=g(m);total+=h;for(let i=0;i<cutoff;i++)cSum+=(2n*a[i]-a[i+1])*h}
 assert(total-cSum===expected,'eventual constant');cases++;
 // finite/nonfinite odd-support pair probe: for q not power 2, a high block about 2^i has unique supported point.
 for(const q of [3,5,6,7,9,12,15,20]){
  let i=20+z%3,P=2**i,n=Math.ceil(P/q),sum=0n;
  for(let j=0;j<q;j++)sum+=g(q*n-j);
  assert(g(n)===0n && sum===a[i],'pair isolates 2-power');pair++;
 }
}
// Pure L support finite-union escape: fixed large odd n0, iterates selected coprime; product minus1 has fixed valuation.
for(let n=3n;n<=101n;n+=2n){
 let order=1n,pow=2n%n;while(pow!==1n){pow=2n*pow%n;order++}
 for(let j=1n;j<=6n;j++){let k=1n+j*order,L=(n-1n)*(2n**k)+1n,P=n*L;assert(gcd(n,L)===1n&&val(P-1n)===val(n-1n),'escape valuation');escapes++}
}
// F/L translation starting at arbitrary residue p^2; test all residues for small p via constructive multiplication.
for(let i=1;i<=9;i++)for(let p of [3,5,7,11,13,17,19]){
 let A=2**(i+1)-2;if(A%p===0)continue;let M=p*p;
 for(let start=0;start<M;start++){let x=start,k=0;while(x!==p&&k<=M){x=(x+A)%M;k++}assert(x===p&&k<M,'translation from arbitrary start');fixed++}
}
console.log({cases,constant,early,pair,escapes,fixed});
