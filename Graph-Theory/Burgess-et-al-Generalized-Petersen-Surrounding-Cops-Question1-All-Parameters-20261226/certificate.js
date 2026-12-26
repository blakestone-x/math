"use strict";
function gp(n,k){return Array.from({length:2*n},(_,i)=>i<n?[(i+1)%n,(i+n-1)%n,n+i]:[n+(i-n+k)%n,n+(i-n+n-k)%n,i-n])}
function check(n,k){const a=gp(n,k); let bad=0,wit=null; for(const r of [0,n]) {let dist=new Int32Array(2*n).fill(-1);dist[r]=0;let q=[r];for(let h=0;h<q.length;h++){let v=q[h];if(dist[v]>=3)continue;for(const u of a[v])if(dist[u]<0){dist[u]=dist[v]+1;q.push(u)}}q.push(-1);let tests=0;let M=a.map((ne,i)=>new Set([i,...ne]));M[-1]=new Set();function danger(r,c){const z=a[r];for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(j!==i){const l=3-i-j;if(M[c[i]].has(z[0])&&M[c[j]].has(z[1])&&M[c[l]].has(z[2]))return true}return false}
for(let i=0;i<q.length;i++)for(let j=i;j<q.length;j++)for(let l=j;l<q.length;l++){const c=[q[i],q[j],q[l]];if(a[r].every(v=>c.includes(v)))continue;tests++; if([r,...a[r]].some(v=>!c.includes(v)&&!danger(v,c)))continue;bad++;if(!wit)wit={r,c};}
}return {n,k,bad,wit}}

function representatives(R=7){let N=2*R*R, reps=[],lines=new Set();for(let n=13;n<=N;n++)for(let k=2;2*k<n;k++)reps.push([n,k]);function rel(n,k){let s=[];for(let a=-R;a<=R;a++)for(let b=1;b<=R;b++)if(Math.abs(a)+b<=R&&(a+b*k)%n===0)s.push([a,b,(a+b*k)/n].join(','));return s.join(';')}let seen=new Set();for(let n=N+1;n<=N+2*R+2;n++)for(let k=2;2*k<n;k++){let pat=rel(n,k);if(!seen.has(pat)){seen.add(pat);reps.push([n,k])}}return {N,reps,patterns:seen.size}}
function attractor(n,k){const a=gp(n,k),N=a.length,M=a.map((ne,i)=>[i,...ne]);const sort=c=>c.sort((x,y)=>x-y);const key=c=>sort(c).join(',');const parse=s=>s.split(',').map(Number);const rotate=(c,s)=>c.map(v=>Math.floor(v/n)*n+(v%n+s+n)%n);let L=[new Set(),new Set()],counts=[];for(let step=1;step<=4;step++){const next=L.map(s=>new Set(s));for(let h=0;h<2;h++){let r=h*n;const post=new Set([key(a[r].slice())]);for(let w of M[r])for(let s of L[Math.floor(w/n)])post.add(key(rotate(parse(s),w%n)));for(let s of post){let d=parse(s);if(!a[r].every(v=>d.includes(v))&&!M[r].every(v=>d.includes(v)||L[Math.floor(v/n)].has(key(rotate(d,-(v%n))))))continue;for(let x of M[d[0]])for(let y of M[d[1]])for(let z of M[d[2]])if(x!==r&&y!==r&&z!==r)next[h].add(key([x,y,z]))}}counts.push(next[0].size+next[1].size-L[0].size-L[1].size);L=next}return {n,k,counts,safe:!L[0].has(key([n-1,n-1,n-1]))}}
function requireOK(ok,msg){if(!ok)throw Error(msg)}
const {N,reps,patterns}=representatives();let generic=0,skipped=0;
for(const [n,k] of reps){if(n===3*k||n===4*k){skipped++;continue}const z=check(n,k);requireOK(z.bad===0,JSON.stringify(z));generic++}
requireOK(patterns===43,"pattern count");
let exceptional=0;
for(const m of [3,4])for(let k=Math.floor(12/m)+1;k<=19;k++){const z=attractor(m*k,k),want=m===3?[51,48,168,0]:[54,36,72,0];requireOK(z.safe&&z.counts.every((x,i)=>x===want[i]),JSON.stringify(z));exceptional++}
console.log(JSON.stringify({N,patterns,representatives:reps.length,generic,skipped,exceptional,status:"PASS"}));
