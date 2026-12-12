function graphProfile(n,edges){let prof=new Map;function rec(k,occ){if(k<edges.length){rec(k+1,occ);let [a,b]=edges[k],ab=(1<<a)|(1<<b);if(!(occ&ab))rec(k+1,occ|ab);return;}for(let x=0;x<16;x++){if(x&occ)continue;let tmp=x|occ,par=Array.from({length:n},(_,i)=>i),count=0,cyc=false;const find=i=>{while(par[i]!==i)i=par[i];return i};for(let even=occ;even;even&=even-1)count++;for(let [a,b] of edges){if((tmp&(1<<a))&&(tmp&(1<<b))){let ir=find(a),jr=find(b);if(ir===jr){cyc=true;break}par[ir]=jr;}}if(cyc)continue;let conn=0;for(let [j,[a,b]] of [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]].entries())if((tmp&(1<<a))&&(tmp&(1<<b))&&find(a)===find(b))conn|=1<<j;let key=[x,occ&15,conn].join();prof.set(key,Math.max(prof.get(key)??-1,count/2));}}rec(0,0);return prof}
const pairs=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
function merge(a,b,vertices){
 let arr=[0,1,2,3];const find=j=>arr[j]===j?j:find(arr[j]);
 for(let r of [a,b]){
   let als=[0,1,2,3];const f=j=>als[j]===j?j:f(als[j]);
   for(let k=0;k<6;k++)if(r>>k&1){let [u,v]=pairs[k];if((vertices>>u&1)&&(vertices>>v&1)){let l=f(u),m=f(v);if(l===m)continue;als[l]=m;l=find(u);m=find(v);if(l===m)return false;arr[l]=m;}}
 }return true;
}
let equivs=new Set;
for(let i=0;i<256;i++){let r=[i&3,(i>>2)&3,(i>>4)&3,(i>>6)&3];equivs.add(pairs.reduce((a,[x,y],k)=>a|((r[x]===r[y])<<k),0));}
function incidence2(a,b,V){
 const labels=[];
 for(let r of [a,b]){
  let pcs=Array.from({length:4},(_,i)=>1<<i);
  for(let [k,[i,j]] of pairs.entries())if(r>>k&1&&(V>>i&1)&&(V>>j&1)){
   let p=pcs[i]|pcs[j];for(let z=0;z<4;z++)if(p>>z&1)pcs[z]=p;
  }
  labels.push(pcs);
 }
 let verts=0,e=0,adj=new Map;
 for(let i=0;i<4;i++)if(V>>i&1){let u=labels[0][i],v=16+labels[1][i];if(!adj.has(u))adj.set(u,[]);if(!adj.has(v))adj.set(v,[]);adj.get(u).push(v);adj.get(v).push(u);e++;}
 let comp=0,seen=new Set;
 for(let v of adj.keys())if(!seen.has(v)){comp++;seen.add(v);let q=[v];while(q.length)for(let w of adj.get(q.pop()))if(!seen.has(w)){seen.add(w);q.push(w);}}
 return e===adj.size-comp;
}
if(equivs.size!==15)throw Error("partition count");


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
 for(let E=0;E<m;E++){let k=pop(E);if(k%2||forest(E)<0||!matched(E))continue;let mask=15&~E;
  for(let X=mask;;X=(X-1)&mask){let c=forest(E|X);if(c>=0){let key=[X,E&15,c].join();got.set(key,Math.max(got.get(key)??-1,k/2));}if(!X)break;}
 }
 if(got.size!==expected.size)throw Error("literal profile cardinality mismatch");
 for(let [key,k] of expected)if(got.get(key)!==k)throw Error("literal profile mismatch "+key);
 return expected;
}
const cache=new Int8Array(1<<16);
function ok(c,r,v){let key=(c<<10)|(r<<4)|v,l=cache[key];if(l)return l===2;const val=merge(c,r,v);if(val!==incidence2(c,r,v))throw Error("audit");cache[key]=val?2:1;return val;}

function pop(z){let ans=0;for(;z;z&=z-1)ans++;return ans;}
const parts=[...equivs];
function liftTable(P){let T=parts.map(_=>new Int8Array(256).fill(-1));for(let [key,k] of P){let [x,y,c]=key.split(",").map(Number);for(let i=0;i<parts.length;i++)if(ok(c,parts[i],x|y))T[i][16*x+y]=Math.max(T[i][16*x+y],k);}for(let Trow of T)for(let b=0;b<4;b++)for(let x=0;x<16;x++)for(let y=0;y<16;y++)if(y>>b&1)Trow[16*x+y]=Math.max(Trow[16*x+y],Trow[16*x+(y^(1<<b))]);return T;}
function test(S,T){let cnt=0,min=99;for(let [key,k] of S){let [x,y,c]=key.split(",").map(Number);for(let i=0;i<parts.length;i++)if(ok(c,parts[i],x|y)){cnt++;min=Math.min(min,T[i][16*x+y]-k)}}return [cnt,min];}
function square(s){let e=[],n=8;for(let i=0;i<4;i++){let a=4+i,b=4+((i+1)%4);if(s>>i&1){e.push([a,n],[n,b]);n++;}else e.push([a,b]);e.push([i,a]);}return endpointAudit(n,e,graphProfile(n,e));}
function paired(c,q){let edges=[],n=4;for(let j=0;j<2;j++){let [a,b]=c[j];for(let k=0;k<q[j];k++){edges.push([a,n]);a=n++;}edges.push([a,b]);}return endpointAudit(n,edges,graphProfile(n,edges));}
const rows=[],cacheSub=new Map();let cases=0;
for(let s=0;s<16;s++){let P=square(s),T=liftTable(P),k=pop(s);for(let c of [[[0,1],[2,3]],[[0,2],[1,3]],[[0,3],[1,2]]])for(let q of k===0?[[0,0]]:k===1?[[1,0],[0,1]]:[[1,k-1]]){
 let key=JSON.stringify([c,q]);if(!cacheSub.has(key))cacheSub.set(key,paired(c,q));let S=cacheSub.get(key),[ct,g]=test(S,T);
 if(g!==1)throw Error("gain");cases+=ct;rows.push([s,c,q,P.size,S.size,ct,g]);
 }}
if(rows.length!==60)throw Error("coverage");
const canonical=rows.map(r=>JSON.stringify(r)).join("\n")+"\n";
console.log(canonical.trimEnd());
console.log("rows",rows.length,"cases",cases,"distinct replacements",cacheSub.size,"sha256",require("node:crypto").createHash("sha256").update(canonical).digest("hex"));
