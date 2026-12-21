// Run with Node.js; no dependencies.
const add=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n));
const z=a=>[0n,...a];
const P=new Map([[-1,[1n]],[0,[1n]]]);
for(let i=1;i<=141;i++)P.set(i,add(P.get(i-1),z(P.get(i-2))));
function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);a.forEach((x,i)=>b.forEach((y,j)=>c[i+j]+=x*y));return c;}
let bands=0,subsets=0;
for(let m=2;m<=140;m++)for(let j=2;j<=m&&m-j>=j-2;j+=2){
  const t=m-j,a=mul(P.get(j-1),P.get(t)),b=z(mul(P.get(j-2),P.get(t-1)));
  if(b.some((v,i)=>v>(a[i]??0n)))throw Error("path "+[m,j]);bands++;
}
for(let b=3;b<=19;b+=2){
  const c=Array((b-1)/2+1).fill(0),I=[];
  for(let x=0;x<1<<b;x++){
    if((x&(x<<1))||((x&1)&&(x>>(b-1))))continue;
    const k=x.toString(2).replaceAll("0","").length;c[k]++;I.push([x,k]);
  }
  const ev=[];for(let i=0;i<=(b+1)/2;i+=2)ev.push(i);
  for(let r=0;r<1<<ev.length;r++){
    let mask=0,n=0;for(let i=0;i<ev.length;i++)if(r>>i&1){mask+=1<<ev[i];n++;}
    const d=Array(c.length).fill(0);
    for(const [x,k]of I)if(!(x&mask))d[k]++;
    if(c.some((v,i)=>d[i]*2**n<v))throw Error("cycle "+[b,mask]);subsets++;
  }
}
function test(q){
  const N=44*q,A=Array.from({length:N},()=>new Set);
  function put(a,b){if(a===b||A[a].has(b))throw Error("duplicate");A[a].add(b);A[b].add(a);}
  for(let c=0;c<4*q;c++)for(let j=0;j<11;j++)put(11*c+j,11*c+(j+1)%11);
  const edges=[];for(let i=0;i<q;i++)edges.push([i,(i+1)%q]);for(let i=0;i<q;i++)edges.push([i,q+i]);
  const inc=Array(2*q).fill(0);
  for(let k=0;k<2*q;k++){
    const base=11*(2*q+k);
    for(let j=0;j<2;j++){const r=edges[k][j];put(base+j,11*r+2*inc[r]++);}
    for(let j=3;j<=6;j++)put(base+j,base+j+4);
    if(k%2===1)put(base+2,base+2-11);
  }
  for(let k=0;k<2*q;k++){
    const other=Array.from({length:11},(_,i)=>i).filter(i=>i%2!==0||i>=2*inc[k]);
    for(let j=0;j<other.length/2;j++)put(11*k+other[j],11*k+other[j+other.length/2]);
  }
  for(let u=0;u<N;u++){
    if(A[u].size!==3)throw Error("degree");
    for(const v of A[u])for(const w of A[v])if(A[w].has(u))throw Error("triangle");
  }
  let four=false;
  for(let i=0;i<N&&!four;i++)for(const j of A[i])for(const k of A[j])
    if(k!==i)for(const l of A[k])if(l!==j&&A[l].has(i))four=true;
  if(!four)throw Error("four-cycle");
  for(let k=q;k<2*q;k++){
    const cuts=[];for(let v=11*k;v<11*k+11;v++)for(const w of A[v])if(Math.floor(w/11)!==k)cuts.push([v,w]);
    if(cuts.length!==1)throw Error("leaf");
  }
  const s=new Set([0]),queue=[0];
  while(queue.length)for(const v of A[queue.pop()])if(!s.has(v)){s.add(v);queue.push(v);}
  if(s.size!==N)throw Error("connectivity");
}
for(let q=3;q<=150;q++)test(q);
if(bands!==2485||subsets!==184)throw Error("unexpected case count");
console.log({pathPairs:bands,oddMarkSubsets:subsets,cubicExamples:148});
