// Exact author-side local-generator certificate. Node.js or JS engine; no external deps.
function graph(n,edges,name){const a=Array.from({length:n},()=>[]);for(const [i,j] of edges){if(i===j||a[i].includes(j))throw Error("bad edge");a[i].push(j);a[j].push(i)}return {a,name}}
const graphs=[];
for(let n=4;n<=10;n++)graphs.push(graph(n,Array.from({length:n},(_,i)=>[i,(i+1)%n]),"cycle"+n));
for(let d=2;d<=5;d++)graphs.push(graph(2*d,Array.from({length:d*d},(_,i)=>[Math.floor(i/d),d+i%d]),"K"+d+","+d));
graphs.push(graph(8,Array.from({length:8},(_,i)=>[0,1,2].filter(b=>!(i&(1<<b))).map(b=>[i,i|(1<<b)])).flat(),"cube3"));
graphs.push(graph(10,[...Array.from({length:5},(_,i)=>[i,(i+1)%5]),...Array.from({length:5},(_,i)=>[i,5+i]),...Array.from({length:5},(_,i)=>[5+i,5+(i+2)%5])],"Petersen"));
graphs.push(graph(14,Array.from({length:7},(_,i)=>[0,1,3].map(t=>[i,7+(i+t)%7])).flat(),"Heawood"));
let total=0;
function assert(x,msg){if(!x)throw Error(msg)}
for(const {a,name} of graphs){
 const n=a.length,d=a[0].length,q=d-1, size=1<<n;
 assert(a.every(x=>x.length===d),name+" regular");
 for(let v=0;v<n;v++)for(const w of a[v])for(const x of a[w])if(x!==v)assert(!a[v].includes(x),name+" triangle-free");
 const path3=[];
 for(let i=0;i<n;i++)for(const j of a[i])for(const k of a[j])if(k!==i)for(const l of a[k])if(l!==j){
  assert(new Set([i,j,k,l]).size===4,name+" simple length3");path3.push([i,l]);
 }
 const M=Array.from({length:n},()=>Array(n).fill(0));
 for(const [i,l] of path3)M[i][l]++;
 let A3=Array.from({length:n},()=>Array(n).fill(0));
 for(let i=0;i<n;i++)for(const j of a[i])for(const k of a[j])for(const l of a[k])A3[i][l]++;
 function cycles(v,k){let ct=0;function dfs(path){if(path.length===k){if(a[path[path.length-1]].includes(v))ct++;return}
   for(const w of a[path[path.length-1]])if(!path.includes(w))dfs([...path,w])}
   dfs([v]);return ct;
 }
 for(let v=0;v<n;v++){
  for(let w=0;w<n;w++)assert(M[v][w]===A3[v][w]-(2*d-1)*Number(a[v].includes(w)),name+" D3");
  const b0=a[v].reduce((s,w)=>s+M[v][w],0);
  const b1=a[v].reduce((s,w)=>s+a[w].reduce((t,j)=>t+M[v][j],0),0);
  assert(b0===cycles(v,4),name+" c4");
  assert(b1===cycles(v,5),name+" c5");
 }
 const metrics=new Array(size);
 for(let s=0;s<size;s++){
  let N=0,P1=0,P2=0,T=0,C3=0,P3=0;
  const k=new Array(n);
  for(let v=0;v<n;v++){
   const on=(s>>v)&1, t=a[v].reduce((sum,w)=>sum+((s>>w)&1),0);k[v]=t;
   N+=on;P1+=on*t;P2+=t*(t-1);T+=on*t*(t-1);C3+=t*(t-1)*(t-2);
  }
  for(const [i,l] of path3)P3+=((s>>i)&1)*((s>>l)&1);
  metrics[s]={N,P1,P2,T,H:P2-T,C3,P3,k};
 }
 for(const [num,den] of [[1,1],[2,q+3],[1,q+1]]){
  for(let s=0;s<size;s++){
   const m=metrics[s], L={N:0,P1:0,P2:0,T:0,H:0,C3:0};
   for(let v=0;v<n;v++){
    const on=(s>>v)&1, rate=on?den:num*m.k[v], next=metrics[s^(1<<v)];
    for(const key in L)L[key]+=rate*(next[key]-m[key]);
   }
   const fail=(tag)=>name+" mask "+s+" rate "+num+"/"+den+" "+tag;
   assert(L.N===(d*num-den)*m.N-num*m.P1,fail("LN"));
   assert(L.P1===-2*(den+num)*m.P1+2*num*d*m.N+2*num*m.H,fail("LP1"));
   // 2(den+num)*den L F for a=num/(den+num).
   assert(2*(den+num)*L.N-num*L.P1===2*den*(q*num-den)*m.N-2*num*num*m.H,fail("LF"));
   const R2=L.P2+2*den*m.P2-2*num*(q*m.P1-m.T);
   assert(R2>=0&&R2<=2*num*m.P3,fail("LP2 bound"));
   const RT=L.T+3*den*m.T-2*num*(q*m.P1-m.T);
   assert(RT>=0&&RT<=2*num*m.P3+2*num*m.H+num*m.C3,fail("LT bound"));
   assert(L.C3<=-3*den*m.C3+3*num*d*m.P2+3*num*q*m.P3,fail("LC3 bound"));
   total++;
  }
 }
}
console.log("PASS "+graphs.length+" triangle-free regular graphs, "+total+" configuration/rate combinations; path and short-cycle coefficients all exact");