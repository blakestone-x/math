function* perm(a,i=0){if(i===a.length){yield a.slice();return}for(let j=i;j<a.length;j++){[a[i],a[j]]=[a[j],a[i]];yield*perm(a,i+1);[a[i],a[j]]=[a[j],a[i]]}}
function* comb(n,r,a=[],l=0){if(!r){yield a.slice();return}for(let j=l;j<=n-r;j++){a.push(j);yield*comb(n,r-1,a,j+1);a.pop()}}
function mod(x,n){return ((x%n)+n)%n}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function bound(m){return m*(m+1)/2+Math.floor((m-1)/2)}
function direct(A,B,N){let C=A.map((a,i)=>mod(-a-B[i],N));for(let i=0;i<A.length;i++)for(let j=0;j<A.length;j++)for(let l=0;l<A.length;l++)if((mod(A[i]+B[j]+C[l],N)===0)!==(i===j&&j===l))return false;return true}
function gap(N,d,a,B){let g=gcd(N,d),q=N/g,groups=new Map(),coords=new Map();for(let i=0;i<q;i++)coords.set(mod(i*d,N),i);for(let j=0;j<B.length;j++){let r=B[j]%g;if(!groups.has(r))groups.set(r,[]);groups.get(r).push([coords.get(B[j]-r),a[j]])}let m=a.length;for(let G of groups.values()){G.sort((u,v)=>u[0]-v[0]);for(let j=0;j<G.length;j++){let [x,v]=G[j],[y,w]=G[(j+1)%G.length];let gap=j===G.length-1?q+y-x:y-x;if(gap<Math.max(v+1,m-w))return false}}return true}
let perms=0,witnesses=0,feas=0,nonunit=0,randomCount=0,randomMatches=0;

for(let m=1;m<=9;m++){let best=Infinity;for(let p0 of perm(Array.from({length:m-1},(_,i)=>i+1))){let p=[0,...p0];let cost=p.reduce((s,a,j)=>s+Math.max(a+1,m-p[(j+1)%m]),0);best=Math.min(best,cost);perms++}if(best!==bound(m))throw Error("min "+m);
let zig=[];for(let l=0,h=m-1;l<=h;){zig.push(l++);if(l<=h)zig.push(h--)}for(let N=bound(m);N<=bound(m)+8;N++){let B=[0];for(let j=0;j<m-1;j++)B.push(B[j]+Math.max(zig[j]+1,m-zig[j+1]));if(!direct(zig,B,N)||!gap(N,1,zig,B))throw Error("witness");witnesses++}}
for(let m=1;m<=5;m++){for(let N=m;N<=bound(m)+1;N++){let found=false;outer:for(let b of comb(N-1,m-1)){let B=[0,...b.map(x=>x+1)];for(let a of perm(Array.from({length:m},(_,i)=>i))){feas++;let t=direct(a,B,N),s=gap(N,1,a,B);if(t!==s)throw Error("gap mismatch");if(t){found=true;break outer}}}if(found!==(N>=bound(m)))throw Error("N min "+m+" "+N)}}
for(let N=2;N<=12;N++)for(let d=1;d<N;d++){let q=N/gcd(N,d);for(let m=1;m<=Math.min(4,q);m++)for(let b of comb(N-1,m-1)){let B=[0,...b.map(x=>x+1)];for(let a of perm(Array.from({length:m},(_,i)=>i))){let A=a.map(x=>mod(x*d,N));if(direct(A,B,N)!==gap(N,d,a,B))throw Error("orbit mismatch");nonunit++}}}
let seed=123;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}function sample(N,m){let a=Array.from({length:N},(_,i)=>i);for(let j=0;j<m;j++){let l=j+rnd(N-j);[a[j],a[l]]=[a[l],a[j]]}return a.slice(0,m)}
for(let trial=0;trial<50000;trial++){let N=3+rnd(30),m=1+rnd(Math.min(N,5)),A=sample(N,m),B=sample(N,m);randomCount++;if(!direct(A,B,N))continue;randomMatches++;for(let d=1;d<N;d++){let g=gcd(N,d),q=N/g,SA=new Set(A),cost=0;for(let r=0;r<g;r++){let bits=Array.from({length:q},(_,j)=>SA.has(mod(r+j*d,N)));if(bits.every(Boolean)){cost+=q*(q+1)/2;continue}for(let j=0;j<q;j++)if(bits[j]&&!bits[(j+q-1)%q]){let l=0;while(bits[(j+l)%q])l++;cost+=l*(l+1)/2}}if(cost>N)throw Error("run mismatch")}}
console.log({perms,witnesses,feas,nonunit,randomCount,randomMatches});
