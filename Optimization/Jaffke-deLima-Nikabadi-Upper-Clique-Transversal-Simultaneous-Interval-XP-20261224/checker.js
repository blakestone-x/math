function testUCT(A,d){
 const n=A.length,m=1<<n; let adj=Array(n).fill(0);
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if((A[i][2]&A[j][2])&&Math.max(A[i][0],A[j][0])<Math.min(A[i][1],A[j][1])){adj[i]|=1<<j;adj[j]|=1<<i}
 const vertices=mask=>Array.from({length:n},(_,i)=>i).filter(i=>mask>>i&1);
 const clique=mask=>vertices(mask).every(i=>(mask&~(1<<i)&~adj[i])===0);
 const maximal=mask=>vertices((m-1)^mask).every(i=>(adj[i]&mask)!==mask);
 let K=[];for(let s=1;s<m;s++)if(clique(s)&&maximal(s))K.push(s)
 let isolated=0,weight0=0;for(let i=0;i<n;i++)if(adj[i]===0){isolated|=1<<i;weight0+=A[i][3]}
 let C=K.filter(k=>!(k&isolated));
 const E=[...new Set(A.flatMap(a=>[a[0],a[1]]))].sort((a,b)=>a-b), cells=[];
 for(let q=0;q+1<E.length;q++){let x=(E[q]+E[q+1])/2;let active=0;for(let i=0;i<n;i++)if(!(isolated>>i&1)&&A[i][0]<x&&x<A[i][1]) active|=1<<i;cells.push(active)}
 let generated=new Map();for(let t=0;t<cells.length;t++){let active=cells[t];let types=[...new Set(vertices(active).map(i=>A[i][2]))];let lim=1<<types.length;for(let b=1;b<lim;b++){let ts=types.filter((_,j)=>b>>j&1);if(ts.some((x,i)=>ts.slice(i+1).some(y=>!(x&y))))continue;let k=vertices(active).reduce((s,i)=>s|(ts.includes(A[i][2])?1<<i:0),0);if(maximal(k)&&!generated.has(k))generated.set(k,t)}}
 if(generated.size!==C.length||C.some(k=>!generated.has(k)))throw Error("clique mismatch");
 const bestBrute={w:-Infinity,c:0}; for(let s=0;s<m;s++){if((s&isolated)!==isolated||K.some(k=>!(k&s)))continue;let witness=0;for(let k of K){let z=k&s;if(z&&!(z&(z-1)))witness|=z}if(witness!==s)continue;bestBrute.c++;bestBrute.w=Math.max(bestBrute.w,vertices(s).reduce((w,i)=>w+A[i][3],0))}
 const widthCap=s=>{let c=new Map();for(let i of vertices(s)){let ty=A[i][2],v=(c.get(ty)||0)+1;if(v>2)return false;c.set(ty,v)}return true};
 let states=new Map([["0,0",{s:0,p:0,w:weight0,c:1}]]),prev=0;
 function put(M,s,p,w,c){let key=`${s},${p}`,x=M.get(key);if(x){x.w=Math.max(x.w,w);x.c+=c}else M.set(key,{s,p,w,c})}
 for(let t=0;t<=cells.length;t++){let next=t<cells.length?cells[t]:0,leaving=prev&~next,entering=next&~prev;
 let N=new Map();for(let a of states.values())if(!(a.s&leaving&~a.p))put(N,a.s&~leaving,a.p&~leaving,a.w,a.c);states=N;
 for(let i of vertices(entering)){let z=1<<i;N=new Map();for(let a of states.values()){put(N,a.s,a.p,a.w,a.c);if(widthCap(a.s|z))put(N,a.s|z,a.p,a.w+A[i][3],a.c)}states=N}
 for(let [k,t0] of generated)if(t0===t){N=new Map();for(let a of states.values()){let z=a.s&k;if(z)put(N,a.s,a.p|(!(z&(z-1))?z:0),a.w,a.c)}states=N}
 prev=next;
 }
 let actual=states.get("0,0");if(!actual||actual.w!==bestBrute.w||actual.c!==bestBrute.c)throw Error(JSON.stringify({A,bestBrute,actual}));
 return bestBrute.c;
}

function testTreeUCT(host,A,d){
 let m=host.length,n=A.length,lim=1<<n;const verts=b=>Array.from({length:n},(_,i)=>i).filter(i=>b>>i&1);
 let adj=Array(n).fill(0);
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if((A[i][1]&A[j][1])&&(A[i][0]&A[j][0])){adj[i]|=1<<j;adj[j]|=1<<i}
 const maximal=b=>verts((lim-1)^b).every(i=>(adj[i]&b)!==b);
 let K=[];for(let b=1;b<lim;b++)if(verts(b).every(i=>(b&~(1<<i)&~adj[i])===0)&&maximal(b))K.push(b);
 let isolated=0,w0=0;for(let i=0;i<n;i++)if(!adj[i]){isolated|=1<<i;w0+=A[i][2]}
 let bags=Array(m).fill(0);for(let t=0;t<m;t++) for(let i=0;i<n;i++)if(!(isolated>>i&1)&&(A[i][0]>>t&1)) bags[t]|=1<<i;
 let gen=new Map(),local=Array.from({length:m},()=>[]);
 for(let t=0;t<m;t++){let types=[...new Set(verts(bags[t]).map(i=>A[i][1]))];for(let b=1;b<(1<<types.length);b++){let ts=types.filter((_,j)=>b>>j&1);if(ts.some((x,i)=>ts.slice(i+1).some(y=>!(x&y))))continue;let k=verts(bags[t]).reduce((z,i)=>z|(ts.includes(A[i][1])?1<<i:0),0);if(maximal(k)&&!gen.has(k)){gen.set(k,t);local[t].push(k)}}}
 let C=K.filter(k=>!(k&isolated));if(gen.size!==C.length||C.some(k=>!gen.has(k)))throw Error("clique mismatch");
 let leaf=m===1?1:host.filter(x=>x.length===1).length;
 const cap=s=>{let c=new Map();for(let i of verts(s)){let ty=A[i][1],v=(c.get(ty)||0)+1;if(v>leaf)return false;c.set(ty,v)}return true};
 function put(M,s,p,w,c){let key=`${s},${p}`,x=M.get(key);if(x){x.w=Math.max(x.w,w);x.c+=c}else M.set(key,{s,p,w,c})}
 function dp(t,parent){let states=new Map(),bag=bags[t];for(let s=bag;;s=(s-1)&bag){if(cap(s)&&local[t].every(k=>s&k)){let p=0;for(let k of local[t]){let z=s&k;if(!(z&(z-1)))p|=z}let w=verts(s&~(parent===-1?0:bags[parent])).reduce((z,i)=>z+A[i][2],0);put(states,s,p,w,1)}if(s===0)break}
 for(let child of host[t])if(child!==parent){let ch=dp(child,t),N=new Map();for(let a of states.values())for(let b of ch.values()){if((a.s&bags[child])!==(b.s&bag))continue;if(b.s&~bag&~b.p)continue;put(N,a.s,a.p|(b.p&bag),a.w+b.w,a.c*b.c)}states=N}
 return states}
 let states=dp(0,-1),actual={w:-Infinity,c:0};for(let a of states.values())if(a.s===a.p){actual.w=Math.max(actual.w,a.w+w0);actual.c+=a.c}
 let brute={w:-Infinity,c:0};for(let s=0;s<lim;s++){if((s&isolated)!==isolated||K.some(k=>!(k&s)))continue;let p=0;for(let k of K){let z=k&s;if(!(z&(z-1)))p|=z}if(p!==s)continue;brute.c++;brute.w=Math.max(brute.w,verts(s).reduce((z,i)=>z+A[i][2],0))}
 if(actual.w!==brute.w||actual.c!==brute.c)throw Error(JSON.stringify({host,A,actual,brute}));
 return brute.c;
}

// Run with Node.js or any standard JavaScript interpreter. All arithmetic is exact for these small instances.
let rng=271828,rand=q=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng%q};
let tests=0,certs=0;const choices=[];
for(let l=0;l<4;l++)for(let r=l+1;r<4;r++)for(let ty=0;ty<4;ty++)choices.push([l,r,ty,(ty*3+l-r)%7]);
for(let a of choices)for(let b of choices)for(let c of choices){certs+=testUCT([a,b,c],2);tests++}
for(let i=0;i<3000;i++){let n=2+rand(9),d=1+rand(3),A=[];for(let j=0;j<n;j++){let l=rand(7),r=l+1+rand(8-l),ty=rand(1<<d),w=rand(21)-10;A.push([l,r,ty,w])}certs+=testUCT(A,d);tests++}
console.log("Path",tests,certs); // Expected 16824 41793
let seed=456789;function r(q){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%q}
tests=3000;certs=0;
for(let i=0;i<tests;i++){let m=1+r(8),host=Array.from({length:m},()=>[]);for(let j=1;j<m;j++){let p=r(j);host[p].push(j);host[j].push(p)}let n=1+r(10),d=1+r(3),A=[];for(let j=0;j<n;j++){let mask=1<<r(m),steps=r(m);for(let z=0;z<steps;z++){let nd=[];for(let k=0;k<m;k++)if(mask>>k&1)for(let v of host[k])if(!(mask>>v&1))nd.push(v);if(nd.length)mask|=1<<nd[r(nd.length)]}A.push([mask,r(1<<d),r(21)-10])}certs+=testTreeUCT(host,A,d)}
console.log("Tree",tests,certs); // Expected 3000 10694
