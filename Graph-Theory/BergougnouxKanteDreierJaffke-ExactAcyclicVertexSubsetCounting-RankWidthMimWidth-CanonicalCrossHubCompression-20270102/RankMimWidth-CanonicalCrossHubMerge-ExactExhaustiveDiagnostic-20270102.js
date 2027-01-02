// Independent direct-summary versus merge diagnostic on actual subsets.
const pc=x=>{let n=0;for(;x;x&=x-1)n++;return n};
const bits=x=>{let a=[];for(let i=0;x;i++,x>>>=1)if(x&1)a.push(i);return a};
const bit=i=>1<<i;
function DS(n){let p=Array.from({length:n},(_,i)=>i);function f(a){while(p[a]!==a){p[a]=p[p[a]];a=p[a]}return a}return {f,join(a,b){a=f(a);b=f(b);if(a===b)return false;p[a]=b;return true}}}
function makeG(n,m){let a=Array(n).fill(0),j=0;for(let i=0;i<n;i++)for(let l=i+1;l<n;l++,j++)if((m>>>j)&1){a[i]|=bit(l);a[l]|=bit(i)}return a}
const canon=xs=>xs.map(x=>[x.h.slice().sort((a,b)=>a-b),x.l.slice().sort((a,b)=>a-b)]).map(x=>JSON.stringify(x)).sort().join('|');
function direct(adj,A,X,Y){const n=adj.length,B=((1<<n)-1)^A;let full=DS(n),local=DS(n);for(let u of bits(X))for(let v of bits(adj[u]&X))if(u<v){if(!local.join(u,v))return null;if(!full.join(u,v))throw Error('local mismatch')};for(let u of bits(X))for(let v of bits(adj[u]&Y))if(!full.join(u,v))return null;
 let high=bits(Y).filter(v=>pc(adj[v]&X)>=2);let H=high.map(v=>adj[v]&A);if(new Set(H).size!==H.length)throw Error('outside hub duplicates');
 let cs=new Map(),hub=[];for(let u of bits(X)){let r=local.f(u);if(!cs.has(r))cs.set(r,{h:[],l:[]});let c=cs.get(r),N=adj[u]&Y,j=pc(N),t=adj[u]&B;if(j>=2){c.h.push(t);hub.push(t)}else if(j===1){let v=bits(N)[0];if(pc(adj[v]&X)>=2)c.l.push(adj[v]&A);else{c.h.push(t);hub.push(t)}}}
 if(new Set(hub).size!==hub.length)throw Error('hub duplicates');
 let rec=[],closed=0;for(let c of cs.values()){if(c.h.length||c.l.length>=2)rec.push(c);else if(c.l.length===0)closed++}return {rec,H,hub,closed};}
function merge(adj,A,C,X,Z,Y,L,R){const n=adj.length,B=((1<<n)-1)^(A|C);let H=bits(Y).filter(v=>pc(adj[v]&(X|Z))>=2).map(v=>adj[v]&(A|C));if(new Set(H).size!==H.length)return null;
 function mapping(D,J,other,Xj){
  let map=new Map();for(let t of other.hub){let u=t&D;if(pc(u&Xj)>=2){if(map.has(u))return null;map.set(u,[1,t])}}
  for(let t of H){let u=t&D;if(pc(u&Xj)>=2){if(map.has(u))return null;map.set(u,[0,t])}}
  if([...map.keys()].sort((a,b)=>a-b).join()!==J.H.slice().sort((a,b)=>a-b).join())return null;return map}
 let ml=mapping(A,L,R,X),mr=mapping(C,R,L,Z);if(!ml||!mr)return null;
 let N=L.rec.length+R.rec.length,ds=DS(N),left=new Map(),right=new Map();L.rec.forEach((r,i)=>r.h.forEach(t=>left.set(t,i)));R.rec.forEach((r,i)=>r.h.forEach(t=>right.set(t,i+L.rec.length)));
 let all=(1<<n)-1,rep=(D,t)=>bits(D).find(v=>(adj[v]&(all^D))===t);
 for(let [t,i] of left)for(let [u,j] of right){let v=rep(C,u);if(v===undefined)throw Error('missing rep');if((t&bit(v))&&!ds.join(i,j))return null}
 let external=[];for(let [J,map,other,off] of [[L,ml,right,0],[R,mr,left,L.rec.length]])J.rec.forEach((r,i)=>{for(let t of r.l){let [s,u]=map.get(t);if(s===1){let j=other.get(u);if(j===undefined)throw Error('missing hub');if(!ds.join(i+off,j))external.bad=true}else external.push([i+off,u])}});if(external.bad)return null;
 let cs=new Map();for(let i=0;i<N;i++){let r=ds.f(i);if(!cs.has(r))cs.set(r,{h:[],l:[]})}
 for(let [i,t] of external)cs.get(ds.f(i)).l.push(t);
 let hubs=[];for(let [D,J,off] of [[A,L,0],[C,R,L.rec.length]])J.rec.forEach((r,i)=>{for(let t of r.h){let u=t&B,j=pc(u&Y),rec=cs.get(ds.f(i+off));if(j>=2){rec.h.push(u);hubs.push(u)}else if(j===1){let v=bits(u&Y)[0],s=adj[v]&(A|C);if(H.includes(s))rec.l.push(s);else{rec.h.push(u);hubs.push(u)}}}});
 if(new Set(hubs).size!==hubs.length)return null;
 let closed=L.closed+R.closed,rec=[];for(let c of cs.values()){if(c.h.length||c.l.length>=2)rec.push(c);else if(c.l.length===0)closed++}
 let boundary=DS(rec.length+H.length);for(let i=0;i<rec.length;i++){for(let t of rec[i].l){let j=H.indexOf(t);if(j===-1)throw Error('missing external high');if(!boundary.join(i,rec.length+j))return null}
 for(let t of rec[i].h)for(let j=0;j<H.length;j++){let v=rep(B,H[j]);if(v===undefined)throw Error('missing parent rep');if((t&bit(v))&&!boundary.join(i,rec.length+j))return null}}
 return {rec,closed,hub:hubs,H}
}
let checked=0,pass=0,reject=0,pendant=0;
function test(adj,A,C,S){let n=adj.length,B=((1<<n)-1)^(A|C),X=S&A,Z=S&C,Y=S&B,L=direct(adj,A,X,Z|Y),R=direct(adj,C,Z,X|Y);if(!L||!R)return;
 let P=direct(adj,A|C,X|Z,Y),M=merge(adj,A,C,X,Z,Y,L,R);checked++;if(!P!==!M)throw Error('feasibility '+JSON.stringify({adj,A,C,S,L,R,P,M}));if(!P){reject++;return}
 if(P.closed!==M.closed||canon(P.rec)!==canon(M.rec)||P.hub.slice().sort((a,b)=>a-b).join()!==M.hub.slice().sort((a,b)=>a-b).join())throw Error('summary '+JSON.stringify({adj,A,C,S,L,R,P,M}));pass++;if(P.closed!==L.closed+R.closed)pendant++;
}
for(let n=2;n<=4;n++)for(let g=0;g<(1<<(n*(n-1)/2));g++){let adj=makeG(n,g);for(let A=1;A<(1<<n);A++)for(let C=1;C<(1<<n);C++)if(!(A&C))for(let S=0;S<(1<<n);S++)test(adj,A,C,S)}
let seed=123456789;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
for(let n=5;n<=10;n++)for(let z=0;z<30000;z++){let adj=Array(n).fill(0),threshold=rnd()%100;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rnd()%100<threshold){adj[i]|=bit(j);adj[j]|=bit(i)}let A=0,C=0;for(let i=0;i<n;i++){let t=rnd()%3;if(t===0)A|=bit(i);if(t===1)C|=bit(i)}if(A&&C)test(adj,A,C,rnd()&((1<<n)-1))}
console.log(JSON.stringify({status:"PASS",checked,pass,reject,newClosed:pendant}));
