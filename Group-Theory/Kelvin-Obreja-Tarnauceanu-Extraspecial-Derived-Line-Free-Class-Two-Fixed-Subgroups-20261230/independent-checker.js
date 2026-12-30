'use strict';
// Independent p=3 dual-space test; exact modular arithmetic on small integers.
const p=3,N=27;
const vs=Array.from({length:N},(_,i)=>[i%3,Math.floor(i/3)%3,Math.floor(i/9)]);
const enc=v=>v.reduce((s,x,i)=>s+((x%3+3)%3)*3**i,0);
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0)%3;
const cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]].map(x=>(x%3+3)%3);
const bit=i=>1<<i;
const set=pred=>vs.reduce((m,v,i)=>pred(v)?m|bit(i):m,0);
const dim=m=>Math.round(Math.log(Array.from({length:N},(_,i)=>i).filter(i=>m&bit(i)).length)/Math.log(3));
const spaces=[1,(1<<N)-1];
for(let i=1;i<N;i++){
  let a=vs[i],L=1|bit(i)|bit(enc(a.map(x=>2*x))),H=set(v=>dot(a,v)===0);
  if(!spaces.includes(L))spaces.push(L);
  if(!spaces.includes(H))spaces.push(H);
}
let admissible=new Map();
for(const U of spaces)for(const T of spaces){
  let good=true;
  for(let i=0;i<N;i++)if(U&bit(i))for(let j=0;j<N;j++)
    if((U&bit(j))&&!(T&bit(enc(cross(vs[i],vs[j])))))good=false;
  if(good)admissible.set(`${U}/${T}`,false);
}
let count=0;
for(let a=1;a<N;a++)for(let b=1;b<N;b++)for(let c=1;c<N;c++){
  let cols=[vs[a],vs[b],vs[c]],d=dot(cols[0],cross(cols[1],cols[2]));
  if(!d)continue;
  count++;
  let mul=x=>[0,1,2].map(i=>cols.reduce((s,col,j)=>s+col[i]*x[j],0)%3);
  let P=set(v=>enc(mul(v))===enc(v)),T=set(v=>cols.every((col,j)=>dot(v,col)===d*v[j]%3));
  for(const U of spaces)
    if((U&P)===U&&dim(P)-dim(U)<=dim(T)&&admissible.has(`${U}/${T}`))
      admissible.set(`${U}/${T}`,true);
}
const result={subspaces:spaces.length,GL:count,pairs:admissible.size,misses:[...admissible.values()].filter(x=>!x).length};
console.log(JSON.stringify(result));
if(result.subspaces!==28||result.GL!==11232||result.pairs!==471||result.misses!==0)throw Error('unexpected exact census');

