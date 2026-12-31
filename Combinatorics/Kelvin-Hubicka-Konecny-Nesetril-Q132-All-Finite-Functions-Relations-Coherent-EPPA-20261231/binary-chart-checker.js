// Literal sparse ordered-tagged valuation chart diagnostic, finite partial binary functions.
const assert=(x,m)=>{if(!x)throw Error(m)};
const pc=x=>{let c=0;while(x){c++;x&=x-1}return c},sub=(a,b)=>(a&~b)===0,els=(M,n)=>Array.from({length:n},(_,i)=>i).filter(i=>M>>i&1);
const permutations=x=>x.length===0?[[]]:x.flatMap((a,i)=>permutations(x.slice(0,i).concat(x.slice(i+1))).map(p=>[a,...p]));
const totals={algebras:0,charts:0,vertices:0,partialMaps:0,closureChecks:0,gluedTuples:0,overlapAgreement:0,truncated:0};
function run(n,table){
 const all=(1<<n)-1,cl=M=>{for(;;){let N=M;for(let i of els(M,n))for(let j of els(M,n))if(table[i*n+j]>=0)N|=1<<table[i*n+j];if(M===N)return M;M=N}};
 const closed=Array.from({length:1<<n},(_,i)=>i).filter(i=>cl(i)===i);
 let list=[];for(let s=n;s>=0;s--){let ds=closed.filter(D=>pc(D)===s);if(!ds.length)continue;let counts=ds.map(D=>list.filter(C=>sub(D,C)).length),cap=1+Math.max(...counts);ds.forEach((D,i)=>{for(let j=counts[i];j<cap;j++)list.push(D)})}
 let m=list.length;assert(m<25,"ground too large");
 const X=Array.from({length:n},(_,x)=>list.reduce((a,C,i)=>a|((C>>x&1)?0:1<<i),0));
 const tag=X.map((T,x)=>X.slice(0,x).filter(U=>U===T).length),orig=X.map((T,x)=>({T,j:tag[x],v:els(T,m).map(i=>[i,[]])}));
 const pairkey=(T,j)=>T+":"+j,pattern=(type,vs)=>type+"|"+vs.map(x=>pairkey(x.T,x.j)).join("|");
 const parse=k=>{let [type,...vs]=k.split("|");return {type,vs:vs.map(x=>{let [T,j]=x.split(":").map(Number);return{T,j}})}};
 const valid=[];orig.forEach(x=>valid.push(pattern("V",[x])));for(let i=0;i<n;i++)for(let j=0;j<n;j++){let k=table[i*n+j];if(k>=0)valid.push(pattern("F",[orig[i],orig[j],orig[k]]))}
 const P=D=>els(D,n).reduce((a,x)=>a|X[x],0), union=vs=>vs.reduce((a,v)=>a|v.T,0), fmaps=[];
 for(let D of closed)for(let E of closed)if(pc(D)===pc(E)){
 let ds=els(D,n),es=els(E,n);
 for(let pe of permutations(es)){let f=Array(n).fill(-1);ds.forEach((x,i)=>f[x]=pe[i]);
 if(!ds.every(i=>ds.every(j=>{let a=table[i*n+j],b=table[f[i]*n+f[j]];return a<0?b<0:b===f[a]})))continue;
 let PD=P(D),PE=P(E),s=Array(m).fill(-1);
 for(let F of closed.filter(F=>sub(F,D)&&F!==D)){
 let FF=els(F,n).reduce((a,x)=>a|1<<f[x],0),l0=list.map((C,i)=>[C,i]).filter(([C])=>(C&D)===F).map(x=>x[1]),l1=list.map((C,i)=>[C,i]).filter(([C])=>(C&E)===FF).map(x=>x[1]);assert(l0.length===l1.length,"trace");l0.forEach((i,j)=>s[i]=l1[j])}
 let od=Array.from({length:m},(_,i)=>i).filter(i=>!(PD>>i&1)),oe=Array.from({length:m},(_,i)=>i).filter(i=>!(PE>>i&1));od.forEach((i,j)=>s[i]=oe[j]);assert(new Set(s).size===m&&s.every(i=>i>=0),"perm");
 const tm=T=>els(T,m).reduce((a,i)=>a|1<<s[i],0),jm=(T,j)=>{if(!sub(T,PD))return j;let x=X.findIndex((U,i)=>U===T&&tag[i]===j);return x<0?j:tag[f[x]]};
 const keymap=k=>{let q=parse(k);return pattern(q.type,q.vs.map(v=>({T:tm(v.T),j:jm(v.T,v.j)})))};
 const tau=(D,i,set)=>{let M=P(D);for(let k of valid){let U=union(parse(k).vs);if(!sub(U,M)&&els(U&~M,m)[0]===i){if(set.has(k))set.delete(k);else set.add(k)}}};
 const act=x=>({T:tm(x.T),j:jm(x.T,x.j),v:x.v.map(([i,a])=>{let ss=new Set(a);tau(D,i,ss);let t=new Set([...ss].map(keymap));tau(E,s[i],t);return[s[i],[...t].sort()]}).sort((a,b)=>a[0]-b[0])});
 for(let x of ds)assert(JSON.stringify(act(orig[x]))===JSON.stringify(orig[f[x]]),"extends");
 fmaps.push(act)
 }}
 totals.partialMaps+=fmaps.length;
 const ckey=ch=>JSON.stringify(ch), vkey=v=>JSON.stringify(v),seen=new Set([ckey(orig)]),q=[orig];
 for(let pos=0;pos<q.length;pos++){let ch=q[pos];for(let act of fmaps){let y=ch.map(act),k=ckey(y);if(!seen.has(k)){seen.add(k);q.push(y);if(q.length>10000){totals.truncated++;return}}}}
 const vs=new Set(q.flatMap(ch=>ch.map(vkey))), gl=new Map;
 for(let ch of q){for(let M=0;M<=all;M++){let ux=new Map;for(let x of els(M,n))for(let [i,chi] of ch[x].v){let k=JSON.stringify(chi);if(!ux.has(i))ux.set(i,new Set);ux.get(i).add(k)}
 for(let y=0;y<n;y++){let contain=ch[y].v.every(([i,a])=>ux.has(i)&&ux.get(i).has(JSON.stringify(a)));assert(contain===!!(cl(M)>>y&1),"chart closure");totals.closureChecks++}}
 for(let i=0;i<n;i++)for(let j=0;j<n;j++){let k=table[i*n+j],key=vkey(ch[i])+";"+vkey(ch[j]),val=k<0?null:vkey(ch[k]);if(gl.has(key)){assert(gl.get(key)===val,"glue consistency");totals.overlapAgreement++}else gl.set(key,val)}
 }
 totals.algebras++;totals.charts+=q.length;totals.vertices+=vs.size;totals.gluedTuples+=gl.size;
}
for(let z=0;z<81;z++){let k=z,t=Array.from({length:4},()=>{let a=k%3;k=Math.floor(k/3);return a-1});run(2,t)}
console.log(JSON.stringify(totals));
