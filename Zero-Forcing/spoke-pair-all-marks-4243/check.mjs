// Replay the distinct-site binary gap bases for m=3,5,7.
// The analytic proof also permits repeated sites and all odd m.
const plus=(u,v)=>Array.from({length:Math.max(u.length,v.length)},(_,i)=>(u[i]??0)+(v[i]??0));
const shift=(u,k)=>Array(k).fill(0).concat(u);
const times=(u,v)=>u.reduce((w,c,i)=>plus(w,shift(v.map(a=>a*c),i)),[]);
const p=[[1],[1,1]];
for(let i=2;i<=15;i++)p[i]=plus(p[i-1],shift(p[i-2],1));
function* perms(a){if(!a.length)yield [];else for(let i=0;i<a.length;i++)for(const r of perms(a.filter((_,j)=>j!==i)))yield [a[i],...r];}
let count=0;
for(const m of [3,5,7])for(let mask=0;mask<(1<<(m+1));mask++){
  const gaps=Array.from({length:m+1},(_,i)=>(mask>>i)&1), n=m+gaps.reduce((x,y)=>x+y);
  const w=[gaps[0]];
  for(let i=1;i<m;i++)w.push(w.at(-1)+1+gaps[i]);
  const q=Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>{
    if(i===j)return [0];
    const a=w[Math.min(i,j)],b=w[Math.max(i,j)];
    return times(times(p[a],p[b-a-1]),p[n-1-b]);
  }));
  for(const r of perms(Array.from({length:m-1},(_,i)=>i+1))){
    const v=[0,...r];let total=[];
    for(let i=0;i<m;i++)total=plus(total,q[v[i]][v[(i+1)%m]]);
    if(p[n-1].some((x,i)=>x>(total[i]??0)))throw Error(JSON.stringify({m,mask,v}));
    count++;
  }
}
if(count!==185888)throw Error(count);
console.log(count);
