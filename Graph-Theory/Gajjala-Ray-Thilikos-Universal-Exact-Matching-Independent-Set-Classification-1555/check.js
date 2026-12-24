
const assert = require('node:assert/strict');
let seed=0x1555;
function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296;}
function edges(n,mask){let out=[],j=0;for(let a=0;a<n;a++)for(let b=a+1;b<n;b++,j++)if(mask&(1<<j))out.push([a,b]);return out;}
function joined(h,es){return [[0,1],...Array.from({length:h},(_,i)=>[0,i+2]),...Array.from({length:h},(_,i)=>[1,i+2]),...es.map(([a,b])=>[a+2,b+2])];}
function pms(n,es,deleted=0){let ans=[];let adj=Array.from({length:n},()=>[]);es.forEach(([a,b],i)=>{adj[a].push([b,i]);adj[b].push([a,i]);});function rec(rem,m){if(!rem){ans.push(m);return;}let a=31-Math.clz32(rem&-rem);for(let[b,i]of adj[a])if(rem&(1<<b))rec(rem^(1<<a)^(1<<b),m|(1<<i));}rec(((1<<n)-1)^deleted,0);return ans;}
function pop(x){x=x>>>0;let n=0;while(x){n++;x=(x&(x-1))>>>0;}return n;}
function indInc(n,es){let all=(1<<es.length)-1,ans=new Set(),alpha=0;for(let s=0;s<(1<<n);s++){let valid=true,mask=0;es.forEach(([a,b],i)=>{if((s&(1<<a))&&(s&(1<<b)))valid=false;if(s&((1<<a)|(1<<b)))mask|=1<<i;});if(valid){alpha=Math.max(alpha,pop(s));ans.add(mask);ans.add(all^mask);}}return{ans,alpha};}
let visits=0;
function enumerateColors(es,ms){assert(ms.length);let E=es.length,base=ms[0],diff=ms.slice(1).map(m=>Array.from({length:E},(_,i)=>((m>>i)&1)-((base>>i)&1)));let sufLo=diff.map(row=>{let a=new Int8Array(E+1);for(let i=E;i--;)a[i]=a[i+1]+Math.min(0,row[i]);return a;});let sufHi=diff.map(row=>{let a=new Int8Array(E+1);for(let i=E;i--;)a[i]=a[i+1]+Math.max(0,row[i]);return a;});let current=new Int8Array(diff.length),out=new Set();
function rec(i,mask){visits++;for(let r=0;r<diff.length;r++)if(current[r]+sufLo[r][i]>0||current[r]+sufHi[r][i]<0)return;if(i===E){out.add(mask);return;}rec(i+1,mask);for(let r=0;r<diff.length;r++)current[r]+=diff[r][i];rec(i+1,mask|(1<<i));for(let r=0;r<diff.length;r++)current[r]-=diff[r][i];}rec(0,0);return out;}
function compare(n,es,full){let ms=pms(n,es),lhs=enumerateColors(es,ms),{ans,alpha}=indInc(n,es);let counts=new Set();for(let w of lhs){let k=pop(w&ms[0]);for(let m of ms)assert.equal(pop(w&m),k);counts.add(k);}
let rhsCounts=new Set();for(let k=0;k<=alpha;k++){rhsCounts.add(k);rhsCounts.add(n/2-k);}assert.deepEqual([...counts].sort(),[...rhsCounts].sort());if(full)assert.deepEqual([...lhs].sort(),[...ans].sort());return lhs.size;}
let Htrials=0,guarded=0,colors=0;for(let h of [2,4,6]){let masks=[];if(h<6){for(let i=0;i<(1<<(h*(h-1)/2));i++)masks.push(i);}else{for(let j=0;j<101;j++){let p=(j%7+1)/8;let x=0;for(let i=0;i<15;i++)if(rnd()<p)x|=1<<i;masks.push(x);}}
for(let mask of masks){Htrials++;let es=edges(h,mask),ok=true;for(let x=0;x<h;x++)for(let y=x+1;y<h;y++)if(!pms(h,es,(1<<x)|(1<<y)).length)ok=false;if(!ok)continue;guarded++;colors+=compare(h+2,joined(h,es),true);}}
function wheel(n){let es=[];for(let i=1;i<n;i++)es.push([0,i],[i,1+(i%(n-1))]);return es;}
function connected(n,es,deleted){let rem=((1<<n)-1)^deleted,reach=rem&-rem;while(true){let old=reach;for(let [a,b]of es)if((rem&(1<<a))&&(rem&(1<<b))&&reach&((1<<a)|(1<<b)))reach|=(1<<a)|(1<<b);if(reach===old)return reach===rem;}}
function isBrick(n,es){if(!connected(n,es,0))return false;for(let a=0;a<n;a++)if(!connected(n,es,1<<a))return false;for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)if(!connected(n,es,(1<<a)|(1<<b))||!pms(n,es,(1<<a)|(1<<b)).length)return false;return true;}
let tests=[[6,wheel(6)],[8,wheel(8)],[6,[[0,1],[1,2],[2,0],[3,4],[4,5],[5,3],[0,3],[1,4],[2,5]]],[10,Array.from({length:5},(_,i)=>[[i,(i+1)%5],[i,i+5],[i+5,5+(i+2)%5]]).flat()]];
let brickColors=0;for(let [n,es]of tests){assert(isBrick(n,es));brickColors+=compare(n,es,false);}
console.log(JSON.stringify({status:'PASS',checker:'independent recovery replay, not original 1555 executable',Htrials,guarded,constantColorings:colors,additionalBricks:tests.length,additionalBrickColorings:brickColors,branchNodes:visits},null,2));
