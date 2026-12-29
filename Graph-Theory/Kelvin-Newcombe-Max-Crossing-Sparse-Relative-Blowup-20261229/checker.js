'use strict';
const F=[['01',1,'CBA'],['04',32,'HGDEFP'],['15',32,'IPKJ'],['23',32,'IAD'],['25',8,'EL'],['26',32,'FOJMBN'],['34',8,'LOK'],['35',32,'GNC'],['45',1,'M'],['56',1,'H']];
const miss=['02','03','05','06','12','13','14','16','24','46'];
const ord=['05','03','13','02','06','24','12','46','16','14'];
let rem=new Set(miss),width=0;
for(const e of ord){if(!rem.has(e))throw Error('order');const n=[...rem].filter(f=>f.includes(e[0])||f.includes(e[1])).length;width=Math.max(width,n);rem.delete(e);}
if(rem.size||width!==4)throw Error('width');
// all 2^11 restricted sparse subgraphs inherit bound
let subsetChecks=0;for(let mask=0;mask<(1<<ord.length);mask++){let s=ord.filter((_,i)=>mask>>i&1);for(let i=0;i<s.length;i++){const e=s[i],d=s.slice(i).filter(f=>f.includes(e[0])||f.includes(e[1])).length;if(d>4)throw Error('restriction');subsetChecks++;}}
// source weighted crossing score, independent pairs and alternative list
let cross=new Map();for(const [e,w,L] of F)for(const l of L){if(!cross.has(l))cross.set(l,[]);cross.get(l).push([e,w]);}
let score=0;for(const [l,a] of cross){if(a.length!==2||a[0][0].split('').some(c=>a[1][0].includes(c)))throw Error('invalid crossing');score+=a[0][1]*a[1][1];}
let extra=[];for(let i=0;i<F.length;i++)for(let j=i+1;j<F.length;j++){let [e,w,L]=F[i],[f,v,R]=F[j];if(e.split('').some(c=>f.includes(c)))continue;if(!L.split('').some(l=>R.includes(l)))extra.push([e,f,w*v]);}
if(score!==8160||extra.length!==7)throw Error('score');
function perms(a){if(!a.length)return [[]];return a.flatMap((v,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[v,...p]));}
// rotation constraints for K7 meeting A..M, full cyclic lists 5! per vertex.
const V=[0,1,2,3,4,5,6],D=V.map(v=>{let a=V.filter(u=>u!==v);return perms(a.slice(1)).map(p=>[a[0],...p]);});
function compare(list,start,x,y){const n=list.length,k=list.indexOf(start);return ((list.indexOf(x)-k+n)%n)<((list.indexOf(y)-k+n)%n);}
let clauses=Array.from({length:7},()=>Array.from({length:7},()=>[]));
for(const [L,[a,b]] of cross){if(L>'M')continue;const vs=(a[0]+b[0]).split('').map(Number);if(vs.includes(3)&&vs.includes(6))throw Error('missing 36 K4');
 for(let i=0;i<vs.length;i++)for(let j=i+1;j<vs.length;j++){let u=vs[i],v=vs[j];if(u>v)[u,v]=[v,u];let [x,y]=vs.filter(w=>w!==u&&w!==v);const opposite=a[0].includes(String(u))&&a[0].includes(String(v))||b[0].includes(String(u))&&b[0].includes(String(v));clauses[u][v].push([x,y,opposite]);}}
const compat=(u,v,a,b)=>{if(u>v)return compat(v,u,b,a);return clauses[u][v].every(([x,y,opp])=>(compare(a,v,x,y)!==compare(b,u,x,y))===opp);};
let nodes=0,rotSolutions=0;
function csp(ds){
 nodes++;let changed=true;
 while(changed){changed=false;for(let u=0;u<7;u++)for(let v=0;v<7;v++)if(u!==v){const L=ds[u].filter(a=>ds[v].some(b=>compat(u,v,a,b)));if(!L.length)return;if(L.length<ds[u].length){ds[u]=L;changed=true;}}}
 let u=-1;for(let i=0;i<7;i++)if(ds[i].length>1&&(u===-1||ds[i].length<ds[u].length))u=i;
 if(u===-1){rotSolutions++;return;}
 for(let a of ds[u]){let nxt=ds.slice();nxt[u]=[a];csp(nxt);}
}
csp(D);if(rotSolutions)throw Error('rotation constraint SAT');
console.log(JSON.stringify({width,subsetChecks,weightedScore:score,extra,rotationNodes:nodes,rotationSolutions:rotSolutions}));
// Exact genus-zero certificate obtained by separate exhaustive rotation search.
const cert=[0,0,0,1,0,4,0,1,1,0,1,1,1,0,0,0,0,0,0,1,1,0,1];
let inc=Array.from({length:23},()=>[]),end=[],hist=[],pairs=new Set();
for(const [l,a] of cross){let k=a.map(x=>x[0]).sort().join('|');if(pairs.has(k))throw Error('double crossing');pairs.add(k);}
for(let i=0;i<F.length;i++){
 const [e,w,L]=F[i];if(new Set(L).size!==L.length)throw Error('repeated crossing on arc');
 const path=[Number(e[0]),...L.split('').map(c=>7+c.charCodeAt(0)-65),Number(e[1])];
 for(let j=0;j+1<path.length;j++){let x=path[j],y=path[j+1],a=end.length;end.push(y,x);inc[x].push(a);inc[y].push(a+1);hist[a]=hist[a+1]=i;}
}
let opts=inc.map((a,v)=>{
 if(v<7)return perms(a.slice(1)).map(p=>[a[0],...p]);
 let x=a[0],same=a.find(y=>y!==x&&hist[y]===hist[x]),other=a.filter(y=>hist[y]!==hist[x]);
 if(same===undefined||other.length!==2||hist[other[0]]!==hist[other[1]])throw Error('crossing incidence');
 return [[x,other[0],same,other[1]],[x,other[1],same,other[0]]];
});
let rot=new Int32Array(end.length),seen=new Set(),verts=new Set([0]),todo=[0];
while(todo.length){let v=todo.pop();for(let a of inc[v])if(!verts.has(end[a])){verts.add(end[a]);todo.push(end[a]);}}
if(verts.size!==inc.length)throw Error('disconnected');
for(let v=0;v<opts.length;v++){let o=opts[v][cert[v]];if(!o)throw Error('invalid cert');for(let j=0;j<o.length;j++)rot[o[j]]=o[(j+1)%o.length];}
let faces=0;for(let a=0;a<end.length;a++){if(seen.has(a))continue;faces++;let b=a;while(!seen.has(b)){seen.add(b);b=rot[b^1];}}
if(inc.length-end.length/2+faces!==2)throw Error('not spherical');
const alt=[['L','23','45'],['N','23','56'],['P','01','45']];
let excluded=new Set();
for(const [l,e,f] of alt){const old=cross.get(l);const same=old.map(x=>x[0]).join('').split('').sort().join('')===(e+f).split('').sort().join('');const alt=extra.find(x=>x[0]===e&&x[1]===f||x[1]===e&&x[0]===f);if(!same||!alt||old[0][1]*old[1][1]-alt[2]<32)throw Error('alt');excluded.add(alt[0]+'|'+alt[1]);}
const free=extra.filter(x=>!excluded.has(x[0]+'|'+x[1])).reduce((s,x)=>s+x[2],0);
if(free!==25||score-32+free!==8153)throw Error('upper');
console.log(JSON.stringify({planarizationVertices:inc.length,edges:end.length/2,faces,freeExtra:free,upper:score-32+free,rotationCertificate:cert}));
