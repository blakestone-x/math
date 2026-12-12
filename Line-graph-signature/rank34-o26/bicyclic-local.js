function check(){let ret=[];
for(let a=1;a<10;a++)for(let b=a;b<10;b++)for(let c=b;c<11;c++)if(a+b>=6&&a+b+c<=11){
let N=2,E=[];
for(let L of [a,b,c]){let p=0;for(let i=1;i<L;i++){E.push([p,N]);p=N++}E.push([p,1])}
let pass=0,count=0;
function forest(S){let P=Array.from({length:10},(_,i)=>i);for(let [x,y] of E)if((S>>x&1)&&(S>>y&1)){let a=x,b=y;while(a!=P[a])a=P[a];while(b!=P[b])b=P[b];if(a===b)return false;P[a]=b}return true}
let deg=Array(10).fill(0);for(let[x,y] of E){deg[x]++;deg[y]++}
function search(j,S,k){if(!forest(S))return false;if(k===4)return deg.some((d,v)=>d<3&&!(S>>v&1));for(let i=j;i<E.length;i++){let[x,y]=E[i],z=(1<<x)|(1<<y);if(!(S&z)&&search(i+1,S|z,k+1))return true}return false}
function attach(n){if(n===10){count++;if(search(0,0,0))pass++;else ret.push(["FAIL",a,b,c,[...E]]);return}
for(let v=0;v<n;v++)if(deg[v]<3){E.push([v,n]);deg[v]++;deg[n]++;attach(n+1);E.pop();deg[v]--;deg[n]--}}
attach(N);ret.push([a,b,c,count,pass])}
return ret}
const values = check();
const expected = [[1,5,5,1,1],[2,4,4,7,7],[2,4,5,1,1],[3,3,3,36,36],[3,3,4,7,7],[3,3,5,1,1],[3,4,4,1,1]];
if (JSON.stringify(values) !== JSON.stringify(expected)) throw new Error(JSON.stringify(values));
console.log(JSON.stringify(values));
