'use strict';
// Exact finite endpoint diagnostic; CLI 5 or 7 optional, otherwise both.
const assert=require('node:assert/strict');
function enumerate(q){
 const P=[];for(let x=0;x<q;x++)for(let y=0;y<q;y++)P.push([x,y,1]);for(let x=0;x<q;x++)P.push([x,1,0]);P.push([1,0,0]);
 const n=P.length,k=v=>v.join(','),index=new Map(P.map((v,i)=>[k(v),i])),mod=x=>(x%q+q)%q;
 const inv=Array.from({length:q},(_,x)=>{for(let i=1;i<q;i++)if(x*i%q===1)return i;return 0});
 const norm=v=>{v=v.map(mod);let j=v[2]?2:v[1]?1:0;if(!v[j])return -1;return index.get(k(v.map(x=>x*inv[v[j]]%q)))};
 const cross=(a,b)=>norm([a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]]);
 const tab=P.map(a=>P.map(b=>cross(a,b))),con=(a,b)=>tab[a][b];
 const fixed=[[0,1,2,3],[0,1,2,4],[0,1,2,7],[0,1,4,5],[0,1,4,6],[0,1,6,7]];
 const frame=[[0,0,1],[1,0,0],[0,1,0],[1,1,1]].map(v=>index.get(k(v)));
 let total=0;
 for(const f of fixed){
  let a=new Int32Array(8),used=new Int32Array(n);
  for(let i=0;i<4;i++){a[f[i]]=frame[i];used[frame[i]]=1}
  let rem=Array.from({length:8},(_,i)=>i).filter(i=>!f.includes(i));
  let cases=0,count=0,ls=new Int32Array(n),ps=new Int32Array(n),r=new Int32Array(6);
  function rec(d){
   if(d<4){for(let j=0;j<n;j++)if(!used[j]){used[j]=1;a[rem[d]]=j;rec(d+1);used[j]=0}return}
   const tick=++cases;for(let i=0;i<8;i++)ps[a[i]]=tick;let t=0;
   for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){
    const l=con(a[i],a[j+4]),m=con(a[j],a[i+4]);if(l===m||ls[l]===tick||ls[m]===tick)return;
    ls[l]=ls[m]=tick;let z=con(l,m);if(ps[z]===tick)return;ps[z]=tick;r[t++]=z;
   }
   let L=[con(r[0],r[5]),con(r[1],r[4]),con(r[2],r[3])];
   for(let l of L){if(ls[l]===tick)return;ls[l]=tick}
   let z=con(L[0],L[1]);if(ps[z]===tick||con(L[0],L[2])!==z)return;
   count++;
  }
  rec(0);assert.equal(cases,(n-4)*(n-5)*(n-6)*(n-7));assert.equal(count,0);total+=cases;
  console.log(q,f,cases,count);
 }
 assert.equal(total,q===5?2527200:42166800);console.log(q,total,'NO EMBEDDING');
}
function verify(q, a, add, sub, mul){
 const inv=Array.from({length:q},(_,x)=>{for(let i=1;i<q;i++)if(mul(x,i)===1)return i;return 0});
 assert(inv.slice(1).every(Boolean));
 const norm=v=>{let j=v[2]?2:v[1]?1:0;assert(v[j]);return v.map(x=>mul(x,inv[v[j]]))};
 const cross=(a,b)=>norm([sub(mul(a[1],b[2]),mul(a[2],b[1])),sub(mul(a[2],b[0]),mul(a[0],b[2])),sub(mul(a[0],b[1]),mul(a[1],b[0]))]);
 const k=v=>v.join(',');a=a.map(norm);const ps=new Set(a.map(k)),ls=new Set(),r=[];assert.equal(ps.size,8);
 for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){
  let l=cross(a[i],a[j+4]),m=cross(a[j],a[i+4]);assert.notEqual(k(l),k(m));
  assert(!ls.has(k(l))&&!ls.has(k(m)));ls.add(k(l));ls.add(k(m));
  let z=cross(l,m);assert(!ps.has(k(z)));ps.add(k(z));r.push(z);
 }
 let L=[cross(r[0],r[5]),cross(r[1],r[4]),cross(r[2],r[3])];
 for(let l of L){assert(!ls.has(k(l)));ls.add(k(l))}
 let z=cross(L[0],L[1]);assert(!ps.has(k(z)));ps.add(k(z));assert.equal(k(z),k(cross(L[0],L[2])));
 assert.equal(ps.size,15);assert.equal(ls.size,15);
 let M=[0,1,2,3].map(i=>cross(a[i],a[i+4])),center=null;
 outer:for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)if(k(M[i])!==k(M[j])){center=cross(M[i],M[j]);break outer}
 assert(center);assert(M.some(v=>v.reduce((s,x,i)=>add(s,mul(x,center[i])),0)!==0));
 console.log(q,'DOMINANT WITNESS PASS');
}
const xor=(a,b)=>a^b;
const m8=(a,b)=>{let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&8)a^=11}return z};
verify(8,[[0,0,1],[1,0,1],[7,0,1],[6,0,1],[0,1,0],[1,1,0],[4,1,0],[3,1,0]],xor,xor,m8);
function field9(){const p=3;return [(a,b)=>(a%p+b%p)%p+p*((Math.floor(a/p)+Math.floor(b/p))%p),(a,b)=>(a%p-b%p+p)%p+p*((Math.floor(a/p)-Math.floor(b/p)+p)%p),(a,b)=>{let x=a%p,y=Math.floor(a/p),u=b%p,v=Math.floor(b/p);return (x*u+2*y*v)%p+p*((x*v+y*u)%p)}]}
const F=[[0,0,1],[1,0,0],[0,1,0],[1,1,1]];
verify(9,F.concat([[3,2,1],[4,8,1],[8,5,1],[2,7,1]]),...field9());
const dec=a=>[a%3,Math.floor(a/3)%3,Math.floor(a/9)],enc=v=>v.reduce((s,x,i)=>s+((x%3+3)%3)*3**i,0);
verify(27,F.concat([[11,3,1],[17,4,1],[6,14,1],[21,5,1]]),(a,b)=>enc(dec(a).map((x,i)=>x+dec(b)[i])),(a,b)=>enc(dec(a).map((x,i)=>x-dec(b)[i])),(a,b)=>{let v=Array(5).fill(0);dec(a).forEach((x,i)=>dec(b).forEach((y,j)=>v[i+j]+=x*y));for(let i=4;i>=3;i--){v[i-2]+=v[i];v[i-3]+=2*v[i]}return enc(v.slice(0,3))});
for(let [q, b] of [[11,[[2,10,1],[9,2,1],[8,4,1],[7,6,1]]],[13,[[5,4,1],[4,2,1],[12,5,1],[7,6,1]]],[17,[[15,6,1],[9,3,1],[6,9,1],[11,2,1]]],[19,[[17,3,1],[2,7,1],[8,4,1],[5,15,1]]],[23,[[5,8,1],[11,18,1],[14,12,1],[18,4,1]]],[29,[[15,18,1],[24,20,1],[12,14,1],[7,26,1]]],[31,[[17,20,1],[8,22,1],[20,13,1],[3,6,1]]]])verify(q,F.concat(b),(a,b)=>(a+b)%q,(a,b)=>(a-b+q)%q,(a,b)=>a*b%q);
const want=process.argv[2];for(let q of (want?[Number(want)]:[5,7]))enumerate(q);

