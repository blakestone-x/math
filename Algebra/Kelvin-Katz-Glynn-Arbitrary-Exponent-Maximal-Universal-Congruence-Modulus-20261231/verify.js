function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function assert(x,m){if(!x)throw Error(m)}
function allowed(s,p){while(s){let d=s%p;if(d!==0&&d!==p-1)return false;s=Math.floor(s/p)}return true}
function primes(n){let P=[];for(let p=2;p<=n;p++)if(P.every(q=>p%q))P.push(p);return P}
function expected(s){return primes(s+1).filter(p=>allowed(s,p)).reduce((a,p)=>a*BigInt(p),1n)}
let two=0,twoCoeffs=0,tableCases=0,tableCoeffs=0;
for(let s=1;s<=250;s++){let c=1n,g=0n;for(let i=0;i<=s;i++){g=gcd(g,c*c-((s-i)%2?-c:c));twoCoeffs++;if(i<s)c=c*BigInt(s-i)/BigInt(i+1)}assert(g===expected(s),"2x2 gcd "+s);two++}
function permutations(n){let out=[];function rec(a){if(a.length===n){let sign=1;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(a[i]>a[j])sign=-sign;out.push([a.slice(),sign]);return}for(let i=0;i<n;i++)if(!a.includes(i))rec([...a,i])}rec([]);return out}
function fact(s){let f=1n;for(let i=1;i<=s;i++)f*=BigInt(i);return f}
for(let n=3;n<=4;n++)for(let s=1;s<=(n===3?10:4);s++){
 const perms=permutations(n),z=Array(n*n).fill(0),D=new Map();
 let fs=Array.from({length:s+1},(_,k)=>fact(k));
 function key(a){return a.join(",")}
 function gen(j,left,den,sign){
  if(j===perms.length-1){let [p,sgn]=perms[j];for(let i=0;i<n;i++)z[i*n+p[i]]+=left;let k=key(z),v=fs[s]/(den*fs[left]);if(sgn<0&&left%2) v=-v;D.set(k,(D.get(k)||0n)+BigInt(sign)*v);for(let i=0;i<n;i++)z[i*n+p[i]]-=left;return}
  let [p,sgn]=perms[j];for(let count=0;count<=left;count++){for(let i=0;i<n;i++)z[i*n+p[i]]+=count;gen(j+1,left-count,den*fs[count],sign*(sgn<0&&count%2?-1:1));for(let i=0;i<n;i++)z[i*n+p[i]]-=count}
 }
 gen(0,s,1n,1);let rem=Array(n).fill(s),arr=Array(n*n).fill(0),g=0n,keys=new Set();
 function table(i,j,left){
   if(i===n){let k=key(arr);keys.add(k);let L=1n;for(let col=0;col<n;col++){let den=1n;for(let row=0;row<n;row++)den*=fs[arr[row*n+col]];L*=fs[s]/den}g=gcd(g,L-(D.get(k)||0n));tableCoeffs++;return}
   if(j===n-1){if(left<=rem[j]){arr[i*n+j]=left;rem[j]-=left;table(i+1,0,s);rem[j]+=left}return}
   for(let x=0;x<=Math.min(rem[j],left);x++){arr[i*n+j]=x;rem[j]-=x;table(i,j+1,left-x);rem[j]+=x}
 }
 table(0,0,s);assert([...D.keys()].every(k=>keys.has(k)),"det support");assert(g===expected(s),"gcd n="+n+" s="+s+" got "+g);tableCases++
}
console.log(JSON.stringify({two,twoCoeffs,tableCases,tableCoeffs,pass:true}));
