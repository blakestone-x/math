function graphProfile(n,edges){let prof=new Map;function rec(k,occ){if(k<edges.length){rec(k+1,occ);let [a,b]=edges[k],ab=(1<<a)|(1<<b);if(!(occ&ab))rec(k+1,occ|ab);return;}for(let x=0;x<32;x++){if(x&occ)continue;let tmp=x|occ,par=Array.from({length:n},(_,i)=>i),count=0,cyc=false;const find=i=>{while(par[i]!==i)i=par[i];return i};for(let even=occ;even;even&=even-1)count++;for(let [a,b] of edges){if((tmp&(1<<a))&&(tmp&(1<<b))){let ir=find(a),jr=find(b);if(ir===jr){cyc=true;break}par[ir]=jr;}}if(cyc)continue;let conn=0;for(let [j,[a,b]] of [[0,1],[0,2],[0,3],[0,4],[1,2],[1,3],[1,4],[2,3],[2,4],[3,4]].entries())if((tmp&(1<<a))&&(tmp&(1<<b))&&find(a)===find(b))conn|=1<<j;let key=[x,occ&31,conn].join();prof.set(key,Math.max(prof.get(key)??-1,count/2));}}rec(0,0);return prof}
const pairs=[[0,1],[0,2],[0,3],[0,4],[1,2],[1,3],[1,4],[2,3],[2,4],[3,4]];
function merge(a,b,vertices){
 let arr=[0,1,2,3,4];const find=j=>arr[j]===j?j:find(arr[j]);
 for(let r of [a,b]){
   let als=[0,1,2,3,4];const f=j=>als[j]===j?j:f(als[j]);
   for(let k=0;k<10;k++)if(r>>k&1){let [u,v]=pairs[k];if((vertices>>u&1)&&(vertices>>v&1)){let l=f(u),m=f(v);if(l===m)continue;als[l]=m;l=find(u);m=find(v);if(l===m)return false;arr[l]=m;}}
 }return true;
}
let equivs=new Set;
for(let i=0;i<3125;i++){let r=[i%5,Math.floor(i/5)%5,Math.floor(i/25)%5,Math.floor(i/125)%5,Math.floor(i/625)];equivs.add(pairs.reduce((a,[x,y],k)=>a|((r[x]===r[y])<<k),0));}
function incidence2(a,b,V){
 const labels=[];
 for(let r of [a,b]){
  let pcs=Array.from({length:5},(_,i)=>1<<i);
  for(let [k,[i,j]] of pairs.entries())if(r>>k&1&&(V>>i&1)&&(V>>j&1)){
   let p=pcs[i]|pcs[j];for(let z=0;z<5;z++)if(p>>z&1)pcs[z]=p;
  }
  labels.push(pcs);
 }
 let verts=0,e=0,adj=new Map;
 for(let i=0;i<5;i++)if(V>>i&1){let u=labels[0][i],v=32+labels[1][i];if(!adj.has(u))adj.set(u,[]);if(!adj.has(v))adj.set(v,[]);adj.get(u).push(v);adj.get(v).push(u);e++;}
 let comp=0,seen=new Set;
 for(let v of adj.keys())if(!seen.has(v)){comp++;seen.add(v);let q=[v];while(q.length)for(let w of adj.get(q.pop()))if(!seen.has(w)){seen.add(w);q.push(w);}}
 return e===adj.size-comp;
}
if(equivs.size!==52)throw Error("partition count");


function endpointAudit(n,edges,expected){
 const adj=Array(n).fill(0),m=1<<n;for(let [a,b] of edges){adj[a]|=1<<b;adj[b]|=1<<a;}
 const memo=new Int16Array(m).fill(-2);
 function forest(E){
  if(memo[E]!==-2)return memo[E];let rem=E,conn=0;
  while(rem){let pending=rem&-rem,c=0,deg=0;
   while(pending){let one=pending&-pending;pending-=one;if(c&one)continue;c|=one;
     let h=adj[31-Math.clz32(one)]&E;deg+=pop(h);pending|=h&~c;}
   if(deg!==2*(pop(c)-1))return memo[E]=-1;
   for(let [i,[a,b]] of pairs.entries())if(c>>a&1&&c>>b&1)conn|=1<<i;
   rem&=~c;
  }return memo[E]=conn;
 }
 function matched(E){let v=E;while(v){let test=v,hit=false;while(test){let bit=test&-test;test-=bit;let t=adj[31-Math.clz32(bit)]&v;if(!t) return false;if((t&(t-1))===0){v^=bit|t;hit=true;break;}}if(!hit)return false;}return true;}
 const got=new Map;
 for(let E=0;E<m;E++){let k=pop(E);if(k%2||forest(E)<0||!matched(E))continue;let mask=31&~E;
  for(let X=mask;;X=(X-1)&mask){let c=forest(E|X);if(c>=0){let key=[X,E&31,c].join();got.set(key,Math.max(got.get(key)??-1,k/2));}if(!X)break;}
 }
 if(got.size!==expected.size)throw Error("literal profile cardinality mismatch");
 for(let [key,k] of expected)if(got.get(key)!==k)throw Error("literal profile mismatch "+key);
 return expected;
}
const cache=new Int8Array(1<<25);
function ok(c,r,v){let key=(c<<15)|(r<<5)|v,l=cache[key];if(l)return l===2;const val=merge(c,r,v);if(val!==incidence2(c,r,v))throw Error("audit");cache[key]=val?2:1;return val;}
function build(s){let es=[],v=10;
for(let i=0;i<5;i++){let j=(i+1)%5,a=i+5,b=j+5;if(s>>i&1){es.push([a,v],[v,b]);v++;}else es.push([a,b]);}
for(let i=0;i<5;i++){let a=i,b=i+5;if(s>>(i+5)&1){es.push([a,v],[v,b]);v++;}else es.push([a,b]);}
return endpointAudit(v,es,graphProfile(v,es))}
let parts=[...equivs];
function liftTable(P){let T=parts.map(_=>new Int8Array(1024).fill(-1));
for(let [key,k] of P){let [x,y,c]=key.split(",").map(Number);for(let i=0;i<parts.length;i++)if(ok(c,parts[i],x|y))T[i][32*x+y]=Math.max(T[i][32*x+y],k);}
for(let Trow of T)for(let b=0;b<5;b++)for(let x=0;x<32;x++)for(let y=0;y<32;y++)if(y>>b&1)Trow[32*x+y]=Math.max(Trow[32*x+y],Trow[32*x+(y^(1<<b))]);return T;}
function replacement(a,b,q){let e=[],lost=a,v=6;for(let j=0;j<q[0];j++){e.push([lost,v]);lost=v++;}e.push([lost,b]);let k=1;for(let i=0;i<5;i++)if(i!==a&&i!==b){let w=i;for(let j=0;j<q[k];j++){e.push([w,v]);w=v++;}e.push([w,5]);k++;}return endpointAudit(v,e,graphProfile(v,e));}
function run(R,T){let count=0,gain=99;for(let [key,k] of R){let [x,y,c]=key.split(",").map(Number);for(let i=0;i<parts.length;i++)if(ok(c,parts[i],x|y)){count++;gain=Math.min(gain,T[i][32*x+y]-k);}}return [count,gain];}
function pop(z){let ans=0;for(;z;z&=z-1)ans++;return ans;}
function admissible(s){if(pop(s&31)>1)return false;for(let i=0;i<5;i++)if(s>>i&1)for(let j of [i,(i+1)%5,(i+3)%5])if(s>>(5+j)&1)return false;return true;}


function* distrib(k){yield [k,0,0,0];if(k)yield [k-1,1,0,0];}
let sub=new Map(),res=[],checks=0,tc=0,fallback=0;
for(let s=0;s<1024;s++)if(admissible(s)){
 tc++;const P=build(s),T=liftTable(P),k=pop(s);
 for(let [a,b] of pairs){let row=null;
 for(let q of distrib(k)){let key=[a,b,...q].join();
  if(!sub.has(key))sub.set(key,replacement(a,b,q));
  let S=sub.get(key),[ct,g]=run(S,T);
  if(g>=1){row=[s,a,b,q,P.size,S.size,ct,g];checks+=ct;fallback+=q[1];break;}
 }
 if(!row)throw Error("missing lift "+[s,a,b]);res.push(row);
 }}
if(tc!==52||res.length!==520||checks!==4198800||fallback!==40||res.some(r=>r.at(-1)!==1))throw Error("coverage/minimum");
const canonical=res.map(r=>JSON.stringify(r)).join("\n")+"\n";
console.log(canonical.trimEnd());
console.log("masks",tc,"rows",res.length,"cases",checks,"second",fallback,"distinct replacement audits",sub.size,"sha256",require("node:crypto").createHash("sha256").update(canonical).digest("hex"));
