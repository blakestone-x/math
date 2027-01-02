// Exact integer checks; no graph/eigenvalue numerical testing.
const sum=a=>a.reduce((x,y)=>x+y,0);
const assert=(b,m)=>{if(!b)throw Error(m)};
const pc=x=>{let c=0;while(x){x&=x-1;c++}return c};
function* part(d,b=d){if(!d){yield [];return}for(let j=Math.min(d,b);j>=1;j--)for(let t of part(d-j,j))yield [j,...t]}
function core(k,l,n){
 const p=Math.ceil(l/k),d=p*k-l,r=k-d,V=[],W=[];
 const add=(I,J)=>{V.push(I);W.push(J)};
 const full=Array.from({length:k},(_,i)=>i);
 if(d<p){
  const rows=Array.from({length:p},()=>[]);let t=0;
  for(let j=0;j<l;j++)for(let a=0;a<n[j];a++)rows[t++%p].push(j);
  for(let j=0;j<p;j++)add(full,rows[j]);
 }else{
  assert(r===1,'forbidden core');let j0=n.indexOf(Math.max(...n)),B=n[j0],js=[];
  for(let j=0;j<l;j++)if(j!==j0)js.push(j);
  for(let t=0;t<p-1;t++)add(full,js.slice(t*k,(t+1)*k));
  const rows=Array.from({length:B},()=>[j0]);
  for(let j=0;j<l;j++)if(j!==j0)for(let a=0;a<n[j]-1;a++)rows[a].push(j);
  let t=0;for(let row of rows){add(full.slice(t,t+row.length),row);t+=row.length}assert(t===k,'residual');
 }
 const cv=Array(k).fill(0),cw=Array(l).fill(0),cross=Array.from({length:k},()=>Array(l).fill(false));
 for(let t=0;t<V.length;t++){
  const I=V[t],J=W[t];assert(I.length===J.length&&new Set(I).size===I.length&&new Set(J).size===J.length,'row');
  for(let i of I){cv[i]++;for(let j of J)cross[i][j]=true}for(let j of J)cw[j]++;
 }
 assert(cv.every(x=>x===p)&&cw.every((x,j)=>x===n[j])&&cross.every(a=>a.every(Boolean)),'core');
}
// Independent exhaustive allocation of actual binary rows, for small equal totals.
function feasible(k,p,n){
 const full=(1<<k)-1,rem=Array(k).fill(p),V=[];
 function testW(){
  const size=V.map(pc), m=V.length;
  function right(j){
   if(j===n.length)return size.every(x=>x===0);
   const b=n[j];
   for(let s=1;s<(1<<m);s++){
    if(pc(s)!==b)continue;let u=0,ok=true;
    for(let t=0;t<m;t++)if(s>>t&1){if(!size[t]){ok=false;break}u|=V[t]}
    if(!ok||u!==full)continue;
    for(let t=0;t<m;t++)if(s>>t&1)size[t]--;
    if(right(j+1))return true;
    for(let t=0;t<m;t++)if(s>>t&1)size[t]++;
   }return false;
  }
  return right(0);
 }
 function left(lo,remaining){
  if(!remaining)return testW();
  for(let I=lo;I>=1;I--){
   let ok=true;for(let i=0;i<k;i++)if((I>>i&1)&&!rem[i]){ok=false;break}
   if(!ok)continue;
   for(let i=0;i<k;i++)if(I>>i&1)rem[i]--;
   V.push(I);if(left(I,remaining-pc(I)))return true;V.pop();
   for(let i=0;i<k;i++)if(I>>i&1)rem[i]++;
  }return false;
 }
 return left(full,k*p);
}
let a=0,b=0,c=0;
for(let k=1;k<=20;k++)for(let p=1;p<=12;p++)for(let r=1;r<=k;r++){
 const l=(p-1)*k+r;if(l<k)continue;const d=k-r,yes=r===1||d<p;
 if(yes){for(let q of part(d)){const n=q.map(x=>x+1);while(n.length<l)n.push(1);core(k,l,n);a++}}
 else{
  const m=Array(k).fill(p),n=Array(l).fill(3);n[0]=d+3;
  assert(sum(n)-2*l===sum(m)&&n.every(x=>x>=3),'arithmetic');
  assert(l-1>(p-1)*k&&d+1>p,'forced obstruction');b++;
 }
 if(k<=5&&p<=2){
  if(yes){for(let q of part(d)){const n=q.map(x=>x+1);while(n.length<l)n.push(1);assert(feasible(k,p,n),'ind yes');c++}}
  else{const n=Array(l).fill(1);n[0]=d+1;assert(!feasible(k,p,n),'ind no');c++}
 }
}
console.log({status:"PASS",positive_partition_cores:a,negative_count_pairs:b,independent_exhaustive_small:c});