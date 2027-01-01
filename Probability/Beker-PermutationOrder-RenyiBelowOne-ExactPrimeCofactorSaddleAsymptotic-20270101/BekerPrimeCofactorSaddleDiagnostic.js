// Exact finite cycle-factorial and large-prime-profile sanity checks.
// Run with node BekerPrimeCofactorSaddleDiagnostic.js.
function fact(n){let z=1n;for(let i=2;i<=n;i++)z*=BigInt(i);return z}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function lcm(a,b){return a/gcd(a,b)*b}
function powers(m){let S=[];for(let p=2n;p*p<=m;p++)if(m%p==0n){let a=1n;while(m%p==0n){m/=p;a*=p}S.push(a)}if(m>1n)S.push(m);return S}
function parts(n,min=1,a=[],out=[]){if(!n){out.push(a);return out}for(let j=min;j<=n;j++)parts(n-j,j,[...a,j],out);return out}
function setparts(x){if(!x.length)return [[]];let [a,...b]=x,z=[];for(let P of setparts(b)){z.push([[a],...P]);for(let i=0;i<P.length;i++)z.push(P.map((D,j)=>j==i?[a,...D]:D))}return z}
function witness(A,B){if(!B.length)return 1n;let z=0n;for(let i=0;i<A.length;i++)if(BigInt(A[i])%B[0]==0n)z+=witness(A.filter((_,j)=>i!=j),B.slice(1));return z}
function rhs(n,B,left=n,prod=1n){if(!B.length)return fact(n)/prod;let z=0n;for(let a=B[0];a<=BigInt(left);a+=B[0])z+=rhs(n,B.slice(1),left-Number(a),prod*a);return z}
let stats={types:0,orders:0,partitions:0,witnessChecks:0,lowerTypes:0,lowerOrders:0};
for(let n=1;n<=14;n++){
 let F=fact(n),arr=parts(n).map(A=>{let c=1n,last=0,k=0,m=1n;for(let a of A){c*=BigInt(a);if(a==last)k++;else{last=a;k=1}c*=BigInt(k);m=lcm(m,BigInt(a))}return {A,c:F/c,m}}),mmap=new Map;
 for(let {A,c,m} of arr){stats.types++;mmap.set(m,(mmap.get(m)||0n)+c)}
 if(arr.reduce((s,x)=>s+x.c,0n)!=F)throw Error("total");
 for(let [m,pm] of mmap){stats.orders++;let S=powers(m),sum=0n;for(let P of setparts(S)){stats.partitions++;let B=P.map(D=>D.reduce((x,y)=>x*y,1n));let lhs=arr.reduce((z,{A,c})=>z+c*witness(A,B),0n),R=rhs(n,B);if(lhs!=R)throw Error("factorial witnesses");stats.witnessChecks++;sum+=R}if(pm>sum)throw Error("witness upper")}
}
function prime(p){for(let i=2;i*i<=p;i++)if(p%i==0)return false;return p>=2}
for(let n=20;n<=100;n++){
 let plist=Array.from({length:n},(_,i)=>i+1).filter(p=>p*p>n&&p<n/4&&prime(p)),byOrder=new Map,seen=new Set;
 function go(at,S,A,cost){if(A.length){let l=n-cost,M=A.reduce((m,a)=>lcm(m,BigInt(a)),BigInt(l)),key=[...A,l].sort((a,b)=>a-b).join(",");if(seen.has(key))throw Error("lower type duplicate");seen.add(key);let U=plist.filter(p=>M%BigInt(p)==0n);if(S.some(p=>!U.includes(p))||U.length-S.length>1)throw Error("residual overlap");if(!byOrder.has(M))byOrder.set(M,new Set);byOrder.get(M).add(S.join(","));stats.lowerTypes++}
 for(let j=at;j<plist.length;j++){let p=plist[j];for(let c=1;p*c<n/4&&c<plist[0]&&cost+p*c<=n/2;c++)go(j+1,[...S,p],[...A,p*c],cost+p*c)}
 }
 go(0,[],[],0);
 for(let [m,S] of byOrder){let U=plist.filter(p=>m%BigInt(p)==0n);if(S.size>U.length+1)throw Error("overlap cap");stats.lowerOrders++}
}
console.log("PASS "+JSON.stringify(stats));
