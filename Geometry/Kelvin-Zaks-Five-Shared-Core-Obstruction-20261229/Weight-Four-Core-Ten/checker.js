const n=11,full=(1<<n)-1;
const pop=new Uint8Array(full+1);for(let i=1;i<=full;i++)pop[i]=pop[i>>1]+(i&1);
const idx=x=>31-Math.clz32(x&-x);
let tr=Array(full+1).fill(0n),nt=0;
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++){let t=(1<<i)|(1<<j)|(1<<k),b=1n<<BigInt(nt++);tr[t]|=b;for(let l=0;l<n;l++)if(!(t>>l&1))tr[t|(1<<l)]|=b}
const pat=[[0,2,4,4],[0,3,3,4],[1,1,4,4],[1,2,3,4],[1,3,3,3],[2,2,2,4],[2,2,3,3]];
// row state counts used positive opposite sizes, encoded base5.
const step=[0,1,5,25,125],good=new Map;
for(let p of pat){let counts=Array(5).fill(0);for(let v of p)counts[v]++;
for(let a=0;a<=counts[1];a++)for(let b=0;b<=counts[2];b++)for(let c=0;c<=counts[3];c++)for(let d=0;d<=counts[4];d++){
let code=a+5*b+25*c+125*d;good.set(code,a+b+c+d)}}
let allowed=new Map;for(let [s,l] of good){let bits=0;for(let a=1;a<=4;a++)if(good.has(s+step[a])&&good.get(s+step[a])===l+1)bits|=1<<a;allowed.set(s,bits)}
let nodes=0,limit=1000000,prunes=0,dead=0,complete=0,optsCt=0,found=null,aborted=false,rootResults=[];
function rec(adj,st,seen,cols,sig){
nodes++;if(nodes>limit){aborted=true;return null}
let v=-1,optScore=1e9;
for(let i=0;i<n;i++){let deg=pop[adj[i]],l=good.get(st[i]);if(!good.has(st[i]))return null;if(!deg)continue;if(deg>4*(4-l))return null;
let am=allowed.get(st[i]),sz=pop[am]; // low remaining load and small neighbor choice
let score=(4*(4-l)-deg)*100+20*sz+deg;
if(score<optScore){optScore=score;v=i}}
if(v<0){complete++;let supp=Array.from({length:n},(_,i)=>cols.map((c,j)=>((c[0]|c[1])>>i&1)?j:-1).filter(j=>j>=0).join(","));
for(let i=0;i<n;i++)if(good.get(st[i])===4&&supp.some((s,j)=>j<i&&good.get(st[j])===4&&s===supp[i]))return null;
return cols;}
let w=-1,ws=1e9;for(let q=adj[v];q;q&=q-1){let j=idx(q),l=good.get(st[j]),deg=pop[adj[j]],s=(4*(4-l)-deg)*100+20*pop[allowed.get(st[j])]+deg;if(s<ws){ws=s;w=j}}
let vallow=allowed.get(st[v]),wallow=allowed.get(st[w]),opts=[];
let seenOpt=new Set();
for(let bs=adj[v];bs;bs=(bs-1)&adj[v]){
let bsz=pop[bs];if(!(bs>>w&1)||bsz>4||!(vallow>>bsz&1)||(tr[bs]&seen))continue;
let ca=full,aa=30;
for(let q=bs;q;q&=q-1){let j=idx(q);ca&=adj[j];aa&=allowed.get(st[j]);if(!aa)break}
if(!aa)continue;ca&=~(1<<v);
for(let a=ca;;a=(a-1)&ca){let as=a|(1<<v),asz=pop[as];
if(asz<=4&&(aa>>asz&1)&&!(tr[as]&seen)){
let ok=true;for(let q=as;q;q&=q-1)if(!(allowed.get(st[idx(q)])>>bsz&1)){ok=false;break}
if(ok){
 // automorphism quotient preserving each preceding column and the fixed v,w.
 let u=[],b=[];for(let q=as;q;q&=q-1){let j=idx(q);if(j!==v)u.push(sig[j])}for(let q=bs;q;q&=q-1){let j=idx(q);if(j!==w)b.push(sig[j])}
 let key=u.sort().join(",")+"|"+b.sort().join(",");if(!seenOpt.has(key)){seenOpt.add(key);opts.push([as,bs]);optsCt++}
}}
if(!a)break}
}
opts.sort((a,b)=>pop[b[0]]*pop[b[1]]-pop[a[0]]*pop[a[1]]);
for(let [as,bs] of opts){let d=[...adj],s=[...st],si=[...sig],asz=pop[as],bsz=pop[bs];
for(let q=as;q;q&=q-1){let j=idx(q);d[j]^=bs;s[j]+=step[bsz];si[j]+="0"}
for(let q=bs;q;q&=q-1){let j=idx(q);d[j]^=as;s[j]+=step[asz];si[j]+="1"}
for(let j=0;j<n;j++)if(!((as|bs)>>j&1))si[j]+="*";
let f=rec(d,s,seen|tr[as]|tr[bs],[...cols,[as,bs]],si);if(f)return f;if(aborted)return null;
}
dead++;return null;
}
for(let [a,b] of [[4,4],[3,4],[3,3]]){let as=(1<<a)-1,bs=((1<<b)-1)<<a,adj=Array.from({length:n},(_,i)=>full^(1<<i)),st=Array(n).fill(0),sig=Array(n).fill("*");
for(let q=as;q;q&=q-1){let j=idx(q);adj[j]^=bs;st[j]=step[b];sig[j]="0"}for(let q=bs;q;q&=q-1){let j=idx(q);adj[j]^=as;st[j]=step[a];sig[j]="1"}
let start=nodes;found=rec(adj,st,tr[as]|tr[bs],[[as,bs]],sig);rootResults.push({a,b,nodes:nodes-start,found:!!found,aborted});if(found||aborted)break}
if(aborted||found||nodes!==308951)throw Error('certificate not exhausted');
console.log(JSON.stringify({nodes,dead,complete,optsCt,found,aborted,rootResults}));
