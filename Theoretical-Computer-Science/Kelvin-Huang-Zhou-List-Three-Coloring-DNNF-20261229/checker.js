"use strict";
let seed=1449; const rnd=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
const stats={fixtures:0,partialColorings:0,states:0,trials:0,andChecks:0,rootModels:0,bruteModels:0,minChecks:0,cardinalityChecks:0,weightedChecks:0,comparatorCases:0,comparatorAssignments:0};
const A=(x,m)=>{if(!x)throw Error(m)};
function run(n){const N=1<<n,full=N-1,adj=Array(n).fill(0),L=Array.from({length:n},()=>1+rnd(7)),cost=Array.from({length:n},()=>Array.from({length:3},()=>rnd(13)-6)),weights=Array.from({length:n},()=>Array.from({length:3},()=>BigInt(rnd(6))));
for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(rnd(3)===0){adj[u]|=1<<v;adj[v]|=1<<u}
const bit=(u,m)=>!!(m>>u&1), maskG=g=>g.reduce((m,c,u)=>m|(c>=0?1<<u:0),0);
function components(m){let out=[];while(m){let c=m&-m,old=0;while(c!==old){old=c;for(let u=0;u<n;u++)if(bit(u,c))c|=adj[u]&m}out.push(c);m^=c}return out}
function boundary(m){let b=0;for(let u=0;u<n;u++)if(bit(u,m))b|=adj[u];return b&~m}
function close(g){g=g.slice();while(true){let change=false;for(let u=0;u<n;u++){let seen=0;for(let v=0;v<n;v++)if(bit(v,adj[u])&&g[v]>=0)seen|=1<<g[v];
if(g[u]>=0){if(!(L[u]>>g[u]&1)||seen>>g[u]&1)return null}else if(seen===7)return null;else if(seen&&(seen&(seen-1))){let c=[0,1,2].find(c=>!(seen>>c&1));if(!(L[u]>>c&1))return null;g[u]=c;change=true;break}}
if(!change)return g}}
let partial=new Map();for(let code=0;code<4**n;code++){let c=code,g=[];for(let u=0;u<n;u++){g.push(c%4-1);c=Math.floor(c/4)}let h=close(g);if(h)partial.set(h.join(","),h)}
let P=[...partial.values()];stats.partialColorings+=P.length;
let pow=Array.from({length:n},(_,u)=>4**u),code=(g,m)=>g.reduce((z,c,u)=>z+(bit(u,m)?(c+1)*pow[u]:0),0),get=(a,u)=>Math.floor(a/pow[u])%4-1;
let table=new Map(),key=(U,g)=>U+":"+code(g,boundary(U));for(let g of P)for(let U of components(full^maskG(g)))table.set(key(U,g),{U,p:g,mod:new Set(),opt:new Set(),best:Infinity});
let states=[...table.values()].sort((a,b)=>a.U.toString(2).replaceAll("0","").length-b.U.toString(2).replaceAll("0","").length);
stats.states+=states.length;
for(let st of states){let {U,p}=st,b=boundary(U);for(let g of P){let S=U&maskG(g);if(!S)continue;stats.trials++;let q=p.map((c,u)=>bit(u,S)?g[u]:bit(u,b)?c:-1),ok=true;for(let u=0;u<n;u++)if(bit(u,S|b))for(let v=u+1;v<n;v++)if(bit(v,S|b)&&bit(v,adj[u])&&q[u]===q[v])ok=false;if(!ok)continue;let children=components(U^S).map(V=>table.get(key(V,q)));if(children.some(c=>!c||c.mod.size===0))continue;
let seen=S;for(let c of children){A(!(seen&c.U),"AND overlap");seen|=c.U;stats.andChecks++}A(seen===U,"AND scope");
let set=[code(g,S)],opt=[code(g,S)],val=0;for(let u=0;u<n;u++)if(bit(u,S))val+=cost[u][g[u]];
for(let c of children){set=set.flatMap(z=>[...c.mod].map(x=>z+x));opt=opt.flatMap(z=>[...c.opt].map(x=>z+x));val+=c.best}
set.forEach(z=>st.mod.add(z));if(val<st.best){st.best=val;st.opt.clear()}if(val===st.best)opt.forEach(z=>st.opt.add(z));}}
let root=[0],opt=[0],blank=Array(n).fill(-1);for(let U of components(full)){let s=table.get(key(U,blank));A(!!s,"root state missing");root=root.flatMap(z=>[...s.mod].map(x=>z+x));opt=opt.flatMap(z=>[...s.opt].map(x=>z+x))}
let brute=[];for(let c=0;c<3**n;c++){let z=c,g=[];for(let u=0;u<n;u++){g.push(z%3);z=Math.floor(z/3)}if(close(g))brute.push(code(g,full))}
let norm=x=>[...new Set(x)].sort((a,b)=>a-b).join(",");A(norm(root)===norm(brute),"root model mismatch");
stats.rootModels+=root.length;stats.bruteModels+=brute.length;
let ec=a=>Array.from({length:n},(_,u)=>cost[u][get(a,u)]).reduce((s,x)=>s+x,0), min=Math.min(...brute.map(ec));A(norm(opt)===norm(brute.filter(a=>ec(a)===min)),"min prune mismatch");stats.minChecks++;
let hist=a=>{let h=new Map();for(let z of a){let t=[0,0,0];for(let u=0;u<n;u++)t[get(z,u)]++;let k=t.join(",");h.set(k,(h.get(k)||0)+1)}return JSON.stringify([...h].sort())};A(hist(root)===hist(brute),"cardinality mismatch");stats.cardinalityChecks++;
let W=a=>a.reduce((s,z)=>s+Array.from({length:n},(_,u)=>weights[u][get(z,u)]).reduce((p,v)=>p*v,1n),0n);A(W(root)===W(brute),"weighted mismatch");stats.weightedChecks++;stats.fixtures++}
for(let n=1;n<=5;n++)for(let j=0;j<24;j++)run(n);
for(let W=0;W<=128;W++){let k=Math.ceil(Math.log2(W+1)),N=2**k;const cmp=(z,W,k)=>{if(k===0)return W>0;let b=2**(k-1),zbit=z>=b,wbit=W>=b;if(zbit!==wbit)return !zbit&&wbit;return cmp(z%b,W%b,k-1)};let a=0;for(let z=0;z<N;z++){a+=+cmp(z,W,k);stats.comparatorAssignments++}A(a===W,"comparator");stats.comparatorCases++}
console.log(JSON.stringify(stats));
