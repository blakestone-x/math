const L=[[1],[2,1],[3,2,1],[2,3,1]], key=p=>p.join(","), Lset=new Set(L.map(key));
const D=[[[]]], nmax=9;
for(let n=1;n<=nmax;n++) { D[n]=[]; for(let l of L) if(l.length<=n)for(const p of D[n-l.length]) D[n].push([...p,...l.map(x=>x+p.length)]); }
function norm(p){const s=p.slice().sort((a,b)=>a-b);return p.map(x=>s.indexOf(x)+1)}
function inf(q,bs){return bs.flatMap((b,i)=>b.map(x=>x+bs.reduce((a,c,j)=>a+(q[j]<q[i]?c.length:0),0)))}
function choices(n,k,cb,a=[]){if(!k){if(!n)cb(a);return}for(let i=0;i<=n;i++)for(let p of D[i]) choices(n-i,k-1,cb,[...a,p]);}
function tree(p){
 if(p.length===1)return {t:"L",p};
 const n=p.length;
 for(let t of ["S","K"]){
  let mx=0,mn=n+1,cs=[0];
  for(let j=0;j<n-1;j++){mx=Math.max(mx,p[j]);mn=Math.min(mn,p[j]);if(t==="S"?mx===j+1:mn===n-j)cs.push(j+1)}
  if(cs.length>1){cs.push(n);const b=cs.slice(1).map((end,j)=>tree(norm(p.slice(cs[j],end))));return {t,b,p,q:t==="S"?b.map((_,i)=>i+1):b.map((_,i)=>b.length-i)}}
 }
 const all=[];for(let i=0;i<n;i++){let mx=0,mn=n+1;for(let j=i;j<n;j++){mx=Math.max(mx,p[j]);mn=Math.min(mn,p[j]);if(mx-mn===j-i&&(i!==0||j!==n-1))all.push([i,j]);}}
 const intervals=all.filter(([i,j])=>!all.some(([a,b])=>a<=i&&j<=b&&(a<i||j<b)));
 const b=intervals.map(([i,j])=>tree(norm(p.slice(i,j+1))));
 if(b.length<4||intervals.reduce((s,[i,j])=>s+j-i+1,0)!==n)throw Error("bad simple partition "+p);
 return {t:"Q",b,p,q:norm(intervals.map(([i])=>p[i]))};
}
function compress(t,slots){
 if(t.t==="L")return [[1],[{len:1,ds:[0]}]];
 let ps=[],ss=[];
 if(t.t==="S"){
  let w=[];
  const flush=()=>{const len=w.reduce((s,p)=>s+p.length,0);ps.push([1]);ss.push([{len,ds:w.flatMap(p=>p.map((x,i)=>x-i-1))}]);slots.push(w);w=[];};
  for(const b of t.b){if(Lset.has(key(b.p)))w.push(b.p);else{flush();const [q,a]=compress(b,slots);ps.push(q);ss.push(a)}}
  flush();return [inf(ps.map((_,i)=>i+1),ps),ss.flat()];
 }
 for(const b of t.b){const [q,a]=compress(b,slots);ps.push(q);ss.push(a)}
 return [inf(t.q,ps),ss.flat()]
}
const type=t=>[Number(t===0),Number(t>0),Number(t%3===0),Number(t<=-2&&t%2===0)];
const add=(a,b)=>a.map((x,i)=>x+b[i]);
let total=0,maxStub=0,stat=0;
for(let n=1;n<=nmax;n++){
 const ps=new Map();
 for(const q of [[2,4,1,5,3],[1,3,5,2,4]])choices(n,q.length,b=>{const p=inf(q,b);ps.set(key(p),p)});
 for(const p of ps.values()){
  const s=[];const [q,a]=compress(tree(p),s);maxStub=Math.max(maxStub,q.length);
  const ss=a.map(b=>b.ds.length);if(ss.some((x,i)=>x!==a[i].len))throw Error("length");
  let got=[0,0,0,0],exact=[0,0,0,0];
  for(let i=0;i<a.length;i++){
   let d=0;
   for(let j=0;j<a.length;j++){if(q[j]<q[i])d+=a[j].len;if(j<i)d-=a[j].len;}
   for(const t of a[i].ds)got=add(got,type(t+d));
  }
  const rebuilt=inf(q,a.map(b=>b.ds.map((d,i)=>d+i+1)));if(key(rebuilt)!==key(p))throw Error("round trip "+p);
  for(let i=0;i<p.length;i++)exact=add(exact,type(p[i]-i-1));
  if(key(got)!==key(exact))throw Error("marks "+p);
  stat+=got.reduce((x,y)=>x+y,0);
 }
 total+=ps.size;
}
console.log({nmax,total,maxStub,stat});