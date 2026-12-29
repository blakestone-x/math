// Exact 7-cut modulo-3 bipartite-shore diagnostic
let seed=29122026;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}function shuffle(a){for(let i=a.length-1;i>0;i--){let j=rnd(i+1);[a[i],a[j]]=[a[j],a[i]]}return a}
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
let fixtures=0,rejected=0,half=0,full=0,single=0,triple=0;
for(let n=6;n<=13;n++)for(let iter=0;iter<160;iter++){
// 5-regular bipartite circulant with random distinct offsets; relabel both sides.
let offs=shuffle(Array.from({length:n},(_,i)=>i)).slice(0,5), xp=shuffle(Array.from({length:n},(_,i)=>i)),yp=shuffle(Array.from({length:n},(_,i)=>i));
let E=[];for(let x=0;x<n;x++)for(let d of offs)E.push([xp[x],yp[(x+d)%n]]);
let chosen=E.filter(([x,y])=>y===n-1).map(([x])=>x);
E=E.filter(([x,y])=>y!==n-1);
let candidates=E.filter(([x])=>!chosen.includes(x));let [x6,y0]=candidates[rnd(candidates.length)];E.splice(E.findIndex(([x,y])=>x===x6&&y===y0),1);chosen.push(x6);
let adj=Array(n-1).fill(0);for(let[x,y]of E)adj[y]|=1<<x;
let valid=true;
for(let Z=1;Z<(1<<(n-1));Z++){
let N=0;for(let y=0;y<n-1;y++)if(Z>>y&1)N|=adj[y];
if(pop(N)<pop(Z)+(Z>>y0&1?1:2)){valid=false;break}
}
if(!valid){rejected++;continue}fixtures++;
let all=(1<<n)-1;
function verify(Xcut,Ycut){
let forbidden=Xcut.reduce((a,x)=>a|(1<<x),0),match=Array(n-1).fill(-1);
function dfs(y,used){if(y===n-1)return true;if(Ycut&&y===y0)return dfs(y+1,used);let opts=adj[y]&~used;while(opts){let b=opts&-opts;opts^=b;match[y]=31-Math.clz32(b);if(dfs(y+1,used|b))return true}return false}
if(!dfs(0,forbidden))throw Error("Hall extension failed");
let outX=Array(n).fill(0),inY=Array(n-1).fill(0),outY=Array(n-1).fill(0),inX=Array(n).fill(0);
for(let [x,y]of E){if(match[y]===x){inX[x]++;outY[y]++}else{outX[x]++;inY[y]++}}
for(let x of chosen){if(Xcut.includes(x))inX[x]++;else outX[x]++}
if(Ycut)outY[y0]++;else inY[y0]++;
for(let x=0;x<n;x++)if(outX[x]!==4||inX[x]!==1)throw Error("X balance");
for(let y=0;y<n-1;y++)if(outY[y]!==1||inY[y]!==4)throw Error("Y balance");
if(6-Xcut.length+Number(Ycut)!==5)throw Error("cut balance");
half++;full+=2; // global reversal gives the complementary 2-out pattern.
}
for(let x of chosen){verify([x],false);single++}
for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){verify([chosen[i],chosen[j]],true);triple++}
}
console.log(JSON.stringify({fixtures,rejected,single,triple,half,full}));
