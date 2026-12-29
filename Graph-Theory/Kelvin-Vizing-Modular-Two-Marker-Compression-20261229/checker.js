let seed=20261229; function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n}; const bit=i=>1<<i;
function hood(adj,A){let h=0;for(let i=0;i<adj.length;i++)if(A&bit(i))h|=adj[i];return h}
function cover(adj,X){let b=adj.length+1;for(let a=0;a<1<<adj.length;a++)if(pc(a)<b&&(hood(adj,a)&X)===X)b=pc(a);return b}
function valid(adj,gr){for(let a=0;a<1<<adj.length;a++){let h=hood(adj,a),c=0;for(let g of gr)if((g&a)||((g&h)===g))c++;if(c>pc(a))return false}return true}
function groups(adj,X,k){if(k===0)return [];let ix=[];for(let i=0;i<adj.length;i++)if(X&bit(i))ix.push(i);let gr=Array(k).fill(0),ans;function rec(t,used){if(t===ix.length){if(used===k&&valid(adj,gr)){ans=gr.slice();return true}return false}if(ix.length-t<k-used)return false;
// allow unused target points
if(rec(t+1,used))return true;
for(let j=0;j<Math.min(k,used+1);j++){gr[j]|=bit(ix[t]);if(rec(t+1,Math.max(used,j+1)))return true;gr[j]^=bit(ix[t])}return false}
if(!rec(0,0))throw Error("no fair quotient groups");return ans}
let count=0,tests=0,compTests=0,double=0,zero=0,nonDH=0,productCases=0,productSets=0,productDominators=0;
for(let f=0;f<600;f++){
let n=2+rand(4),q=[3,3];for(let i=2;i<n;i++){let v=rand(i),mode=rand(3),N=mode===0?bit(v): q[v] &~bit(v);if(mode===2)N|=bit(v);if(!N){N=bit(v)}for(let j=0;j<i;j++)if(N&bit(j))q[j]|=bit(i);q.push(N|bit(i))}
let s=Array.from({length:n},()=>1+rand(3)), off=[],N=0;for(let i=0;i<n;i++){off.push(N);N+=s[i]}if(N>12)continue;
let a=Array.from({length:N},(_,i)=>bit(i)), masks=s.map((x,i)=>((1<<x)-1)<<off[i]);for(let i=0;i<n;i++){for(let u=off[i];u<off[i]+s[i];u++){for(let v=u+1;v<off[i]+s[i];v++)if(rand(3)===0){a[u]|=bit(v);a[v]|=bit(u)}for(let j=0;j<n;j++)if(j!==i&&(q[i]&bit(j)))a[u]|=masks[j]}}
let X=rand(1<<N),local=[],marker=[],cmp=[],Xc=0;
for(let i=0;i<n;i++){let T=X&masks[i],uni=false;for(let u=off[i];u<off[i]+s[i];u++)if((a[u]&T)===T)uni=true;
local.push([]);marker.push([]);
if(!T||uni){if(!T)zero++;local[i].push(T);marker[i].push(cmp.length);cmp.push(0);if(T)Xc|=bit(cmp.length-1)}
else {double++; let max=-1,cut=0;for(let L=T;L;L=(L-1)&T){let R=T^L,c=0;for(let u=off[i];u<off[i]+s[i];u++)if(L&bit(u))c+=pc(R&~a[u]);if(c>max){max=c;cut=L}}if(!cut||cut===T)throw Error("cut");local[i]=[cut,T^cut];for(let j=0;j<2;j++){marker[i].push(cmp.length);Xc|=bit(cmp.length);cmp.push(0)}}
}
for(let i=0;i<n;i++)for(let u of marker[i]){cmp[u]=bit(u);for(let j=0;j<n;j++)if(j!==i&&(q[i]&bit(j)))for(let v of marker[j])cmp[u]|=bit(v)}
let k=cover(cmp,Xc); if(k!==cover(a,X))throw Error("cover mismatch");let gr=groups(cmp,Xc,k),lift=gr.map(g=>{let m=0;for(let i=0;i<n;i++)for(let j=0;j<marker[i].length;j++)if(g&bit(marker[i][j]))m|=local[i][j];return m});
if(!valid(a,lift))throw Error("lift failed");
// Exact direct projection on a two-vertex K2 partner; all supplier sets on G×K2 for N<=8, with target X×K2.
if(N<=8){productCases++;
function map(A){let out=0,covered=hood(a,A);for(let i=0;i<n;i++){let here=A&masks[i],cnt=pc(here);if(!cnt)continue;
if(marker[i].length===1){out|=bit(marker[i][0]);continue}
if(cnt>=2){for(let v of marker[i])out|=bit(v);continue}
let exterior=!!(A&~masks[i]&hood(a,masks[i]));
let wanted=[];for(let j=0;j<2;j++)if((local[i][j]&here)||(!exterior&&(local[i][j]&covered)===local[i][j]))wanted.push(j);
if(wanted.length>1)throw Error("singleton ambiguity");out|=bit(marker[i][wanted[0]??0]);}
if(pc(out)>pc(A))throw Error("weight");
for(let i=0;i<n;i++)for(let j=0;j<marker[i].length;j++){if((local[i][j]&A)&&!(out&bit(marker[i][j])))throw Error("touch");if(local[i][j]&&(local[i][j]&covered)===local[i][j]&&!(hood(cmp,out)&bit(marker[i][j])))throw Error("cover");}
return out}
let h=Array.from({length:1<<N},(_,x)=>hood(a,x)),m=Array.from({length:1<<N},(_,x)=>map(x)),hc=m.map(x=>hood(cmp,x));
for(let u=0;u<1<<N;u++)for(let v=0;v<1<<N;v++){productSets++;if(((h[u]|v)&X)!==X||((h[v]|u)&X)!==X)continue;productDominators++;if(((hc[u]|m[v])&Xc)!==Xc||((hc[v]|m[u])&Xc)!==Xc)throw Error("product map failure")}}
tests+=1<<N;compTests+=1<<cmp.length;count++;
}
console.log({count,tests,compTests,double,zero,productCases,productSets,productDominators});