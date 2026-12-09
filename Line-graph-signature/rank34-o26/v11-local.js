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

function withmarksTwoBlocks(SE,n,owners,markedFund,want=5,ignoreUnmarked=false,block=-1,cross=false){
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

function dedup(F){
function iso(A,B){
 let n=A.length,a=Array(n).fill(-1),D=A.map(x=>x.toString(2).replaceAll('0','').length),D2=B.map(x=>x.toString(2).replaceAll('0','').length),used=0;
 function recur(k){if(k===n)return true;let v=-1,best=-1;for(let w=0;w<n;w++)if(a[w]<0){let p=0;for(let u=0;u<n;u++)if(a[u]>=0&&(A[w]>>u&1))p++;if(p>best){best=p;v=w}}
 outer:for(let w=0;w<n;w++)if(!(used>>w&1)&&D[v]===D2[w]){for(let u=0;u<n;u++)if(a[u]>=0&&(A[v]>>u&1)!==(B[w]>>a[u]&1))continue outer;a[v]=w;used|=1<<w;if(recur(k+1))return true;used&=~(1<<w);a[v]=-1}return false}
 return recur(0)}
function sig(A){let c=[];
for(let v=0;v<15;v++){let mask=1<<v,layer=mask,z=[];while(layer){let d=0;for(let w=0;w<15;w++)if(layer>>w&1)d|=A[w];d&=~mask;z.push(layer.toString(2).replaceAll('0','').length);mask|=d;layer=d}c.push(z.join(''))}return c.sort().join('|')}
let keys=new Map(),fewer=[];
for(let E of F){let A=Array(15).fill(0);for(let[x,y]of E){A[x]|=1<<y;A[y]|=1<<x}
let z=sig(A),r=keys.get(z)||[];if(r.some(B=>iso(A,B)))continue;r.push(A);keys.set(z,r);fewer.push(E)}
return fewer;}

function fewCuts(SE,n,owners,markedFund,want=5,ignoreUnmarked=false,block=-1,cross=false){
let stats=[], total=0,fails=[];
function witness(J,P,omit,cp=-1,marks=0){
 let N=n,E=[];for(let i=0;i<SE.length;i++){let [x,y]=SE[i];if(J>>i&1){E.push([x,N],[N,y]);N++}else E.push([x,y])}
 let crossMarked=cp>=0&&(marks>>owners.indexOf(cp)&1); let G=E.concat(P.filter(x=>x!==omit).map(x=>[x,N])); if(crossMarked)G.push([cp,N]);
 function ac(s){let A=Array.from({length:N+1},(_,i)=>i);function r(x){while(A[x]!==x)x=A[x];return x}for(let[x,y]of G)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;A[a]=b}return true}
 function match(i,s,t){if(!ac(s))return false;if(t===want-(cp>=0?1:0))return true;for(let j=i;j<E.length;j++){let[x,y]=E[j],m=(1<<x)|(1<<y);if(x!==block&&y!==block&&!(s&m)&&match(j+1,s|m,t+1))return true}return false}
 return match(0,(1<<N)|(cp>=0&&!crossMarked?1<<cp:0),0);
}
for(let S=0;S<1;S++){
 let c=S.toString(2).replaceAll('0','').length; if(c>markedFund)continue; let k=Math.max(0,markedFund-c);
 let P=owners.filter((_,i)=>!(S>>i&1)), layers=[[0]], depth=0;
 for(;depth<=k&&layers[depth].length;depth++){
   const next=new Set();
   for(let J of layers[depth]){total++;
    if((cross&&owners.some(p=>witness(J,P,-1,p,S)))||(ignoreUnmarked?(P.length?P:[-1]):[-1]).some(p=>witness(J,P,p)))continue;
    if(depth===k){fails.push([S,J]);continue}
    for(let j=0;j<SE.length;j++)if(!(J>>j&1))next.add(J|(1<<j))
   }
   layers.push([...next]);
 }
 stats.push(layers.map(x=>x.length));
 if(fails.length)return [false,total,fails,stats];
}
return [true,total,[],stats]}

function allCuts(SE,n,owners,markedFund,want=5,ignoreUnmarked=false,block=-1,cross=false){
let stats=[], total=0,fails=[];
function witness(J,P,omit,cp=-1,marks=0){
 let N=n,E=[];for(let i=0;i<SE.length;i++){let [x,y]=SE[i];if(J>>i&1){E.push([x,N],[N,y]);N++}else E.push([x,y])}
 let crossMarked=cp>=0&&(marks>>owners.indexOf(cp)&1); let G=E.concat(P.filter(x=>x!==omit).map(x=>[x,N])); if(crossMarked)G.push([cp,N]);
 function ac(s){let A=Array.from({length:N+1},(_,i)=>i);function r(x){while(A[x]!==x)x=A[x];return x}for(let[x,y]of G)if((s>>x&1)&&(s>>y&1)){let a=r(x),b=r(y);if(a===b)return false;A[a]=b}return true}
 function match(i,s,t){if(!ac(s))return false;if(t===want-(cp>=0?1:0))return true;for(let j=i;j<E.length;j++){let[x,y]=E[j],m=(1<<x)|(1<<y);if(x!==block&&y!==block&&!(s&m)&&match(j+1,s|m,t+1))return true}return false}
 return match(0,(1<<N)|(cp>=0&&!crossMarked?1<<cp:0),0);
}
for(let S=31;S<32;S++){
 let c=S.toString(2).replaceAll('0','').length; if(c>markedFund)continue; let k=Math.max(0,markedFund-c);
 let P=owners.filter((_,i)=>!(S>>i&1)), layers=[[0]], depth=0;
 for(;depth<=k&&layers[depth].length;depth++){
   const next=new Set();
   for(let J of layers[depth]){total++;
    if((cross&&owners.some(p=>witness(J,P,-1,p,S)))||(ignoreUnmarked?(P.length?P:[-1]):[-1]).some(p=>witness(J,P,p)))continue;
    if(depth===k){fails.push([S,J]);continue}
    for(let j=0;j<SE.length;j++)if(!(J>>j&1))next.add(J|(1<<j))
   }
   layers.push([...next]);
 }
 stats.push(layers.map(x=>x.length));
 if(fails.length)return [false,total,fails,stats];
}
return [true,total,[],stats]}

function affirm(x){if(!x)throw Error('bad local certificate')}
const types0=degkernels(Array(12).fill(3)),types1=degkernels([1,...Array(11).fill(3)]),types2=degkernels([2,2,...Array(10).fill(3)]);
affirm(types0.length===94&&types1.length===120&&types2.length===872);
let b3a=multistub(types0,12,2,[]),b3b=multistub(types1,12,1,[0,0]),b3c=multistub(types2,12,1,[0,1]);
affirm(b3a.length===1&&b3b.length===0&&b3c.length===1);
for(let E of b3a){affirm(withmarks(E,14,[12,13],6,6,true,-1,true)[0]);affirm(withmarks(E,14,[12,13],3,5,false)[0]);}
for(let E of b3c){affirm(withmarksTwoBlocks(E,15,[12],6,6,true,13,true)[0]);affirm(withmarksTwoBlocks(E,15,[12],2,5,false,13)[0]);}
const b4=stubcase(degkernels([2,...Array(10).fill(3)]),11,3);affirm(b4.length===34);
for(let E of b4){affirm(withmarks(E,15,[11,12,13],6,6,true,14,true)[0]);affirm(withmarks(E,15,[11,12,13],4,5,false,14,false)[0]);}
const b5=multistub(simplekernels(10),10,5,[]);affirm(b5.length===1305);
const all=dedup(b5);affirm(all.length===52);
const testCounts=[];
for(let E of all){let a=fewCuts(E,15,[10,11,12,13,14],2,6,true,-1,true),b=allCuts(E,15,[10,11,12,13,14],6,6,true,-1,true);if(!(a[0]&&b[0]))console.log('failure',a,b,E);affirm(a[0]&&b[0]);testCounts.push([a[1],b[1]])}
affirm(testCounts.filter(([a,b])=>a===21&&b===1).length===51&&testCounts.filter(([a,b])=>a===58&&b===1).length===1);
console.log('v11 local exterior profiles: b3 [1,0,1], b4 34, b5 1305 labeled / 52 isomorphism types; all pass.');
