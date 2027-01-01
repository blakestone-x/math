/* Exact finite diagnostic, Node.js or V8; integer-only.
   No theorem depends on this diagnostic. */
function assert(x,msg){if(!x)throw Error(msg)}
function triangles(n,arcs){
 const set=new Set(arcs.map(([a,b])=>a*n+b)), ans=[];
 for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++){
   for(const t of [[a,b,c],[a,c,b]]){
    let e=t.map((x,j)=>x*n+t[(j+1)%3]);if(e.every(x=>set.has(x)))ans.push(e);
   }
 }return ans;
}
function graph(ts){return ts.map((x,i)=>ts.map((y,j)=>i!==j&&x.some(a=>y.includes(a))))}
function prefixRunRoot(m,rs){
 const R=rs.reduce((a,b)=>a+b,0),n=m+R;
 let e=[],hinge=[],leaf=m;
 for(let j=0;j<m;j++){for(let h=0;h<rs[j];h++){hinge.push(j);e.push([j,leaf++])}hinge.push(j);e.push([j,(j+1)%m])}
 let sign=1,dir=[],faces=[],arcs=[];
 for(let i=0;i<n;i++){let [a,b]=e[i];dir.push(sign===1?[a,b]:[b,a]);if(hinge[i]===hinge[(i+1)%n])sign=-sign}
 assert(sign===1,"parity root");
 arcs=dir.map(a=>a.slice());
 for(let i=0;i<n;i++){
  const a=dir[(i+n-1)%n],b=dir[i],c=hinge[i];
  let tail,head;
  if(a[1]===c&&b[0]===c){tail=b[1];head=a[0]}else{
    assert(b[1]===c&&a[0]===c,"opposite sign");
    tail=a[1];head=b[0]
  }
  arcs.push([tail,head]);faces.push([(i+n-1)%n,i,n+i]);
 }
 let ord=new Set(arcs.map(([a,b])=>a*n+b)),unord=new Set(arcs.map(([a,b])=>Math.min(a,b)*n+Math.max(a,b)));
 let good=ord.size===2*n, oriented=unord.size===2*n;
 return {n,arcs,faces,good,oriented,hinge,e};
}
let polygonCount=0;
function enumerateRuns(m,k,a=[]){
 if(a.length===m-1){
   const rs=a.concat(k),R=rs.reduce((x,y)=>x+y,0),n=m+R;
   if(n<5||R%2)return;
   let q=prefixRunRoot(m,rs),pos=rs.every(x=>x>0),z=rs.filter(x=>x===0).length;
   let expected=m>=5||pos||(z===1&&rs.filter(x=>x!==0).every(x=>x%2===1));
   let expectedOriented=m>=5||pos;
   assert(q.good===expected,"run collision");
   assert(q.oriented===expectedOriented,"run orientation");
   if(q.good){
     let ts=q.faces.map(f=>f.map(i=>q.arcs[i][0]*n+q.arcs[i][1]));
     let mat=graph(ts);
     assert(mat.every((row,i)=>row.every((x,j)=>x===(j===(i+1)%n||j===(i+n-1)%n))),"root selected cycle");
     const all=triangles(n,q.arcs);
     assert(ts.every(t=>all.some(u=>t.every(a=>u.includes(a)))),"selected actual cycles");
   }polygonCount++;return;
 }
 for(let x=0;x<=k;x++)enumerateRuns(m,k-x,a.concat(x));
}
for(let m=3;m<=13;m+=2)for(let R=0;R<=15-m;R+=2)enumerateRuns(m,R);
function inverse(H){
 const n=H.length, cs=[], seen=new Set();
 for(let v=0;v<n;v++)for(let u=v+1;u<n;u++)if(H[v][u]){
   let c=[v,u];for(let x=0;x<n;x++)if(H[v][x]&&H[u][x])c.push(x);
   if(c.some(x=>c.some(y=>x!==y&&!H[x][y])))return [false,false];
   c.sort((x,y)=>x-y);let key=c.join(",");if(!seen.has(key)){seen.add(key);cs.push(c)}
 }
 let A=Array.from({length:n},()=>[]);
 cs.forEach((c,i)=>c.forEach(v=>A[v].push(i)));
 let d=cs.length;
 for(let v=0;v<n;v++){if(A[v].length>3)return [false,false];while(A[v].length<3)A[v].push(d++)}
 let digraph=false,oriented=false;
 for(let s=0;s<2**n;s++){
  const pa=Array.from({length:2*d},(_,x)=>x);
  function find(x){while(pa[x]!==x){pa[x]=pa[pa[x]];x=pa[x]}return x}
  function merge(a,b){pa[find(a)]=find(b)}
  for(let v=0;v<n;v++){
   let [a,b,c]=A[v];if((s>>v)&1)[b,c]=[c,b];
   merge(2*a+1,2*b);merge(2*b+1,2*c);merge(2*c+1,2*a);
  }
  let arc=Array.from({length:d},(_,i)=>[find(2*i),find(2*i+1)]);
  if(arc.some(([a,b])=>a===b))continue;
  let z=new Map(arc.map(([a,b],i)=>[a*(2*d)+b,i]));
  if(z.size!==d)continue;
  const ts=triangles(2*d,arc).map(t=>t.map(e=>z.get(e)).sort((x,y)=>x-y).join(",")).sort();
  const prescribed=A.map(t=>t.slice().sort((x,y)=>x-y).join(",")).sort();
  if(ts.join(";")!==prescribed.join(";"))continue;
  digraph=true;
  if(!arc.some(([a,b])=>z.has(b*(2*d)+a)))oriented=true;
  if(oriented)break;
 }
 return [digraph,oriented];
}
let testedD=0,testedO=0,oddWitness=0,cache=new Map();
function check(n,arcs,isOriented){
 const ts=triangles(n,arcs),H=graph(ts),h=H.length;
 let key=h+":"+H.map(r=>r.map(x=>x?1:0).join("")).join("");
 if(!cache.has(key))cache.set(key,inverse(H));let inv=cache.get(key);
 assert(inv[0]&&(!isOriented||inv[1]),"inverse actual graph");
 // Exhaustively check odd-cycle witnesses; h<=8 for n=4, <=5 oriented n=5.
 for(let t=0;t<2**h;t++){
  const vs=Array.from({length:h},(_,i)=>i).filter(i=>(t>>i)&1),l=vs.length;
  if(l<5||l%2===0||!vs.every(i=>vs.filter(j=>H[i][j]).length===2))continue;
  let cycle=[vs[0]],last=-1;
  while(true){let v=cycle[cycle.length-1],u=vs.find(j=>H[v][j]&&j!==last);
    if(u===cycle[0])break;
    if(cycle.includes(u))throw Error("bad traversal");
    last=v;cycle.push(u);
  }
  if(cycle.length!==l)continue;
  oddWitness++;
  let e=cycle.map((v,i)=>ts[v].find(a=>ts[cycle[(i+1)%l]].includes(a)));
  let ends=e.map(a=>[Math.floor(a/n),a%n]),c=ends.map((x,i)=>x.find(a=>ends[(i+l-1)%l].includes(a)));
  // Rotate so start follows a move; then count repeats per hinge.
  let start=Array.from({length:l},(_,i)=>i).find(i=>c[(i+l-1)%l]!==c[i]);assert(start!==undefined,"some move");
  let rs=[],count=0;
  for(let j=0;j<l;j++){let i=(start+j)%l;if(c[i]===c[(i+1)%l])count++;else{rs.push(count);count=0}}
  assert(count===0&&rs.length%2===1,"hole parity");
  let q=prefixRunRoot(rs.length,rs);assert(q.good&&(!isOriented||q.oriented),"hole root admissible");
 }
}
for(let n=1;n<=4;n++){
 let slots=[];for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(a!==b)slots.push([a,b]);
 for(let m=0;m<2**slots.length;m++){check(n,slots.filter((_,i)=>(m>>i)&1),false);testedD++}
}
for(let n=1;n<=5;n++){
 let pairs=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)pairs.push([a,b]);
 for(let m=0;m<3**pairs.length;m++){
  let q=m,arcs=[];for(const [a,b] of pairs){let x=q%3;q=Math.floor(q/3);if(x===1)arcs.push([a,b]);if(x===2)arcs.push([b,a])}
  check(n,arcs,true);testedO++;
 }
}
console.log(JSON.stringify({polygonCount,testedD,testedO,distinctLabeledOverlapGraphs:cache.size,oddWitness,passed:true}));
