// Exact alternating twin 2 x 3 grids with one decreasing pin; no numerical approximations.
function compositions(n,k){if(k===1)return [[n]];return Array.from({length:n+1},(_,i)=>compositions(n-i,k-1).map(x=>[i,...x])).flat();}
function words(count){const out=[];
const n=count.reduce((x,y)=>x+y,0);function f(a){if(a.length===n){out.push(a);return;}for(let i=0;i<count.length;i++)if(count[i]){count[i]--;f([...a,i]);count[i]++;}}f([]);return out;}
function core(n){const out=[];for(const a of compositions(n,6)){
const lists=[...Array.from({length:3},(_,j)=>words([a[2*j],a[2*j+1]])),...Array.from({length:2},(_,i)=>words([a[i],a[2+i],a[4+i]]))];
function walk(l,w){if(l<5){for(const q of lists[l])walk(l+1,[...w,q]);return;}
const xx=Array.from({length:6},()=>[]),yy=Array.from({length:6},()=>[]);
let x=0,y=0;for(let j=0;j<3;j++)for(const i of w[j])xx[2*j+i].push(x++);
for(let i=0;i<2;i++)for(const j of w[3+i])yy[2*j+i].push(y++);
const p=[];for(let e=0;e<6;e++)for(let i=0;i<a[e];i++)p[xx[e][i]]=yy[e][i];
out.push([p,w.slice(0,3).map(z=>z.length),w[3].length]);}walk(0,[]);}return out;}
function choose(n,k){let z=1;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
function factor(n){let sum=0;for(const a of compositions(n,6)){let z=1,r=0,s=0;for(let j=0;j<3;j++){const u=a[2*j],v=a[2*j+1];z*=choose(u+v,u)*choose(r+u,u)*choose(s+v,v);r+=u;s+=v;}sum+=z;}return sum;}
function marked(n){return Array.from({length:n+1},(_,k)=>factor(k)*factor(n-k)).reduce((x,y)=>x+y,0);}
const max=Number(typeof process==="undefined"?7:process.argv[2]??7);
const C=Array.from({length:max+1},(_,i)=>core(i));
const totals=[], last=[];
for(let n=0;n<=max;n++){
const D=new Set();
for(let l=0;l<=n;l++){
const E=new Set();let marks=0;
for(let k=0;k<=n-l;k++)for(const [a,aw,y] of C[k])for(const [b,bw,by] of C[n-l-k]){
const p=[]; let t=0,ai=0,bi=0;
function valA(z){return z<y?z:z+by+l;}
function valB(z){return z<by?z+y+l:z+a.length+l;}
for(let c=0;c<3;c++){
  for(let u=0;u<aw[c];u++)p[t++]=valA(a[ai++]);
  if(c===0)for(let j=0;j<l;j++)p[t++]=y+l-1-j;
  for(let u=0;u<bw[c];u++)p[t++]=valB(b[bi++]);
}
if(new Set(p).size!==n)throw Error('invalid merge');
const key=p.join(',');D.add(key);E.add(key);marks++;
}
if(marks!==marked(n-l))throw Error('wrong marked count');
if(n===max)last.push(E.size);
}
totals.push(D.size);
}
if(max===7&&(totals.join(',')!=='1,1,2,6,24,120,712,4762'||last.join(',')!=='4468,4422,1870,325,62,13,3,1'))throw Error('finite count differs');
console.log('Distinct by size:',totals,'At final size, distinct by fixed pin length:',last);
