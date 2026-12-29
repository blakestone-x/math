// Independent exact verifier, source Newcombe 2612.41548v1 Table 1; no dependencies.
// A separate enumeration of all local rotations located the certificate below after 3,416,845 complete trials.
const table=[["01",1,"CBA"],["04",32,"HGDEFP"],["15",32,"IPKJ"],["23",32,"IAD"],["25",8,"EL"],["26",32,"FOJMBN"],["34",8,"LOK"],["35",32,"GNC"],["45",1,"M"],["56",1,"H"]];
const labels={};for(let [e,w,s] of table)for(let c of s)(labels[c]||=[]).push([e,w]);
const assert=(x,m)=>{if(!x)throw Error(m)};
assert(Object.keys(labels).length===16,"crossings");
const pairKey=new Set;
for(let l of Object.values(labels)){assert(l.length===2,"twice");assert(new Set(l.flatMap(x=>x[0].split(""))).size===4,"independent");let key=l.map(x=>x[0]).sort().join(":");assert(!pairKey.has(key),"duplicate");pairKey.add(key)}
const score=Object.values(labels).reduce((s,l)=>s+l[0][1]*l[1][1],0);assert(score===8160,"score");
const K4=new Set;for(let c of "ABCDEFGHIJKLM"){let vs=[...new Set(labels[c].flatMap(x=>x[0].split("")))].sort();for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)K4.add(vs[i]+vs[j])}
assert(K4.size===20&&!K4.has("36"),"K4 support");
const sparse=["05","03","13","02","06","24","12","46","16","14"];
const widths=sparse.map((e,i)=>sparse.slice(i).filter(f=>f.includes(e[0])||f.includes(e[1])).length),deg=Array.from({length:7},(_,i)=>sparse.filter(e=>e.includes(i)).length);assert(Math.max(...widths)===4&&Math.max(...deg)===4,"sparsity");
let subsets=0;for(let mask=0;mask<(1<<sparse.length);mask++){let ss=sparse.filter((_,i)=>(mask>>i)&1);for(let i=0;i<ss.length;i++){subsets++;assert(ss.slice(i).filter(g=>g.includes(ss[i][0])||g.includes(ss[i][1])).length<=4,"restricted width")}}
const extras=[];for(let i=0;i<table.length;i++)for(let j=i+1;j<table.length;j++){let a=table[i][0],b=table[j][0];if(new Set((a+b).split("")).size===4&&!pairKey.has([a,b].sort().join(":")))extras.push([a,b,table[i][1]*table[j][1]])}
assert(extras.length===7,"extra pairs");
function perm(a){if(a.length<=1)return[a];return a.flatMap((x,i)=>perm(a.filter((_,j)=>j!==i)).map(z=>[x,...z]))}
const vs=[..."0123456ABCDEFGHIJKLMNOP"],vi=Object.fromEntries(vs.map((v,i)=>[v,i]));
let slots=vs.map(()=>[]),pairs={},nd=0;
for(let [e,w,ss] of table){let a=[e[0],...ss,e[1]];assert(new Set(a).size===a.length,"simple path");for(let i=0;i<a.length-1;i++){let v=vi[a[i]],u=vi[a[i+1]],d=nd;nd+=2;slots[v].push(d);slots[u].push(d^1);if(v>=7)(pairs[v]||={})[e]??=[];if(v>=7)pairs[v][e].push(d);if(u>=7)(pairs[u]||={})[e]??=[];if(u>=7)pairs[u][e].push(d^1)}}
let opts=slots.map((a,i)=>{if(i<7)return perm(a.slice(1)).map(p=>[a[0],...p]);let[p,q]=Object.values(pairs[i]);return [[p[0],q[0],p[1],q[1]],[p[0],q[1],p[1],q[0]]]});
const wit=[0,0,0,1,0,4,0,0,0,1,0,0,0,1,1,0,0,0,0,1,1,0,0];
let rot=new Uint8Array(nd),vis=new Uint8Array(nd),faces=0;for(let i=0;i<opts.length;i++){let a=opts[i][wit[i]];for(let t=0;t<a.length;t++)rot[a[t]]=a[(t+1)%a.length]}for(let d=0;d<nd;d++)if(!vis[d]){faces++;let p=d;do{vis[p]=1;p=rot[p^1]}while(!vis[p])}
assert(vs.length-nd/2+faces===2,"sphere planarization");
let orders=Array.from({length:7},(_,v)=>{let a=Array.from({length:7},(_,i)=>i).filter(i=>i!==v);return perm(a.slice(1)).map(z=>[a[0],...z])});
function bit(o,v,x,y){let m=o.indexOf(v);return ((o.indexOf(x)-m+6)%6)<((o.indexOf(y)-m+6)%6)}
const cs=new Map;for(let c of "ABCDEFGHIJKLM"){let es=labels[c].map(x=>x[0]),v=[...new Set(es.flatMap(e=>e.split("").map(Number)))].sort((a,b)=>a-b);for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){let u=v[i],w=v[j],other=v.filter(z=>z!==u&&z!==w),tag=u+":"+w;if(!cs.has(tag))cs.set(tag,{u,v:w,conds:[]});cs.get(tag).conds.push({x:other[0],y:other[1],opp:es.includes(""+u+w)})}}
let checked=0,rounds=0;function ok(a,b,c){for(let{x,y,opp}of c.conds){checked++;if((bit(a,c.v,x,y)!==bit(b,c.u,x,y))!==opp)return false}return true}
while(true){let old=orders.map(x=>x.length);for(let c of cs.values()){orders[c.u]=orders[c.u].filter(a=>orders[c.v].some(b=>ok(a,b,c)));orders[c.v]=orders[c.v].filter(b=>orders[c.u].some(a=>ok(a,b,c)))}rounds++;if(orders.some(x=>!x.length)||old.every((x,i)=>x===orders[i].length))break}
assert(orders.some(x=>!x.length),"rotation UNSAT");
console.log(JSON.stringify({score,faces,vertices:vs.length,segments:nd/2,widths,deg,subsets,extras,pairs:cs.size,conditions:[...cs.values()].reduce((a,b)=>a+b.conds.length,0),rounds,checked,domains:orders.map(x=>x.length)}));
