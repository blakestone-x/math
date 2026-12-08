function graphProfile(n,edges){let prof=new Map;function rec(k,occ){if(k<edges.length){rec(k+1,occ);let [a,b]=edges[k],ab=(1<<a)|(1<<b);if(!(occ&ab))rec(k+1,occ|ab);return;}for(let x=0;x<64;x++){if(x&occ)continue;let tmp=x|occ,par=Array.from({length:n},(_,i)=>i),count=0,cyc=false;const find=i=>{while(par[i]!==i)i=par[i];return i};for(let even=occ;even;even&=even-1)count++;for(let [a,b] of edges){if((tmp&(1<<a))&&(tmp&(1<<b))){let ir=find(a),jr=find(b);if(ir===jr){cyc=true;break}par[ir]=jr;}}if(cyc)continue;let conn=0;for(let [j,[a,b]] of [[0,1],[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5],[3,4],[3,5],[4,5]].entries())if((tmp&(1<<a))&&(tmp&(1<<b))&&find(a)===find(b))conn|=1<<j;let key=[x,occ&63,conn].join();prof.set(key,Math.max(prof.get(key)??-1,count/2));}}rec(0,0);return prof}
const pairs=[[0,1],[0,2],[0,3],[0,4],[0,5],[1,2],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5],[3,4],[3,5],[4,5]];
function merge(a,b,vertices){
 let arr=[0,1,2,3,4,5];const find=j=>arr[j]===j?j:find(arr[j]);
 for(let r of [a,b]){
   let als=[0,1,2,3,4,5];const f=j=>als[j]===j?j:f(als[j]);
   for(let k=0;k<15;k++)if(r>>k&1){let [u,v]=pairs[k];if((vertices>>u&1)&&(vertices>>v&1)){let l=f(u),m=f(v);if(l===m)continue;als[l]=m;l=find(u);m=find(v);if(l===m)return false;arr[l]=m;}}
 }return true;
}
let equivs=new Set;
for(let i=0;i<46656;i++){let r=Array.from({length:6},(_,j)=>Math.floor(i/(6**j))%6);equivs.add(pairs.reduce((a,[x,y],k)=>a|((r[x]===r[y])<<k),0));}
function incidence2(a,b,V){
 const labels=[];
 for(let r of [a,b]){
  let pcs=Array.from({length:6},(_,i)=>1<<i);
  for(let [k,[i,j]] of pairs.entries())if(r>>k&1&&(V>>i&1)&&(V>>j&1)){
   let p=pcs[i]|pcs[j];for(let z=0;z<6;z++)if(p>>z&1)pcs[z]=p;
  }
  labels.push(pcs);
 }
 let verts=0,e=0,adj=new Map;
 for(let i=0;i<6;i++)if(V>>i&1){let u=labels[0][i],v=64+labels[1][i];if(!adj.has(u))adj.set(u,[]);if(!adj.has(v))adj.set(v,[]);adj.get(u).push(v);adj.get(v).push(u);e++;}
 let comp=0,seen=new Set;
 for(let v of adj.keys())if(!seen.has(v)){comp++;seen.add(v);let q=[v];while(q.length)for(let w of adj.get(q.pop()))if(!seen.has(w)){seen.add(w);q.push(w);}}
 return e===adj.size-comp;
}
if(equivs.size!==203)throw Error("partition count");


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
 for(let E=0;E<m;E++){let k=pop(E);if(k%2||forest(E)<0||!matched(E))continue;let mask=63&~E;
  for(let X=mask;;X=(X-1)&mask){let c=forest(E|X);if(c>=0){let key=[X,E&63,c].join();got.set(key,Math.max(got.get(key)??-1,k/2));}if(!X)break;}
 }
 if(got.size!==expected.size)throw Error("literal profile cardinality mismatch");
 for(let [key,k] of expected)if(got.get(key)!==k)throw Error("literal profile mismatch "+key);
 return expected;
}

const cache=new Map;
function ok(c,r,v){let key=(c*32768+r)*64+v;if(cache.has(key))return cache.get(key);const val=merge(c,r,v);if(val!==incidence2(c,r,v))throw Error("audit");cache.set(key,val);return val;}
function pop(z){let ans=0;for(;z;z&=z-1)ans++;return ans;}
const parts=[...equivs];
function liftTable(P){let T=parts.map(_=>new Int8Array(4096).fill(-1));for(let [key,k] of P){let [x,y,c]=key.split(",").map(Number);for(let i=0;i<parts.length;i++)if(ok(c,parts[i],x|y))T[i][64*x+y]=Math.max(T[i][64*x+y],k);}for(let Trow of T)for(let b=0;b<6;b++)for(let x=0;x<64;x++)for(let y=0;y<64;y++)if(y>>b&1)Trow[64*x+y]=Math.max(Trow[64*x+y],Trow[64*x+(y^(1<<b))]);return T;}
function test(S,T){let cnt=0,min=99;for(let [key,k] of S){let [x,y,c]=key.split(",").map(Number);for(let i=0;i<parts.length;i++)if(ok(c,parts[i],x|y)){cnt++;min=Math.min(min,T[i][64*x+y]-k)}}return [cnt,min]}
function hex(mask){let ed=[],n=12;for(let i=0;i<6;i++)for(let [j,b,a] of [[i,6+i,6+(i+1)%6],[6+i,i,6+i]])if(mask>>j&1){ed.push([a,n],[n,b]);n++;}else ed.push([a,b]);return [n,ed];}
function rep(A,q){let ed=[],n=8;for(let i=0;i<6;i++){let a=i,b=A>>i&1?6:7;for(let k=0;k<q[i];k++){ed.push([a,n]);a=n++;}ed.push([a,b]);}return [n,ed];}

let [n,ed]=hex(0);const P=endpointAudit(n,ed,graphProfile(n,ed)),T=liftTable(P),rows=[];
for(let [a,b] of pairs)for(let A=1;A<64;A++)if(!(A>>a&1)&&!(A>>b&1)&&pop(A)===2&&A<((63^A)^(1<<a)^(1<<b))){
 let e=[[a,b],[6,7]];for(let i=0;i<6;i++)if(i!==a&&i!==b)e.push([i, A>>i&1?6:7]);const S=endpointAudit(8,e,graphProfile(8,e));rows.push([a,b,A,P.size,S.size,...test(S,T)]);}
if(rows.length!==45||rows.some(r=>r[5]!==49934||r[6]!==1))throw Error("coverage/minimum");
const canonical=rows.map(r=>JSON.stringify(r)).join("\n")+"\n";
console.log(canonical.trimEnd());
console.log("rows",rows.length,"cases",rows.reduce((p,r)=>p+r[5],0),"sha256",require("node:crypto").createHash("sha256").update(canonical).digest("hex"));
