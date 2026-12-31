function pop(x){let k=0;while(x){x&=x-1;k++}return k}
function st(n,k){let a=[1];for(let i=1;i<=n;i++){let b=Array(i+1).fill(0);for(let j=1;j<=i;j++)b[j]=(a[j-1]||0)+j*(a[j]||0);a=b}return a[k]||0}
let rows=[],totalFunctions=0,totalPairs=0;
for(let n=1;n<=4;n++){let N=1<<n;for(let k=0;k<=Math.floor(n/2);k++){let d=n-k-1;if(d<0)continue;let s=1<<(n-k),groups=new Map;let masks=Array.from({length:N},(_,i)=>i).filter(i=>pop(i)<=d);
for(let f=0;f<1<<N;f++){let a=Array.from({length:N},(_,i)=>f>>i&1?1:-1);for(let h=1;h<N;h*=2)for(let i=0;i<N;i+=2*h)for(let j=0;j<h;j++){let x=a[i+j],y=a[i+j+h];a[i+j]=x+y;a[i+j+h]=x-y}let key=masks.map(i=>a[i]).join(',');(groups.get(key)||(()=>{let b=[];groups.set(key,b);return b})()).push(f);totalFunctions++}
let oriented=new Set,minPairs=0,failed=0,allPairs=0,nonmin=0;for(let a of groups.values()){if(a.length>1)failed+=a.length;for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++){let z=a[i]^a[j],w=pop(z);allPairs+=2;if(w<s)throw Error('below min');if(w===s){minPairs+=2;oriented.add((a[i]&z)+':'+(a[j]&z));oriented.add((a[j]&z)+':'+(a[i]&z))}else{if(2*w<3*s)throw Error('gap');nonmin+=2}}}
let A=(1<<(k+1))*st(n+1,n-k+1);if(oriented.size!==A||minPairs!==A*(1<<(N-s)))throw Error('count');
totalPairs+=allPairs;rows.push({n,k,s,A,failed,allPairs,minPairs,nonmin,distinct:oriented.size})}}
console.log(JSON.stringify({rows,totalFunctions,totalPairs}));
