// Node.js portable exact checker. All naturally labelled posets n<=6.
const A=(ok,msg)=>{if(!ok)throw Error(msg)}, pop=x=>{let c=0;for(;x;x&=x-1)c++;return c};
function deck(L){let n=L.length,F=new Array((n+1)*(n+1)).fill(0);for(let I=0;I<1<<n;I++){let ideal=true,below=0;for(let j=0;j<n;j++)if(I>>j&1){if(L[j]&~I){ideal=false;break}below|=L[j]}if(ideal)F[pop(I&~below)*(n+1)+pop(I)]++}return F.join(',')}
function formula(ds){let n=ds.length,F=new Array((n+1)*(n+1)).fill(0);F[0]=1;for(let a of new Set(ds)){let g=ds.filter(x=>x===a).length,e=ds.filter(x=>x<a).length;for(let s=1;s<1<<(g+e-a);s++)if(s&((1<<g)-1))F[pop(s)*(n+1)+a+pop(s)]++}return F.join(',')}
function data(L){let n=L.length,d=L.map(pop),u=Array(n).fill(0),nested=true,free=true;for(let i=0;i<n;i++){for(let j=0;j<n;j++){if(L[j]>>i&1)u[i]++;if((L[i]&L[j])!==L[i]&&(L[i]&L[j])!==L[j])nested=false}}
for(let c=0;c<n;c++)for(let b=0;b<c;b++)if(L[c]>>b&1)for(let a=0;a<b;a++)if(L[b]>>a&1)for(let i=0;i<n;i++)if(i!==a&&i!==b&&i!==c&&![a,b,c].some(j=>(L[j]>>i&1)||(L[i]>>j&1)))free=false;
let rhs=0;for(let a of d)for(let b of d)rhs+=Math.min(a,b);A(nested===(u.reduce((s,x)=>s+x*x,0)===rhs),'detector');
return {n,d:d.sort((a,b)=>a-b),nested,free,tab:L.map((v,i)=>[pop(v),u[i]].join(':')).sort().join(',')}}
function reps(ds){let n=ds.length,S=new Set(),bounds=[0,...new Set(ds.filter(x=>x>0)),n],a=[];bounds.sort((x,y)=>x-y);
const tab=()=>a.map((x,i)=>[x,a.filter(y=>y>=i+1).length].join(':')).sort().join(',');
function rec(left){if(!left.length){S.add(tab());return}for(let x of new Set(left))if(x<a.length+1){let z=left.slice();z.splice(z.indexOf(x),1);a.push(x);rec(z);a.pop()}}rec(ds);
let swap=false;const group=i=>bounds.findIndex(x=>x>=i+1);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(group(i)!==group(j)&&ds[i]<ds[j]&&ds[j]<i+1)swap=true;A((S.size===1)===!swap,'swap iff');return S}
let count=0,interval=0,fibers=0,tables=0;
for(let n=1;n<=6;n++){let pairs=[];for(let j=0;j<n;j++)for(let i=0;i<j;i++)pairs.push([i,j]);let F=new Map(),N=new Map();
for(let mask=0;mask<1<<pairs.length;mask++){let L=Array(n).fill(0);for(let k=0;k<pairs.length;k++)if(mask>>k&1)L[pairs[k][1]]|=1<<pairs[k][0];let ok=true;for(let j=0;j<n;j++)for(let i=0;i<j;i++)if((L[j]>>i&1)&&(L[i]&~L[j]))ok=false;if(!ok)continue;count++;
let z=data(L),f=deck(L),prev=F.get(f);A(prev===undefined||prev===z.nested,'alien deck');F.set(f,z.nested);
if(!z.nested)continue;interval++;A(f===formula(z.d),'formula');let key=z.d.join(',');if(!N.has(key))N.set(key,{tabs:new Set(),semi:new Set(),d:z.d});let o=N.get(key);o.tabs.add(z.tab);if(z.free)o.semi.add(z.tab)}
for(let o of N.values()){fibers++;let S=reps(o.d);A(S.size===o.tabs.size&&[...S].every(x=>o.tabs.has(x)),'all count table classes');A(o.semi.size===1,'unique semiorder');tables+=S.size}
}
let P=[0,0,0,3,3,4],Q=[0,0,0,3,1,6];A(deck(P)===deck(Q),'explicit collision');A(data(P).free&&data(Q).free,'3+1-free');
console.log('PASS',JSON.stringify({naturallyLabelledPosets:count,intervalOrders:interval,intervalDeckFibers:fibers,intervalIsomorphismClasses:tables,sixVertexCollision:true}));
