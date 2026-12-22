// Exact labeled BFS replay of complete doubling-game reachability.
// Node.js; all arithmetic integral and base encoding safely within Number exact range for these limits.
const g=(a,b)=>b?g(b,a%b):a,oddpart=x=>{while(x&&x%2===0)x/=2;return x},gc=x=>x.reduce(g,0),od=x=>x.reduce((s,a)=>s+(a%2),0);
let totalTests=0,totalStarts=0,results=[];
for(let [k,max] of [[3,70],[4,25],[5,17]]){let cnt=0,ss=0;for(let N=k;N<=max;N++){
 let states=[],map=new Map(),base=N+1,code=x=>x.reduce((a,b)=>a*base+b,0);
 if(!Number.isSafeInteger(base**k))throw Error("encoding overflow");
 function gen(x,sum){if(x.length===k-1){let y=[...x,sum];map.set(code(y),states.length);states.push(y);return}for(let j=0;j<=sum;j++)gen([...x,j],sum-j)}
 gen([],N);
 let adj=states.map(x=>{let out=[];for(let i=0;i<k;i++)for(let j=0;j<k;j++)if(i!==j&&x[i]>=x[j]&&x[j]>0){let y=[...x];y[i]-=x[j];y[j]*=2;let id=map.get(code(y));if(id===undefined)throw Error("missing state");out.push(id)}return out});
 let meta=states.map(x=>({g:gc(x),o:od(x),z:x.includes(0),ev:x.some(a=>a>0&&a%2===0)}));
 let seen=new Int32Array(states.length),tag=0;
 for(let i=0;i<states.length;i++){if(meta[i].z||meta[i].g!==1)continue;tag++;ss++;let queue=[i];seen[i]=tag;for(let h=0;h<queue.length;h++)for(let v of adj[queue[h]])if(seen[v]!==tag){seen[v]=tag;queue.push(v)}
 for(let j=0;j<states.length;j++){let t=meta[j];let pred=oddpart(t.g)===1&&t.o<=meta[i].o&&(t.o!==k||i===j)&&(!t.z||t.ev);if(pred!==(seen[j]===tag)){console.error(JSON.stringify({fail:true,k,N,initial:states[i],target:states[j],pred,actual:seen[j]===tag}));process.exit(1)}cnt++}
 }
 }results.push({k,max,starts:ss,tests:cnt});totalTests+=cnt;totalStarts+=ss;console.log(JSON.stringify(results.at(-1)))}
console.log(JSON.stringify({pass:true,results,totalTests,totalStarts}));
