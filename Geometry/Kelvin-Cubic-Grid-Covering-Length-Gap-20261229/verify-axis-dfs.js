console.log(JSON.stringify((()=>{

const V=64, all=(1n<<64n)-1n, bits=Array.from({length:V},(_,i)=>1n<<BigInt(i)), coords=i=>[i&3,(i>>2)&3,i>>4], step=[1,4,16], runs=Array.from({length:V},()=>Array.from({length:3},()=>[])), adj=Array(V).fill(0n);
for(let i=0;i<V;i++)for(let a=0;a<3;a++)for(let s of [-1,1]){let v=i,m=0n;for(let l=1;l<=3;l++){if(coords(v)[a]+s<0||coords(v)[a]+s>=4)break;v+=s*step[a];m|=bits[v];runs[i][a].push({v,m,l,a});if(l===1)adj[i]|=bits[v]}}
let calls=0,dead=0,pruned=0,path=[],solution=null, cap=3e6;
function dfs(i,seen,a,num,left,def){calls++;if(calls>cap)return -1;if(!left){solution=path.slice();return 1}if(num===23||left>3*(23-num))return 0;
 // unvisited degree to unvisited + current >=1, at most one leaf, no unreachable connected.
let rem=all^seen,avail=rem|bits[i],leaf=0, u=rem;
while(u){let bit=u&-u;u^=bit;let v=bits.indexOf(bit),q=adj[v]&avail;if(!q||(!(q&(q-1n))&&++leaf>1)){dead++;return 0}}
for(let b=0;b<3;b++)if(b!==a)for(let r of runs[i][b])if(!(r.m&seen)&&def+3-r.l<=6){path.push([r.v,r.l,b]);let x=dfs(r.v,seen|r.m,b,num+1,left-r.l,def+3-r.l);if(x)return x;path.pop()}
return 0}
let starts=[0,1,5,21];let results=[];for(let i of starts){path=[[i,0,-1]];let q=dfs(i,bits[i],-1,0,63,0);results.push({i,q,calls,dead});if(q)break}
return {results,solution,calls,dead};


})()));
