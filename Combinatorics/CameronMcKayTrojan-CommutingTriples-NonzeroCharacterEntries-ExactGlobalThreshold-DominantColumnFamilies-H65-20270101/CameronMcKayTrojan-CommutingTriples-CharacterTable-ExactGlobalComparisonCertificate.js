'use strict';
function assert(x,msg){if(!x)throw Error(msg);}
const LIMIT=20000, sig=Array(LIMIT+1).fill(0);
for(let d=1;d<=LIMIT;d++)for(let j=d;j<=LIMIT;j+=d)sig[j]+=d;
const P=[1n,...Array(LIMIT).fill(0n)];
for(let n=1;n<=LIMIT;n++){let a=0n;for(let j=1;;j++){
 const g=j*(3*j-1)/2;if(g>n)break;const s=j%2?1n:-1n;
 a+=s*P[n-g];const h=j*(3*j+1)/2;if(h<=n)a+=s*P[n-h];
 }P[n]=a;
}
let m=1,S=0,C=0,fails=[];
for(let n=1;n<=LIMIT;n++){
 while(S+(m+1)*sig[m+1]<=2*n){m++;S+=m*sig[m];C+=sig[m];}
 if(C<1||2n**BigInt(C-1)<=P[n]**2n)fails.push(n);
}
const N=Math.max(...fails), R=Array(N+1).fill(0);
for(let d=1;d<=N;d++)for(let j=d;j<=N;j+=d)R[j]+=d*sig[d];
const T=[1n,...Array(N).fill(0n)];
for(let n=1;n<=N;n++){
 let a=0n;for(let j=1;j<=n;j++)a+=BigInt(R[j])*T[n-j];
 assert(a%BigInt(n)===0n,'noninteger Euler coefficient');
 T[n]=a/BigInt(n);
}
for(let n=20;n<=N;n++)assert(T[n]>P[n]**2n,'T<=p^2 at '+n);
function* parts(n,max=n){if(n===0){yield [];return;}
 for(let j=Math.min(n,max);j>=1;j--)for(let p of parts(n-j,j))yield [j,...p];
}
function charSupport(n,mu){
 // Start from n beta numbers of the empty partition. Add rim hooks
 // in reverse of the listed order, cancelling signs at each stage.
 let cur=new Map([[Array.from({length:n},(_,i)=>n-1-i).join(','),1n]]);
 for(let r of mu.slice().reverse()){
  let nx=new Map;
  for(let [s,w] of cur){
   const bs=s.split(',').map(Number);
   for(let a of bs){
    if(bs.includes(a+r))continue;
    let c=bs.filter(x=>x!==a);
    const parity=c.filter(x=>x>a&&x<a+r).length%2;
    c.push(a+r);c.sort((a,b)=>b-a);
    const key=c.join(',');
    nx.set(key,(nx.get(key)||0n)+(parity?-w:w));
   }
  }
  cur=new Map([...nx].filter(([k,w])=>w!==0n));
 }
 return cur.size;
}
function colored(i,m){
 let a=[1n,...Array(m).fill(0n)];
 for(let j=1;j<=m;j++)for(let c=0;c<i;c++)for(let z=j;z<=m;z++)a[z]+=a[z-j];
 return a[m];
}
let rows=[];
for(let n=1;n<=19;n++){
 let nz=0n, ct=0n, neq=0, cmax=0, seen=0;
 for(let mu of parts(n)){
  seen++;
  let M=new Map;for(let j of mu)M.set(j,(M.get(j)||0)+1);
  let central=1n;for(let [i,q] of M)central*=colored(i,q);
  let v=BigInt(charSupport(n,mu));nz+=v;ct+=central;
  assert(central>=v,'column failure at '+n+' '+mu);
  if(central!==v)neq++;
  if(central-v>BigInt(cmax))cmax=Number(central-v);
 }
 assert(BigInt(seen)===P[n],'partition enumeration mismatch');
 assert(ct===T[n],'commuting count mismatch');
 assert(n<=7?nz===ct:nz<ct,'global comparison failure');
 rows.push([n,String(ct),String(nz),neq,cmax]);
}
print(JSON.stringify({prefixN:N,subsetFailures:fails.length,lastFailure:N,rows,checkedSubsetThrough:LIMIT}));
