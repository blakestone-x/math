// Exact local modulo-3 orientation checks, 4 and 6 cut bipartite shores
let seed=29122406;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function shuffle(a){for(let i=a.length-1;i>0;i--){let j=rnd(i+1);[a[i],a[j]]=[a[j],a[i]]}return a}
function pop(x){let v=0;while(x){x&=x-1;v++}return v}
let results={};
for(let m of [2,3]){let fixtures=0,rejects=0,repeated=0,checks=0,patterns=0;
for(let n=5;n<=12;n++)for(let iter=0;iter<180;iter++){
let offs=shuffle(Array.from({length:n},(_,i)=>i)).slice(0,5), xp=shuffle(Array.from({length:n},(_,i)=>i)),yp=shuffle(Array.from({length:n},(_,i)=>i));
let E=[];for(let x=0;x<n;x++)for(let d of offs)E.push([xp[x],yp[(x+d)%n]]);
shuffle(E);let removed=E.splice(0,m),adj=Array(n).fill(0),stubY=Array(n).fill(0);
for(let[x,y] of E)adj[y]|=1<<x;for(let[x,y]of removed)stubY[y]++;
let valid=true;
for(let Z=1;Z<(1<<n);Z++){
let N=0,r=0;for(let y=0;y<n;y++)if(Z>>y&1){N|=adj[y];r+=stubY[y]}
let delta=5*(pop(N)-pop(Z))+2*r;
// U=Z union N; no nested bipartite 4-cut for m=3.
if(delta<4||(m===3&&delta===4&&pop(N)+pop(Z)>1)){valid=false;break}
}
if(!valid){rejects++;continue}fixtures++;
if(new Set(removed.map(x=>x[0])).size<m||new Set(removed.map(x=>x[1])).size<m)repeated++;
function verify(i,j){ // no reversed stubs if i=j=-1; else choose one per side
let x0=i<0?-1:removed[i][0],y0=j<0?-1:removed[j][1],chosen=Array(n).fill(-1);
function find(y,used){if(y===n)return true;if(y===y0)return find(y+1,used);let opts=adj[y]&~used;while(opts){let b=opts&-opts;opts^=b;chosen[y]=31-Math.clz32(b);if(find(y+1,used|b))return true}return false}
if(!find(0,x0<0?0:1<<x0))throw Error("Hall failure");
let outX=Array(n).fill(0),inX=Array(n).fill(0),outY=Array(n).fill(0),inY=Array(n).fill(0);
for(let[x,y]of E)if(chosen[y]===x){inX[x]++;outY[y]++}else{outX[x]++;inY[y]++}
for(let p=0;p<m;p++){let[x,y]=removed[p];if(p===i)inX[x]++;else outX[x]++;if(p===j)outY[y]++;else inY[y]++}
for(let x=0;x<n;x++)if(outX[x]!==4||inX[x]!==1)throw Error("X balance");
for(let y=0;y<n;y++)if(outY[y]!==1||inY[y]!==4)throw Error("Y balance");
checks++;
}
verify(-1,-1);for(let i=0;i<m;i++)for(let j=0;j<m;j++)verify(i,j);
patterns+=m===2?6:20;
}
results[m*2]={fixtures,rejects,repeated,checks,patterns};
}
console.log(JSON.stringify(results));
