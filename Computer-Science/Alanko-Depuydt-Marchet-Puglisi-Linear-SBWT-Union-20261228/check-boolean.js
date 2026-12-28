// Exhaustively check all eight Boolean functions f(0,0)=0 for binary k<=3.
// Explicit-string oracle and ordinary path compression deliberately stand in for imported linear-time structures.
// Expected cases: 526464. Run via node.
const a=['A','B'], rev=x=>[...x].reverse().join(''), cmp=(x,y)=>x<y?-1:x>y?1:0, sort=x=>x.sort((u,v)=>cmp(rev(u),rev(v)));
function enc(S,k){let suf=new Set(S.map(x=>x.slice(1))),Q=new Set([...S,'$'.repeat(k)]);for(let x of S)if(!suf.has(x.slice(0,k-1)))for(let l=1;l<k;l++)Q.add('$'.repeat(k-l)+x.slice(0,l));let rows=sort([...Q]);return {rows,bits:rows.map((x,i)=>i&&x.slice(1)===rows[i-1].slice(1)?[]:a.filter(c=>Q.has(x.slice(1)+c)))}}
function dec(bits,k){let n=bits.length,p=[0],v=['$'],j=1;for(let c of a)for(let i=0;i<n;i++)if(bits[i].includes(c)){p[j]=i;v[j++]=c}if(j!==n)throw Error("shape");return p.map((_,i)=>{let s='',x=i;for(let r=0;r<k;r++){s=v[x]+s;x=p[x]}return {s,p:p[i],c:v[i]}})}
function alg(A,B,k,mask){let d=[dec(A,k),dec(B,k)],Q=sort([...new Set(d.flat().map(x=>x.s))]),idx=new Map(Q.map((s,i)=>[s,i])),lcp=(x,y)=>{let i=0;while(i<x.length&&i<y.length&&x[i]===y[i])i++;return i},rs=Q.map(rev),parent=Q.map((_,i)=>i),buckets=Array.from({length:k},()=>[]);for(let i=1;i<Q.length;i++)buckets[lcp(rs[i-1],rs[i])].push(i);function find(i){while(parent[i]!==i){parent[i]=parent[parent[i]];i=parent[i]}return i}function link(i){parent[find(i)]=find(i-1)}
let maps=d.map(x=>new Map(x.map((w,i)=>[w.s,i]))),rec=[],real=new Map,group=new Map,sources=[];
for(let i=0;i<Q.length;i++){let s=Q[i],bits=(maps[0].has(s)?1:0)+(maps[1].has(s)?2:0);if(s[0]==='$'||!(mask>>bits&1))continue;let t=maps[0].has(s)?0:1,j=maps[t].get(s);let r={t,j,l:k,b:i,p:null};rec.push(r);real.set(s,r);group.set(s.slice(1),r)}
for(let r of rec){let p=d[r.t][d[r.t][r.j].p].s;let g=group.get(p.slice(1));if(g)r.p=g;else sources.push(r)}
let active=sources;
for(let l=k-1;l>=0&&active.length;l--){for(let i of buckets[l])link(i);let seen=new Map;for(let r of active){let j=d[r.t][r.j].p,s=d[r.t][j].s,b=find(idx.get(s));let p=seen.get(b);if(!p){p={t:r.t,j,l,b,p:null};seen.set(b,p);rec.push(p)}r.p=p}active=[...seen.values()]}
if(!rec.some(r=>r.l===0))rec.push({l:0,b:0});rec.sort((x,y)=>x.b-y.b||x.l-y.l);
let rows=rec.map(r=>r.l===0?'$'.repeat(k):'$'.repeat(k-r.l)+d[r.t][r.j].s.slice(k-r.l)),first=[],bits=rows.map(()=>[]);for(let i=0;i<rows.length;i++){first[i]=i&&rows[i].slice(1)===rows[i-1].slice(1)?first[i-1]:i;rec[i].rank=i}for(let i=1;i<rec.length;i++)bits[first[rec[i].p.rank]].push(d[rec[i].t][rec[i].j].c);return {rows,bits:bits.map(x=>x.sort())}}
function words(k){return k===0?['']:words(k-1).flatMap(x=>a.map(c=>x+c))}
let cases=0;for(let k=1;k<=3;k++){let w=words(k);let sets=Array.from({length:1<<w.length},(_,m)=>w.filter((_,i)=>m>>i&1)),inputs=sets.map(s=>enc(s,k));for(let i=0;i<sets.length;i++)for(let j=0;j<sets.length;j++)for(let mask of [2,4,6,8,10,12,14,0]){let S=w.filter(s=>mask>>((sets[i].includes(s)?1:0)+(sets[j].includes(s)?2:0))&1),x=alg(inputs[i].bits,inputs[j].bits,k,mask),y=enc(S,k);if(JSON.stringify(x)!==JSON.stringify(y))throw Error(JSON.stringify({i,j,k,mask,x,y}));cases++}}
console.log({cases});
