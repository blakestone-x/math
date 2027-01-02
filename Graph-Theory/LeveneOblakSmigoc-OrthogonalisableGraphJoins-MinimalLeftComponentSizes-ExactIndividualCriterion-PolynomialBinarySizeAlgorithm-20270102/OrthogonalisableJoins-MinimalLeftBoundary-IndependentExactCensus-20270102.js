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

function criterion(k,l,b){
 const p=Math.ceil(l/k),T=(p-1)*k;
 if(b.every(x=>x<=p))return true;
 for(let B=2;B<=k;B++){
  let q=new Set([0]);for(let x of b){
   let f=[];if(x===1)f=[1];else{
    if(x===B)f.push(0);
    for(let i=Math.max(1,x-B);i<=Math.min(p-1,x);i++)f.push(i);
   }
   const z=new Set();for(let c of q)for(let i of f)if(c+i<=T)z.add(c+i);
   q=z;
  }if(q.has(T))return true;
 }return false;
}
function endpointDP(k,n){
 const l=n.length,p=Math.ceil(l/k),S=p*k,T=(p-1)*k,d=S-l;
 const lo=n.map(x=>Math.max(1,x-2)),hi=n.map(x=>Math.min(p,x));
 if(lo.every((x,j)=>x<=hi[j])&&sum(lo)<=S&&sum(hi)>=S)return true;
 for(let B=2;B<=k;B++){
  let q=new Set([0]);for(let x of n){
   let opts=[];
   for(let b=Math.max(1,x-2);b<=Math.min(x,d+1);b++){
    if(b===1)opts.push([b,1]);else{
     if(b===B)opts.push([b,0]);for(let f=Math.max(1,b-B);f<=Math.min(p-1,b);f++)opts.push([b,f]);
    }
   }
   const z=new Set();
   for(let a of q){let b0=Math.floor(a/(T+1)),f0=a%(T+1);for(let [b,f] of opts)if(b0+b<=S&&f0+f<=T)z.add((b0+b)*(T+1)+f0+f)}
   q=z;
  }
  if(p>=2&&q.has(S*(T+1)+T))return true;
 }return false;
}
let cores=0,endpoints=0,yes=0,no=0;
for(let k=1;k<=5;k++)for(let p=1;p<=2;p++)for(let r=1;r<=k;r++){
 const l=(p-1)*k+r;if(l<k)continue;const d=k-r;
 let truth=new Map(),nset=new Set();
 for(let q of part(d)){
  let b=q.map(x=>x+1);while(b.length<l)b.push(1);
  let good=feasible(k,p,b);assert(good===criterion(k,l,b),'core mismatch');truth.set(b.join(','),good);cores++;good?yes++:no++;
  // all sorted original endpoint extensions of this reduced core
  function add(j,n){if(j===l){nset.add(n.slice().sort((i,j)=>j-i).join(','));return}
   for(let e=0;e<=2;e++){n.push(b[j]+e);add(j+1,n);n.pop()}
  }add(0,[]);
 }
 // Endpoint enumeration independent of f or row test, using exhaustive core cache.
 for(let key of nset){
  const n=key.split(',').map(Number);let good=false;
  function choose(j,a,total){
   if(total>p*k||total+(l-j)>p*k)return;
   if(j===l){if(total===p*k){const z=a.slice().sort((i,j)=>j-i).join(',');assert(truth.has(z),'missing core');if(truth.get(z))good=true}return}
   for(let b=Math.max(1,n[j]-2);b<=n[j]&&!good;b++){a.push(b);choose(j+1,a,total+b);a.pop()}
  }choose(0,[],0);
  assert(good===endpointDP(k,n),'endpoint mismatch');endpoints++;
 }
}
console.log({status:"PASS",cores,yes,no,endpoints});