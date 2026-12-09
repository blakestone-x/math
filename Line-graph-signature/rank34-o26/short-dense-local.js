/* Local exterior replays for connected order-26 reached shores in rank 34.
   Keep ordinary girth >=6. No ordinary order-26 graph or marking enumeration. */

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

function degkernels(T){let n=T.length;
let reps=[],keys=new Map(),adj=Array(n).fill(0),D=Array(n).fill(0);
function invariant(A){let c=[];
for(let v=0;v<n;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<n;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
function iso(A,B){let a=Array(n).fill(-1),used=0;
function f(k){if(k===n)return true;let v=-1,s=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>s){v=w;s=p}}
for(let w=0;w<n;w++)if(!(used>>w&1)&&Array.from({length:n},(_,u)=>a[u]<0||(A[v]>>u&1)===(B[w]>>a[u]&1)).every(Boolean)){a[v]=w;used|=1<<w;if(f(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
return f(0)}
function rec(v){if(v===n){let sig=invariant(adj),list=keys.get(sig)||[];if(list.some(a=>iso(a,adj)))return;let A=adj.slice();list.push(A);keys.set(sig,list);reps.push(A.flatMap((a,x)=>Array.from({length:n-x-1},(_,i)=>x+i+1).filter(y=>a>>y&1).map(y=>[x,y])));return}
let map=new Map();for(let u=v+1;u<n;u++)if(D[u]<T[u]){let k=adj[u]+(T[u]<<n);if(!map.has(k))map.set(k,[]);map.get(k).push(u)}
let blocks=[...map.values()];
function fill(i,k){if(!k){rec(v+1);return}if(i>=blocks.length)return;let L=blocks[i];for(let j=0;j<=Math.min(k,L.length);j++){if(j){let u=L[j-1];adj[u]|=1<<v;adj[v]|=1<<u;D[u]++}fill(i+1,k-j)}for(let j=0;j<Math.min(k,L.length);j++){let u=L[j];adj[u]&=~(1<<v);adj[v]&=~(1<<u);D[u]--}}
fill(0,T[v]-D[v])}
rec(0);return reps}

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

function multistub(ks,n,units,roots){
let out=[];
for(let seed of ks){let p=[];
function rec(i,u){if(i===seed.length+roots.length){if(u)return;let E=[],P=n;
for(let j=0;j<seed.length;j++){let[x,y]=seed[j];for(let k=0;k<p[j];k++){E.push([x,P]);x=P++}E.push([x,y])}
let ends=roots.slice();for(let j=0;j<roots.length;j++)for(let k=0;k<p[seed.length+j];k++){E.push([ends[j],P]);ends[j]=P++}
for(let x of ends)E.push([x,P++]);
let A=Array.from({length:P},()=>[]);for(let[x,y]of E){A[x].push(y);A[y].push(x)}
function short(x,v,p,d){if(d===5)return false;return A[x].some(y=>y!==p&&(y===v||short(y,v,x,d+1)))}
if(!A.some((_,v)=>short(v,v,-1,0)))out.push(E);return}
for(let j=0;j<=u;j++){p.push(j);rec(i+1,u-j);p.pop()}}
rec(0,units)}
return out}

function stubcase(kernels,n,units){
let out=[];
for(let seed of kernels)for(let stub=0;stub<=units;stub++){
let p=[];
function rec(i,u){if(i===seed.length){if(u)return;let E=[],P=n;for(let j=0;j<p.length;j++){let[x,y]=seed[j];for(let k=0;k<p[j];k++){E.push([x,P]);x=P++}E.push([x,y])}let s=0;for(let j=0;j<stub+1;j++){E.push([s,P]);s=P++}
let A=Array.from({length:P},()=>[]);for(let[x,y]of E){A[x].push(y);A[y].push(x)}
function short(x,v,p,d){if(d===5)return false;return A[x].some(y=>y!==p&&(y===v||short(y,v,x,d+1)))}
if(!A.some((_,v)=>short(v,v,-1,0)))out.push(E);return}
for(let j=0;j<=u;j++){p.push(j);rec(i+1,u-j);p.pop()}}
rec(0,units-stub);
}
return out}

function withmarks(SE,n,owners,markedFund,want=5,ignoreUnmarked=false,block=-1,cross=false){
let stats=[], total=0,fails=[];
function witness(J,P,omit,cp=-1,marks=0){
 let N=n,E=[];for(let i=0;i<SE.length;i++){let [x,y]=SE[i];if(J>>i&1){E.push([x,N],[N,y]);N++}else E.push([x,y])}
 let crossMarked=cp>=0&&(marks>>owners.indexOf(cp)&1); let G=E.concat(P.filter(x=>x!==omit).map(x=>[x,N])); if(crossMarked)G.push([cp,N]);
 function ac(s){let A=Array.from({length:N+1},(_,i)=>i);function r(x){while(A[x]!==x)x=A[x];return x}for(let[x,y]of G)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;A[a]=b}return true}
 function match(i,s,t){if(!ac(s))return false;if(t===want-(cp>=0?1:0))return true;for(let j=i;j<E.length;j++){let[x,y]=E[j],m=(1<<x)|(1<<y);if(x!==block&&y!==block&&!(s&m)&&match(j+1,s|m,t+1))return true}return false}
 return match(0,(1<<N)|(cp>=0&&!crossMarked?1<<cp:0),0);
}
for(let S=0;S<1<<owners.length;S++){
 let c=S.toString(2).replaceAll('0','').length; if(c>markedFund)continue; let k=Math.max(0,markedFund-c);
 let P=owners.filter((_,i)=>!(S>>i&1)), layers=[[0]], depth=0;
 for(;depth<=k&&layers[depth].length;depth++){
   const next=new Set();
   for(let J of layers[depth]){total++;
    if((ignoreUnmarked?(P.length?P:[-1]):[-1]).some(p=>witness(J,P,p))||(cross&&owners.some(p=>witness(J,P,-1,p,S))))continue;
    if(depth===k){fails.push([S,J]);continue}
    for(let j=0;j<SE.length;j++)if(!(J>>j&1))next.add(J|(1<<j))
   }
   layers.push([...next]);
 }
 stats.push(layers.map(x=>x.length));
 if(fails.length)return [false,total,fails,stats];
}
return [true,total,[],stats]}

function withmarks2(SE,n,owners,markedFund,want=5,ignoreUnmarked=false,block=-1,cross=false){
let stats=[], total=0,fails=[];
function witness(J,P,omit,cp=-1,marks=0){
 let N=n,E=[];for(let i=0;i<SE.length;i++){let [x,y]=SE[i];if(J>>i&1){E.push([x,N],[N,y]);N++}else E.push([x,y])}
 let crossMarked=cp>=0&&(marks>>owners.indexOf(cp)&1); let G=E.concat(P.filter(x=>x!==omit).map(x=>[x,N])); if(crossMarked)G.push([cp,N]);
 function ac(s){let A=Array.from({length:N+1},(_,i)=>i);function r(x){while(A[x]!==x)x=A[x];return x}for(let[x,y]of G)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;A[a]=b}return true}
 function match(i,s,t){if(!ac(s))return false;if(t===want-(cp>=0?1:0))return true;for(let j=i;j<E.length;j++){let[x,y]=E[j],m=(1<<x)|(1<<y);if(![block,block+1].includes(x)&&![block,block+1].includes(y)&&!(s&m)&&match(j+1,s|m,t+1))return true}return false}
 return match(0,(1<<N)|(cp>=0&&!crossMarked?1<<cp:0),0);
}
for(let S=0;S<1<<owners.length;S++){
 let c=S.toString(2).replaceAll('0','').length; if(c>markedFund)continue; let k=Math.max(0,markedFund-c);
 let P=owners.filter((_,i)=>!(S>>i&1)), layers=[[0]], depth=0;
 for(;depth<=k&&layers[depth].length;depth++){
   const next=new Set();
   for(let J of layers[depth]){total++;
    if((ignoreUnmarked?(P.length?P:[-1]):[-1]).some(p=>witness(J,P,p))||(cross&&owners.some(p=>witness(J,P,-1,p,S))))continue;
    if(depth===k){fails.push([S,J]);continue}
    for(let j=0;j<SE.length;j++)if(!(J>>j&1))next.add(J|(1<<j))
   }
   layers.push([...next]);
 }
 stats.push(layers.map(x=>x.length));
 if(fails.length)return [false,total,fails,stats];
}
return [true,total,[],stats]}

function but1(n){
let reps=[],keys=new Map(),adj=Array(n).fill(0),D=Array(n).fill(0);
function invariant(A){let c=[];
for(let v=0;v<n;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<n;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
function iso(A,B){let a=Array(n).fill(-1),used=0;
function f(k){if(k===n)return true;let v=-1,s=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>s){v=w;s=p}}
for(let w=0;w<n;w++)if(!(used>>w&1)&&Array.from({length:n},(_,u)=>a[u]<0||(A[v]>>u&1)===(B[w]>>a[u]&1)).every(Boolean)){a[v]=w;used|=1<<w;if(f(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
return f(0)}
function rec(v){if(v===n){let sig=invariant(adj),list=keys.get(sig)||[];if(list.some(a=>iso(a,adj)))return;let A=adj.slice();list.push(A);keys.set(sig,list);reps.push(A.flatMap((a,x)=>Array.from({length:n-x-1},(_,i)=>x+i+1).filter(y=>a>>y&1).map(y=>[x,y])));return}
let map=new Map();for(let u=v+1;u<n;u++)if(D[u]<(u===0?2:3)){let k=adj[u];if(!map.has(k))map.set(k,[]);map.get(k).push(u)}
let blocks=[...map.values()];
function fill(i,k){if(!k){rec(v+1);return}if(i>=blocks.length)return;let L=blocks[i];for(let j=0;j<=Math.min(k,L.length);j++){if(j){let u=L[j-1];adj[u]|=1<<v;adj[v]|=1<<u;D[u]++}fill(i+1,k-j)}for(let j=0;j<Math.min(k,L.length);j++){let u=L[j];adj[u]&=~(1<<v);adj[v]&=~(1<<u);D[u]--}}
fill(0,(v===0?2:3)-D[v])}
rec(0);return reps}

function sev(kernels){
let counts=[];
for(let seed of kernels)for(let stub=0;stub<=5;stub++){
let count=0,ok=0,p=[];
function run(E,n){let r=n-1,A=Array.from({length:n},()=>[]);for(let[x,y]of E){A[x].push(y);A[y].push(x)}
function short(x,v,p,d){if(d===5)return false;return A[x].some(y=>y!==p&&(y===v||short(y,v,x,d+1)))}
if(A.some((_,v)=>short(v,v,-1,0)))return -1;
for(let q=7;q<r;q++){let F=E.concat(Array.from({length:r-7},(_,i)=>[i+7,n]).filter(([v])=>v!==q));
function forest(s){let P=Array.from({length:n+1},(_,i)=>i);function rt(x){while(P[x]!==x)x=P[x];return x}
for(let[x,y]of F)if((s>>x&1)&&(s>>y&1)){let a=rt(x),b=rt(y);if(a===b)return false;P[a]=b}return true}
function match(j,s,k){if(!forest(s))return false;if(k===4)return true;for(let i=j;i<E.length;i++){let[x,y]=E[i],m=(1<<x)|(1<<y);if(x!==r&&y!==r&&!(s&m)&&match(i+1,s|m,k+1))return true}return false}
if(match(0,1<<n,0))return 1}
return 0}
function rec(i,u){if(i===seed.length){if(u)return;let E=[],P=7;for(let j=0;j<p.length;j++){let[x,y]=seed[j];for(let k=0;k<p[j];k++){E.push([x,P]);x=P++}E.push([x,y])}let s=0;for(let j=0;j<stub+1;j++){E.push([s,P]);s=P++}
let a=run(E,P);if(a>=0){count++;ok+=a;if(!a)counts.push(['FAIL',E])}return}
for(let j=0;j<=u;j++){p.push(j);rec(i+1,u-j);p.pop()}}
rec(0,5-stub);counts.push([stub,count,ok])
}
return counts}

function affirm(x){if(!x)throw Error('failure')}
let k6=simplekernels(6),k8=simplekernels(8),k10=simplekernels(10);
let f=but1(7);affirm(f.length===4);
let a=sev(f);affirm(a.length===24&&a.reduce((t,s)=>t+s[1],0)===102&&a.every(z=>z[1]===z[2]));
let s1=dou(k8,8,5,4,false),s2=dou(k6,6,7,4,true);
affirm(s1[0]===28&&s1[1]===28&&s2[0]===936&&s2[1]===936);
let coreF13=dou(k10,10,3,5,false); let f13=coreF13[2]; affirm(coreF13[0]===5&&f13.length===5);
for(let E of f13){
  affirm(withmarks(E,13,[10,11,12],5,5,true,-1,true)[0]);
  affirm(withmarks(E,13,[10,11,12],2,4,false)[0]);
}
let f14a=multistub(k10,10,4,[]);affirm(f14a.length===110);
for(let E of f14a){
  affirm(withmarks(E,14,[10,11,12,13],5,5,false)[0]);
  affirm(withmarks(E,14,[10,11,12,13],4,5,true)[0]);
}
let core11=but1(11);affirm(core11.length===120);
let f14b=stubcase(core11,11,2);affirm(f14b.length===1);
for(let E of f14b){
  affirm(withmarks(E,14,[11,12],3,5,false,13)[0]);
  affirm(withmarks(E,14,[11,12],3,5,true,13)[0]);
  let fail=withmarks(E,14,[11,12],2,5,true,13);
  affirm(!fail[0]&&JSON.stringify(fail[2])==='[[3,0]]');
}
let f14c=multistub(k8,8,6,[]);affirm(f14c.length===486);
let z=0,t=0; for(let E of f14c){let v=withmarks(E,14,[8,9,10,11,12,13],5,5,true,-1,true);if(!v[0]){console.log("fail f14c",E,v);break}z++;t+=v[1]}console.log("v12b6",z,t);affirm(z===486);
let f14d=stubcase(but1(9),9,4);affirm(f14d.length===31);
for(let E of f14d)affirm(withmarks(E,14,[9,10,11,12],0,5,true,13,true)[0]);
let q0=degkernels([2,2,...Array(8).fill(3)]),q1=degkernels([1,...Array(9).fill(3)]);
affirm(q0.length===120&&q1.length===20);
let f14e=multistub(q0,10,2,[0,1]),f14f=multistub(q1,10,2,[0,0]);affirm(f14e.length===2&&f14f.length===0);
for(let E of f14e){
  affirm(withmarks2(E,14,[10,11],5,5,true,12,true)[0]);
  affirm(withmarks2(E,14,[10,11],1,4,false,12,false)[0]);
  // c=2 has no hub edges and hence needs no further check: ≥13 ext edges.
}
console.log('All local v12/13 short-shore checks passed');
