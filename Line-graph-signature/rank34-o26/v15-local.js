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
const result=small();
if(JSON.stringify(result)!=='[[9,9],[0,0]]')throw new Error(JSON.stringify(result));
console.log(JSON.stringify(result));
