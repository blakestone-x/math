// Independent BigInt rational modal moment and determinant check.
// Run: node check.js
let gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a||1n};
let R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);let g=gcd(a,b);return b<0n?[-a/g,-b/g]:[a/g,b/g]};
let add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],z=R(0),o=R(1);
let choose=(n,k)=>{let x=1n;for(let j=1;j<=k;j++)x=x*BigInt(n-j+1)/BigInt(j);return x};
let fact=n=>{let x=1n;for(let j=1;j<=n;j++)x*=BigInt(j);return x};
function det(diag,c){let prev=o,cur=diag[0];for(let j=1;j<diag.length;j++)[prev,cur]=[cur,add(mul(diag[j],cur),mul(c[j-1],prev))];return cur;}
let cases=0,moments=0;
for(let p=2;p<=24;p++)for(let k=1;k<=5;k++)for(let ep of [R(1,4),R(2,3)]){
 let m=Math.ceil((p+1)/2),s=m+2*k,rr=m-1,a=Array.from({length:m},(_,i)=>R(2*i+1));
 if(p%2===0){let tau2=add(o,mul(ep,R(BigInt(2*rr+1)*choose(2*rr,rr)**2n,BigInt(4*rr+1)*choose(4*rr,2*rr))));a[m-1]=div(a[m-1],tau2)}
 let c=Array.from({length:s-1},(_,i)=>i<m-1?div(o,mul(R(4),mul(a[i],a[i+1]))):R(i+2,i+7));
 let d=Array.from({length:s},()=>z);d[0]=R(1,2);d[m-1]=div(o,mul(R(2),a[m-1]));
 let dp=d.slice();dp[0]=neg(R(1,2));
 if(det(d,c)[0]===0n||det(dp,c)[0]!==0n)throw Error("L limit");
 let v=Array.from({length:s},(_,i)=>i===0?o:z);
 for(let j=1;j<=p+1;j++){
  if(eq(v[0],R(1,fact(j)))!==(j<=p))throw Error("order "+p+" "+j);
  v=v.map((_,i)=>add(add(mul(d[i],v[i]),i?v[i-1]:z),i+1<s?neg(mul(c[i],v[i+1])):z));
  moments++;
 }
 cases++;
}
if(cases!==230||moments!==3220)throw Error("count");
console.log({cases,moments});

