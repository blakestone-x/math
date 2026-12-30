// Exact cut criterion versus rational and binary boundary-rank separation.
const sorted=a=>a.slice().sort((a,b)=>a-b), key=a=>sorted(a).join(",");
const edges=f=>[[f[0],f[1],1],[f[0],f[2],-1],[f[1],f[2],1]];
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){let t=a%b;a=b;b=t}return a};
function rankQ(rows,N){const A=rows.map(r=>r.slice());let i=0;for(let j=0;j<N&&i<A.length;j++){let a=i;while(a<A.length&&!A[a][j])a++;if(a===A.length)continue;[A[a],A[i]]=[A[i],A[a]];for(let b=i+1;b<A.length;b++)if(A[b][j]){const q=A[i][j],v=A[b][j];for(let c=j;c<N;c++)A[b][c]=q*A[b][c]-v*A[i][c];let g=0n;for(let c=j+1;c<N;c++)g=gcd(g,A[b][c]);if(g>1n)for(let c=j+1;c<N;c++)A[b][c]/=g;}i++;}return i}
function rank2(rows,N){const A=rows.map(r=>r.reduce((z,x,j)=>x%2n?z|(1n<<BigInt(j)):z,0n));let i=0;for(let j=0;j<N&&i<A.length;j++){let a=i,mask=1n<<BigInt(j);while(a<A.length&&!(A[a]&mask))a++;if(a===A.length)continue;[A[a],A[i]]=[A[i],A[a]];for(let b=i+1;b<A.length;b++)if(A[b]&mask)A[b]^=A[i];i++;}return i}
const rp=[];for(let i=0;i<5;i++){rp.push(sorted([5,i,(i+1)%5]));rp.push(sorted([i,(i+1)%5,(i+3)%5]));}
const tetra=[[0,1,2],[0,1,3],[0,2,3],[1,2,3]],bip=[[0,1,3],[1,2,3],[0,2,3],[0,1,4],[1,2,4],[0,2,4]];
const oct=[];for(let i=0;i<2;i++)for(let j=2;j<4;j++)for(let k=4;k<6;k++)oct.push([i,j,k]);
const subdiv=rp.slice(1);const f=rp[0];subdiv.push(sorted([f[0],f[1],6]),sorted([f[0],f[2],6]),sorted([f[1],f[2],6]));
let subsets=0,missing=0,zeros=0,torsion=0,free=0,allResults=[];
for(const [name,n,faces0] of [["tetra",4,tetra],["bipyramid",5,bip],["octahedron",6,oct],["RP2",6,rp],["RP2 subdivided",7,subdiv]]){
 const faces=faces0.map(sorted),E=[],em=new Map(),fm=new Map(faces.map((f,i)=>[key(f),i]));for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){em.set(key([i,j]),E.length);E.push([i,j]);}
 const N=E.length,inc=Array.from({length:N},()=>[]),boundary=f=>{const a=Array(N).fill(0n);for(const [x,y,s] of edges(f))a[em.get(key([x,y]))]=BigInt(s);return a;},B=faces.map(boundary);for(let i=0;i<faces.length;i++)for(let j=0;j<N;j++)if(B[i][j])inc[j].push([i,Number(B[i][j])]);if(inc.some(a=>a.length!==0&&a.length!==2))throw Error("not surface");
 const cuts=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++){
 const c=[i,j,k],v=boundary(c),cut=new Set();for(let e=0;e<N;e++)if(v[e])cut.add(e);const isolated=[...cut].some(e=>inc[e].length===0);let comps=[];
 if(!isolated){const adj=Array.from({length:faces.length},()=>[]);for(let e=0;e<N;e++)if(!cut.has(e)&&inc[e].length===2){const [[u,s],[w,t]]=inc[e];adj[u].push([w,-s*t]);adj[w].push([u,-s*t]);}const sign=Array(faces.length).fill(0);for(let i0=0;i0<faces.length;i0++)if(!sign[i0]){let orient=true,mask=0,vs=[i0];sign[i0]=1;for(let a=0;a<vs.length;a++){let u=vs[a];mask|=1<<u;for(const [w,s] of adj[u]){if(!sign[w]){sign[w]=s*sign[u];vs.push(w);}else if(sign[w]!==s*sign[u])orient=false;}}if(orient){const b=Array(N).fill(0n);for(const u of vs)for(let e=0;e<N;e++)b[e]+=BigInt(sign[u])*B[u][e];const idx=[...cut][0],lambda=b[idx]*v[idx];if(!b.every((x,e)=>x===lambda*v[e]))throw Error("boundary not scalar");comps.push([mask,Number(lambda)]);}}}
 cuts.push({idx:fm.get(key(c)),v,comps});
 }
 let z0=zeros,t0=torsion,f0=free;
 for(let d=0;d<(1<<faces.length);d++){subsets++;const rows=B.filter((_,i)=>!(d&(1<<i))),rq=rankQ(rows,N),r2=rank2(rows,N);for(const {idx,v,comps} of cuts){if(idx!==undefined&&!(d&(1<<idx)))continue;missing++;const labels=comps.filter(([m,l])=>!(m&d)&&l!==0).map(x=>Math.abs(x[1]));const expected=labels.includes(1)?0:labels.includes(2)?1:2;const actual=rankQ([...rows,v],N)>rq?2:rank2([...rows,v],N)>r2?1:0;if(expected!==actual)throw Error(JSON.stringify({name,d,idx,expected,actual}));if(actual===0)zeros++;else if(actual===1)torsion++;else free++;}}
 allResults.push({name,faces:faces.length,subsets:1<<faces.length,zeros:zeros-z0,torsion:torsion-t0,free:free-f0});
}
console.log(JSON.stringify({subsets,missing,zeros,torsion,free,allResults}));
