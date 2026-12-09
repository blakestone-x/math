function simplekernels(n){
let reps=[],keys=new Map(),adj=Array(n).fill(0),D=Array(n).fill(0);
function invariant(A){let c=[];
for(let v=0;v<n;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<n;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
function iso(A,B){let a=Array(n).fill(-1),used=0;
function f(k){if(k===n)return true;let v=-1,s=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>s){v=w;s=p}}
for(let w=0;w<n;w++)if(!(used>>w&1)&&Array.from({length:n},(_,u)=>a[u]<0||(A[v]>>u&1)===(B[w]>>a[u]&1)).every(Boolean)){a[v]=w;used|=1<<w;if(f(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
return f(0)}
function rec(v){if(v===n){let sig=invariant(adj),list=keys.get(sig)||[];if(list.some(a=>iso(a,adj)))return;let A=adj.slice();list.push(A);keys.set(sig,list);reps.push(A.flatMap((a,x)=>Array.from({length:n-x-1},(_,i)=>x+i+1).filter(y=>a>>y&1).map(y=>[x,y])));return}
let map=new Map();for(let u=v+1;u<n;u++)if(D[u]<3){let k=adj[u];if(!map.has(k))map.set(k,[]);map.get(k).push(u)}
let blocks=[...map.values()];
function fill(i,k){if(!k){rec(v+1);return}if(i>=blocks.length)return;let L=blocks[i];for(let j=0;j<=Math.min(k,L.length);j++){if(j){let u=L[j-1];adj[u]|=1<<v;adj[v]|=1<<u;D[u]++}fill(i+1,k-j)}for(let j=0;j<Math.min(k,L.length);j++){let u=L[j];adj[u]&=~(1<<v);adj[v]&=~(1<<u);D[u]--}}
fill(0,3-D[v])}
rec(0);return reps}

function multis(n){
let ret=[],seen=new Set(),deg=Array(n).fill(0),E=[];
function filler(v){if(v===n){let G=E.map(x=>x.slice());let key=a=>a.map(([x,y])=>x*n+y).sort((a,b)=>a-b).join(',');if(seen.has(key(G)))return;ret.push(G);let p=[];function perms(){if(p.length===n){seen.add(key(G.map(([x,y])=>[Math.min(p[x],p[y]),Math.max(p[x],p[y])])));return}for(let u=0;u<n;u++)if(!p.includes(u)){p.push(u);perms();p.pop()}}perms();return}
function ns(u,k){if(!k){filler(v+1);return}for(let w=u;w<n;w++)if(deg[w]<3){E.push([v,w]);deg[w]++;ns(w,k-1);deg[w]--;E.pop()}}
ns(v+1,3-deg[v]);if(deg[v]<=1){E.push([v,v]);ns(v+1,1-deg[v]);E.pop()}}
filler(0);return ret}

function v14(k8,k6){
let result=[];
function cert(E,n,start,forbid=-1,allowIgnore=false,want=3){
let A=Array.from({length:n},()=>[]);for(let [x,y] of E){A[x].push(y);A[y].push(x)}
function short(x,r,w,d){if(d===5)return false;return A[x].some(y=>y!==w&&(y===r||short(y,r,x,d+1)))}
if(A.some((_,v)=>short(v,v,-1,0)))return -1;
for(let omit=start-1;omit<n;omit++){
if(!allowIgnore&&omit!==start-1)break;
let F=E.concat(Array.from({length:n-start},(_,i)=>[i+start,n]).filter(([q])=>q!==omit&&q!==forbid));
function forest(s){let P=Array.from({length:n+1},(_,i)=>i);function r(x){while(P[x]!==x)x=P[x];return x}
for(let [x,y] of F)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;P[a]=b}return true}
function trial(j,s,k){if(!forest(s))return false;if(k===want)return true;for(let i=j;i<E.length;i++){let [x,y]=E[i],z=(1<<x)|(1<<y);if(x!==forbid&&y!==forbid&&!(s&z)&&trial(i+1,s|z,k+1))return true}return false}
if(trial(0,1<<n,0))return 1}
return 0}
for(let [kernels,k,units,want,allowIgnore] of [[k8,8,4,4,false],[k6,6,6,3,false]]){
let count=0,ok=0;
for(let seed of kernels){
let p=[];
function walk(i,rem,two){if(i===seed.length){if(rem)return;let E=[],a=k;
for(let j=0;j<seed.length;j++){let [x,y]=seed[j];for(let z=0;z<p[j];z++){E.push([x,a]);x=a++}E.push([x,y])}
let r=cert(E,a,k,-1,allowIgnore,want);if(r>=0){count++;ok+=r;if(!r)result.push(['FAIL',k,p.slice(),E])}return}
for(let t=0;t<=Math.min(rem,two?1:2);t++){p.push(t);walk(i+1,rem-t,two||t===2);p.pop()}}
walk(0,units,false)}
result.push([k,count,ok])}
return result}

function do14(multis){
let ret=[];
function cert(E,base,n,block=-1){
let hash=new Set(),A=Array.from({length:n},()=>[]);for(let[x,y]of E){let key=Math.min(x,y)*n+Math.max(x,y);if(x===y||hash.has(key))return -1;hash.add(key);A[x].push(y);A[y].push(x)}
function short(x,r,w,d){if(d===5)return false;return A[x].some(y=>y!==w&&(y===r||short(y,r,x,d+1)))}
if(A.some((_,v)=>short(v,v,-1,0)))return -1;
for(let omit=base;omit<n;omit++){if(omit===block)continue;
let F=E.concat(Array.from({length:n-base},(_,i)=>[i+base,n]).filter(([q])=>q!==omit&&q!==block));
function forest(s){let P=Array.from({length:n+1},(_,i)=>i);function r(x){while(P[x]!==x)x=P[x];return x}
for(let [x,y] of F)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;P[a]=b}return true}
function trial(j,s,k){if(!forest(s))return false;if(k===3)return true;for(let i=j;i<E.length;i++){let [x,y]=E[i],z=(1<<x)|(1<<y);if(x!==block&&y!==block&&!(s&z)&&trial(i+1,s|z,k+1))return true}return false}
if(trial(0,1<<n,0))return 1}
return 0}
function expand(seed,u,base){let E=[],a=base;for(let i=0;i<seed.length;i++){let[x,y]=seed[i];for(let j=0;j<u[i];j++){E.push([x,a]);x=a++}E.push([x,y])}return [E,a]}
for(let seed of multis){let count=0,ok=0,u=[];
function rec(i,r){if(i===6){if(r)return;let [E,n]=expand(seed,u,4);let a=cert(E,4,n);if(a>=0){count++;ok+=a;if(!a)ret.push(['FAIL8',E]);}return}
for(let p=0;p<=r;p++){u.push(p);rec(i+1,r-p);u.pop()}}
rec(0,8);ret.push(['b8',count,ok])}
let C=[];for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)C.push([i,j]);
let ns=[[0,0],[0,0],[0,0]];
for(let m=0;m<1024;m++){if(m.toString(2).replaceAll('0','').length!==7)continue;let seed=C.filter((_,k)=>m>>k&1),D=Array(5).fill(0);for(let [x,y]of seed){D[x]++;D[y]++}if(D.filter(d=>d===3).length!==4||!D.includes(2))continue;let root=D.indexOf(2);
for(let i=0;i<7;i++)for(let j=i;j<7;j++)for(let k=-1;k<7;k++){
if(k===i||k===j||i===j&&k>=0)continue;let u=Array(7).fill(1);u[i]=0;u[j]=0;if(k>=0)u[k]=2;
let [E,n]=expand(seed,u,5);if(i===j||k>=0)E.push([root,n++]);else {E.push([root,n]);E.push([n,n+1]);n+=2}
let a=cert(E,5,n,n-1);let t=i===j?0:k<0?1:2;if(a>=0){ns[t][0]++;ns[t][1]+=a;if(!a)ret.push(['FAIL7',t,E]);}
}}
return ret.concat(ns)}

function dou(kernels,base,units,want,ignore,maxRep=units){
let R=[];
function certify(E,n){
let hash=new Set(),A=Array.from({length:n},()=>[]);for(let[x,y]of E){let key=Math.min(x,y)*n+Math.max(x,y);if(x===y||hash.has(key))return -1;hash.add(key);A[x].push(y);A[y].push(x)}
function short(x,r,w,d){if(d===5)return false;return A[x].some(y=>y!==w&&(y===r||short(y,r,x,d+1)))}
if(A.some((_,v)=>short(v,v,-1,0)))return -1;
for(let omit=base;omit<(ignore?n:base+1);omit++){
let F=E.concat(Array.from({length:n-base},(_,i)=>[i+base,n]).filter(([q])=>!ignore||q!==omit));
function forest(s){let P=Array.from({length:n+1},(_,i)=>i);function r(x){while(P[x]!==x)x=P[x];return x}for(let[x,y]of F)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;P[a]=b}return true}
function trial(j,s,k){if(!forest(s))return false;if(k===want)return true;for(let i=j;i<E.length;i++){let[x,y]=E[i],z=(1<<x)|(1<<y);if(!(s&z)&&trial(i+1,s|z,k+1))return true}return false}
if(trial(0,1<<n,0))return 1}
return 0}
let count=0,ok=0;
for(let seed of kernels){let u=[];
function rec(i,r,rep){if(i===seed.length){if(r)return;let E=[],a=base;for(let j=0;j<seed.length;j++){let[x,y]=seed[j];for(let t=0;t<u[j];t++){E.push([x,a]);x=a++}E.push([x,y])}
let res=certify(E,a);if(res>=0){count++;ok+=res;if(!res)R.push(E)}return}
for(let j=0;j<=r&&Math.max(0,j-1)+rep<=maxRep;j++){u.push(j);rec(i+1,r-j,rep+Math.max(0,j-1));u.pop()}}
rec(0,units,0)}
return [count,ok,R]}

function dec(E){
let ports=[10,11,12],result=[];
for(let c=3;c>=0;c--){let count=0,ok=0,fails=[];
function test(J,mask){let n=13,F=[];for(let z=0;z<E.length;z++){let[x,y]=E[z];if(J.includes(z)){F.push([x,n],[n,y]);n++}else F.push([x,y])}
let L=F.concat(ports.filter((_,i)=>!(mask>>i&1)).map(x=>[x,n]));
function forest(s){let P=Array.from({length:n+1},(_,i)=>i);function r(x){while(P[x]!==x)x=P[x];return x}for(let[x,y]of L)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;P[a]=b}return true}
function trial(j,s,k){if(!forest(s))return false;if(k===5)return true;for(let i=j;i<F.length;i++){let[x,y]=F[i],z=(1<<x)|(1<<y);if(!(s&z)&&trial(i+1,s|z,k+1))return true}return false}
return trial(0,1<<n,0)}
for(let mask=0;mask<8;mask++)if(mask.toString(2).replaceAll('0','').length===c){
let J=[];function rec(j,k){if(!k){count++;if(test(J,mask))ok++;else if(fails.length<3)fails.push([J.slice(),mask]);return}for(let i=j;i<=E.length-k;i++){J.push(i);rec(i+1,k-1);J.pop()}}
rec(0,4-c)}
result.push([c,count,ok,fails])
}
return result}

function small(){let ret=[];
for(let seed of [[[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5]],[[0,1],[1,2],[0,2],[3,4],[4,5],[3,5],[0,3],[1,4],[2,5]]]){
let count=0,passed=0;
for(let s=0;s<512;s++)if(s.toString(2).replaceAll('0','').length===4){
let E=[],p=6;for(let i=0;i<9;i++){let [x,y]=seed[i];if(s>>i&1)E.push([x,y]);else{E.push([x,p],[p,y]);p++}}
let A=Array.from({length:11},()=>[]);for(let [x,y] of E){A[x].push(y);A[y].push(x)}
function short(x,r,w,d){if(d===5)return false;return A[x].some(y=>y!==w&&(y===r||short(y,r,x,d+1)))}
if(A.some((_,v)=>short(v,v,-1,0)))continue;
count++;
function forest(s){let P=Array.from({length:12},(_,i)=>i);function r(x){while(P[x]!==x)x=P[x];return x}
for(let [x,y] of E.concat(Array.from({length:5},(_,i)=>[i+6,11])))if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;P[a]=b}return true}
function trial(j,s,k){if(!forest(s))return false;if(k===3)return true;for(let i=j;i<E.length;i++){let [x,y]=E[i],z=(1<<x)|(1<<y);if(!(s&z)&&trial(i+1,s|z,k+1))return true}return false}
if(trial(0,1<<11,0))passed++;else ret.push(['FAIL',seed,s,E])}
ret.push([count,passed])}return ret}

function ensure(x){if(!x)throw Error('failed certificate')}
function exteriorPairs(E){
 const out=new Set();
 function trial(j,s,k){
  if(k===4){
    let p=Array.from({length:12},(_,i)=>i);
    function r(x){while(x!==p[x])x=p[x];return x}
    for(let [x,y]of E)if((s>>x&1)&&(s>>y&1)){if(r(x)===r(y))return;p[r(x)]=r(y)}
    let c={};for(let x=8;x<12;x++)if(s>>x&1)(c[r(x)]??=[]).push(x);
    let keys=Object.values(c).filter(a=>a.length>=2);
    if(keys.length===1&&keys[0].length===2)out.add(keys[0].join(','));
    return;
  }
  for(let i=j;i<E.length;i++){let[x,y]=E[i],m=(1<<x)|(1<<y);if(!(s&m))trial(i+1,s|m,k+1)}
 }
 trial(0,0,0);return [...out].sort();
}
const k6=simplekernels(6),k8=simplekernels(8),k10=simplekernels(10);
ensure(k6.length===2&&k8.length===6&&k10.length===21);
let r=v14(k8,k6);
ensure(JSON.stringify(r.slice(1))==='[[8,1,0],[6,130,130]]');
const ps=exteriorPairs(r[0][3]);ensure(ps.length===4);
const pd=Array(4).fill(0);
for(let pp of ps)for(let x of pp.split(','))pd[+x-8]++;
ensure(pd.every(x=>x===2));
let s=do14(multis(4));
ensure(JSON.stringify(s.slice(-3))==='[[60,60],[30,30],[750,750]]');
ensure(JSON.stringify(s.slice(0,-3))==='[["b8",0,0],["b8",0,0],["b8",0,0],["b8",13,13],["b8",0,0],["b8",246,246],["b8",0,0],["b8",0,0]]');
let d=dou(k10,10,3,5,false);ensure(d[0]===5&&d[1]===0&&d[2].length===5);
for(let F of d[2])ensure(JSON.stringify(dec(F))==='[[3,18,18,[]],[2,459,459,[]],[1,2448,2448,[]],[0,3060,3060,[]]]');
ensure(JSON.stringify(small())==='[[9,9],[0,0]]');
console.log('v13 k2 decorated:',d[0], 'v14 k0',s,'v14 k1/k2',r.slice(1),'v14 pairs',ps, 'v15 k2:',small());
