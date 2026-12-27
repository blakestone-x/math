// Exact integer (32-bit safe n<=16) independent finite diagnostic 
function combinations(n,m,fn,start=0,a=[]){if(m===0){fn(a);return;}for(let i=start;i<=n-m;i++)combinations(n,m-1,fn,i+1,[...a,i]);}
function welter(a){let w=0;for(let x of a)w^=x;for(let i=0;i<a.length;i++)for(let j=0;j<i;j++){let d=a[i]-a[j];w^=(d^(d-1));}return w;}
function test(n,m){let forbidden=new Set(),C=[],hist=Array(n).fill(0),total=0;
 combinations(n,m,a=>{let w=welter(a),mask=a.reduce((s,x)=>s|(1<<x),0),subs=a.map(x=>mask^(1<<x));let accepted=!subs.some(s=>forbidden.has(s));if(accepted!==(w===0))throw Error("greedy mismatch "+n+","+m+" "+a);if(accepted){C.push(mask);for(let s of subs)forbidden.add(s);}hist[w]++;total++;});if(hist.some(h=>h!==total/n))throw Error("hist mismatch "+n+","+m);
 if(m===n/2-1){for(let i=0;i<C.length;i++)for(let j=0;j<i;j++)if((C[i]&C[j])===0)throw Error("disjoint");let covered=new Set(),all=(1<<n)-1;for(let s of C)for(let x=0;x<n;x++)if(!(s&(1<<x))){let t=s|(1<<x),u=all^t;if(covered.has(t)||covered.has(u)||t===u)throw Error("cover");covered.add(t);covered.add(u);}let target=0;combinations(n,n/2,()=>target++);if(covered.size!==target)throw Error("size");}
 return {n,m,total,zero:C.length}; }
let results=[];for(let n of [4,8,16])for(let m=1;m<n;m+=2)results.push(test(n,m));console.log(JSON.stringify(results, null, 2));