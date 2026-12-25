// Independent exact rational check of soft-coloring edge hardening and clique survival.
// Node.js, no dependencies. Enumerates set partitions and auxiliary threshold bins.
const assert=(s,msg)=>{if(!s)throw Error(msg)};
const pow=(a,n)=>a**BigInt(n);
const fact=(n)=>{let x=1n;for(let i=2;i<=n;i++)x*=BigInt(i);return x};
const choose=(n,r)=>fact(n)/(fact(r)*fact(n-r));
const fall=(k,b)=>{let x=1n;for(let j=0;j<b;j++)x*=BigInt(k-j);return x};
function partitions(n,f){let x=[0];function rec(i,b){if(i===n){f(x,b);return}for(let j=0;j<=b;j++){x.push(j);rec(i+1,Math.max(b,j+1));x.pop()}}rec(1,1)}
function measure(n,E,k,a,b){
 let d=Array(n).fill(0),adj=Array.from({length:n},()=>[]);for(let [u,v]of E){d[u]++;d[v]++;adj[u].push(v);adj[v].push(u)}
 let D=Math.max(...d),den=pow(b,D),weights=Array.from({length:D+1},(_,i)=>pow(a,i)*pow(b,D-i)-(i===D?0n:pow(a,i+1)*pow(b,D-i-1)));
 let out=Array(1<<E.length).fill(0n),v=[];
 partitions(n,(c,classes)=>{if(classes>k)return;let mask=0;E.forEach(([i,j],z)=>{if(c[i]===c[j])mask|=1<<z});let wc=fall(k,classes);
 function rec(i,w){if(i===n){for(let u=0;u<n;u++){let nu=0;for(let z of adj[u])if(c[u]===c[z]&&v[z]<d[z])nu++;if(v[u]<nu)return}out[mask]+=w*wc;return}for(let j=0;j<=D;j++)if(weights[j]){v.push(j);rec(i+1,w*weights[j]);v.pop()}}
 rec(0,1n)});
 return {out,d,D,den,raw:pow(BigInt(k)*den,n)};
}
let edgechecks=0,cliquechecks=0;
function check(n,E,k,a,b){
 let {out,d,D,den,raw}=measure(n,E,k,a,b),m=E.length,K=BigInt(k),J=BigInt(D);
 for(let e=0;e<m;e++)for(let F=0;F<(1<<m);F++)if(!(F&(1<<e))){
 let T=0n,P=0n;out.forEach((w,x)=>{if(!(F&x)){T+=w;if(x&(1<<e))P+=w}});assert(T>0n,'nonpositive hardener denominator');
 let [u,v]=E[e],beta=(d[u]===1||d[v]===1)?1:2,A=pow(a,beta),B=pow(b,beta);
 assert(P*B*pow(K,2*D)>=T*A,'lower conflict bound');
 assert(P*B*(K-J)**2n<=T*A*3n*K,'upper conflict bound');
 assert((T-P)*K*K>=T*(K-J)**2n,'proper pair lower bound');edgechecks++;
 }
 return {out,d,D,den,raw}
}
function clique(s,k,a,b){let E=[];for(let i=0;i<s;i++)for(let j=i+1;j<s;j++)E.push([i,j]);let {out,D,den,raw}=check(s,E,k,a,b);
 let expected=0n;partitions(s,(π,c)=>{if(c===s||c>k)return;let rr=Array(c).fill(0);π.forEach(x=>rr[x]++);let w=fall(k,c);for(let r of rr){let pas=pow(a,D),F=pow(pas,r);for(let j=1;j<=r;j++)F+=choose(r,j)*pow(pas,r-j)*pow(pow(a,j-1)*pow(b,D-j+1)-pas,j);w*=F;}expected+=w});
 assert(out.slice(1).reduce((x,y)=>x+y,0n)===expected,'survival polynomial exact equality');cliquechecks++;
}
for(let s=2;s<=4;s++)for(let [a,b]of [[1n,2n],[1n,3n],[2n,3n],[3n,4n]])clique(s,s,a,b);
let state=1738;function rand(n){state=(Math.imul(1664525,state)+1013904223)>>>0;return state%n}
for(let sample=0;sample<100;sample++){let n=3+rand(3),E=[],d=Array(n).fill(0);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(3)===0&&d[i]<3&&d[j]<3){E.push([i,j]);d[i]++;d[j]++}if(!E.length)continue;let D=Math.max(...d);check(n,E,D+1,1n+BigInt(rand(2)),3n)}
console.log('PASS',edgechecks,'edge-hardening inequalities,',cliquechecks,'clique polynomial identities');
