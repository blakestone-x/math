// Exact finite checks of the two-channel code and prefix-chain moment;
// also checks actual prefix-XOR coverage and a star schedule.
function permutations(A){if(!A.length)return [[]];let out=[];for(let i=0;i<A.length;i++)for(let B of permutations(A.slice(0,i).concat(A.slice(i+1))))out.push([A[i],...B]);return out}
function swaps(P){let out=[];function dfs(i,A){if(i>=P.length-1){out.push(A.join(","));return}dfs(i+1,A);let B=A.slice();[B[i],B[i+1]]=[B[i+1],B[i]];dfs(i+2,B)}dfs(0,P);return out}
let checks=0;for(let d=1;d<=6;d++){
 // Code words are positions at levels 0,...,d-1, rather than their inverse.
 let forbidden=new Set,code=[];for(let a of permutations(Array.from({length:d},(_,i)=>i))){if(forbidden.has(a.join(",")))continue;code.push(a);for(let k of swaps(a))forbidden.add(k)}
 let map=new Map;
 for(let a of code)for(let mask=0;mask<2**d;mask++){
 let row=Array(d),col=Array(d);for(let r=0;r<d;r++){row[a[r]]=d-1-r+((mask>>r)&1);col[a[r]]=r+((mask>>r)&1)}
 for(let [tag,x]of [["r",row],["c",col]]){let k=tag+x.join(",");if(map.has(k)&&map.get(k)!==a.join(","))throw Error("nonunique");map.set(k,a.join(","));checks++}
 }
 console.log("dual",d,"code",code.length);
}
let comp=0;
for(let k=1;k<=13;k++)for(let s=1;s<=k;s++){
 let h=s+1,T=k-s,total=0n,ss=0n;
 for(let mask=0;mask<2**k;mask++){let bits=0;for(let x=mask;x;x&=x-1)bits++;if(bits!==s)continue;let v=1,sign=1;for(let i=0;i<k;i++){if(mask>>i&1)sign=-sign;v+=sign}ss+=BigInt(v*v);total++;comp++}
 // formula numerator after multiplying by h(h+1):
 // h*Delta=T(T+h)/(h+1); Eg_i g_j=1+2T/h+T(T-1)/(h(h+1)).
 let numer=BigInt(h*T*(T+h))+(h%2?BigInt(h*(h+1)+2*T*(h+1)+T*(T-1)):0n);
 if(ss*BigInt(h*(h+1))!==total*numer)throw Error("moment mismatch");
 if(2n*ss>total*BigInt((k+1)**2)||BigInt(s+1)*ss>2n*total*BigInt((k+1)**2))throw Error("bound mismatch");
}
let seed=123;function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296}
function perm(k){let a=Array.from({length:k},(_,i)=>i);for(let j=k-1;j>0;j--){let h=Math.floor(rand()*(j+1));[a[j],a[h]]=[a[h],a[j]]}return a}
for(let k=3;k<=12;k++){
 let S=new Set([0]),r=0;
 while(S.size<2**k){let A=[0],x=0;for(let i of perm(k)){x^=1<<i;A.push(x)}let T=new Set;for(let a of S)for(let b of A)T.add(a^b);S=T;r++;if(r>100)throw Error("cover")}
 console.log("prefix coverage",k,r)
}
let m=256,R=60,edges=Array.from({length:m},(_,u)=>Array.from({length:26},(_,j)=>(u+j+1)%m));
let rounds=null;
for(let attempt=0;attempt<100&&!rounds;attempt++){
 let marked=Array.from({length:m},()=>Array.from({length:R},()=>rand()<.13)),out=[],ok=true;
 for(let u=0;u<m;u++){
 let match=Array(R).fill(-1);function aug(v,seen){for(let t=0;t<R;t++)if(!marked[u][t]&&marked[v][t]&&!seen.has(t)){seen.add(t);if(match[t]===-1||aug(match[t],seen)){match[t]=v;return true}}return false}
 for(let v of edges[u])if(!aug(v,new Set)){ok=false;break}
 if(!ok)break;for(let t=0;t<R;t++)if(match[t]!==-1)out.push([u,match[t],t])
 }
 if(ok)rounds=out
}
if(!rounds||rounds.length!==m*26)throw Error("schedule absent");
let tails=new Set(rounds.map(([u,v,t])=>u+","+t)),heads=new Set(rounds.map(([u,v,t])=>v+","+t));
if(tails.size!==rounds.length||[...tails].some(x=>heads.has(x)))throw Error("not stars");
console.log("PASS exact channel unique tests",checks,"exact prefix sign-gap samples",comp,"star arcs",rounds.length);
