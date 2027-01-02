// Abstract state DP count: no selected vertex identities in merge.
const pc=x=>{let n=0;for(;x;x&=x-1)n++;return n};const bits=x=>{let a=[];for(let i=0;x;i++,x>>>=1)if(x&1)a.push(i);return a};const bit=i=>1<<i;
function DS(n){let p=Array.from({length:n},(_,i)=>i);function f(a){while(p[a]!==a){p[a]=p[p[a]];a=p[a]}return a}return {f,join(a,b){a=f(a);b=f(b);if(a===b)return false;p[a]=b;return true}}}
const order=a=>a.slice().sort((a,b)=>a-b), eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b), cr=xs=>xs.map(r=>({h:order(r.h),l:order(r.l)})).sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b))), subm=m=>{let a=[0];for(let s=m;s;s=(s-1)&m)a.push(s);return a};
function solve(adj,tree){let n=adj.length,all=(1<<n)-1,sig=(X,D)=>adj.map((v,i)=>(D&bit(i))?Math.min(2,pc(v&X)):0),rep=(D,t)=>bits(D).find(v=>(adj[v]&(all^D))===t);let stats={trans:0,states:0};
 function envs(A){let B=all^A,M=new Map(),types=[...new Set(bits(B).map(v=>adj[v]&A))];for(let Y of subm(B)){let out=sig(Y,A);for(let mask=0;mask<(1<<types.length);mask++){let H=order(bits(mask).map(i=>types[i]));let key=JSON.stringify([out,H]);if(!M.has(key))M.set(key,{out,H})}}return [...M.values()]}
 function add(table,s,w){s.hub=order(s.hub);s.rec=cr(s.rec);let key=JSON.stringify(s),z=table.get(key);if(z)z.w+=w;else table.set(key,{s,w})}
 function validHigh(A,I,H){let B=all^A;return H.every(t=>{let v=rep(B,t);return v!==undefined&&I[v]>=2})}
 function transition(A,C,L,R,E){let D=A|C,B=all^D,Is=adj.map((v,i)=>(B&bit(i))?Math.min(2,L.I[i]+R.I[i]):0);if(!validHigh(D,Is,E.H))return null;
 let ol=adj.map((v,i)=>(A&bit(i))?Math.min(2,R.I[i]+E.out[i]):0),or=adj.map((v,i)=>(C&bit(i))?Math.min(2,L.I[i]+E.out[i]):0);if(!eq(ol,L.out)||!eq(or,R.out))return null;
 function map(D,J,other){let M=new Map();for(let [side,ts] of [[1,other.hub],[0,E.H]])for(let t of ts){let u=t&D,v=rep(all^D,u);if(v===undefined)throw Error('invalid candidate type');if(J.I[v]>=2){if(M.has(u))return null;M.set(u,[side,t])}}if(!eq(order([...M.keys()]),J.H))return null;return M}
 let ml=map(A,L,R),mr=map(C,R,L);if(!ml||!mr)return null;let N=L.rec.length+R.rec.length,ds=DS(N),lm=new Map(),rm=new Map();L.rec.forEach((r,i)=>r.h.forEach(t=>lm.set(t,i)));R.rec.forEach((r,i)=>r.h.forEach(t=>rm.set(t,i+L.rec.length)));
 for(let [t,i] of lm)for(let [u,j] of rm)if((t&bit(rep(C,u)))&&!ds.join(i,j))return null;
 let external=[];for(let [J,M,other,off] of [[L,ml,rm,0],[R,mr,lm,L.rec.length]])for(let i=0;i<J.rec.length;i++)for(let t of J.rec[i].l){let [s,u]=M.get(t);if(s===1){let j=other.get(u);if(j===undefined)throw Error('missing sibling hub');if(!ds.join(i+off,j))return null}else external.push([i+off,u])}
 let cs=new Map();for(let i=0;i<N;i++){let r=ds.f(i);if(!cs.has(r))cs.set(r,{h:[],l:[]})}for(let [i,t]of external)cs.get(ds.f(i)).l.push(t);
 let hub=[];for(let [D,J,off]of [[A,L,0],[C,R,L.rec.length]])for(let i=0;i<J.rec.length;i++)for(let t of J.rec[i].h){let u=t&B,v=rep(D,t),j=E.out[v],rec=cs.get(ds.f(i+off));if(j>=2){rec.h.push(u);hub.push(u)}else if(j===1){let h=E.H.filter(z=>t&bit(rep(B,z)));if(h.length>1)return null;if(h.length)rec.l.push(h[0]);else{rec.h.push(u);hub.push(u)}}}
 if(new Set(hub).size!==hub.length)return null;let rec=[],closed=L.closed+R.closed;for(let c of cs.values()){if(c.h.length||c.l.length>=2)rec.push(c);else if(c.l.length===0)closed++}
 let bd=DS(rec.length+E.H.length);for(let i=0;i<rec.length;i++){for(let u of rec[i].l){let j=E.H.indexOf(u);if(j<0)throw Error('bad high');if(!bd.join(i,rec.length+j))return null}for(let t of rec[i].h)for(let j=0;j<E.H.length;j++)if((t&bit(rep(B,E.H[j])))&&!bd.join(i,rec.length+j))return null}
 return {I:Is,out:E.out,H:E.H,hub,rec,closed,size:L.size+R.size}
 }
 function go(T){if(typeof T==='number'){let A=bit(T),B=all^A,M=new Map();for(let E of envs(A))for(let chosen of [0,1]){let I=sig(chosen?A:0,B),hub=[],rec=[],closed=0;if(!validHigh(A,I,E.H))continue;if(chosen){let deg=E.out[T],t=adj[T]&B;if(deg===0)closed=1;else if(deg>=2||!E.H.some(u=>t&bit(rep(B,u)))){hub=[t];rec=[{h:[t],l:[]}]}}add(M,{I,out:E.out,H:E.H,hub,rec,closed,size:chosen},1)}stats.states+=M.size;return [A,M]}
 let [A,L]=go(T[0]),[C,R]=go(T[1]),M=new Map();for(let E of envs(A|C))for(let {s:l,w:wl}of L.values())for(let {s:r,w:wr}of R.values()){stats.trans++;let s=transition(A,C,l,r,E);if(s)add(M,s,wl*wr)}stats.states+=M.size;return[A|C,M]}
 let [A,M]=go(tree),ans=new Map();for(let {s,w}of M.values()){if(s.H.length||s.hub.length||s.rec.length)throw Error('root nonempty');let key=s.size+','+s.closed;ans.set(key,(ans.get(key)||0)+w)}
 let brute=new Map();for(let S of subm(all)){let ds=DS(n),ok=true,c=pc(S);for(let i of bits(S))for(let j of bits(adj[i]&S))if(i<j){if(!ds.join(i,j))ok=false;else c--}if(ok){let key=pc(S)+','+c;brute.set(key,(brute.get(key)||0)+1)}}if(!eq([...ans.entries()].sort(),[...brute.entries()].sort()))throw Error('COUNT '+JSON.stringify({adj,tree,ans:[...ans.entries()],brute:[...brute.entries()]}));return stats
}
let tests=0,states=0,trans=0;function run(adj,t){const x=solve(adj,t);tests++;states+=x.states;trans+=x.trans}
function make(n,g){let a=Array(n).fill(0),r=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++,r++)if((g>>>r)&1){a[i]|=bit(j);a[j]|=bit(i)}return a}
for(let g=0;g<64;g++){let adj=make(4,g);run(adj,[[0,1],[2,3]]);run(adj,[0,[1,[2,3]]])}
let seed=91234;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
for(let n=5;n<=6;n++)for(let j=0;j<12;j++){let adj=Array(n).fill(0),p=rnd()%100;for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)if(rnd()%100<p){adj[a]|=bit(b);adj[b]|=bit(a)}let t=Array.from({length:n},(_,i)=>i);while(t.length>1){let a=t.splice(rnd()%t.length,1)[0],b=t.splice(rnd()%t.length,1)[0];t.push([a,b])}run(adj,t[0])}
console.log(JSON.stringify({status:"PASS",tests,states,trans}));
