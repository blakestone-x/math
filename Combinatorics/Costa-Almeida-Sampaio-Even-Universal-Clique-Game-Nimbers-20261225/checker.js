// Exact exhaustive small-graph regression, not the proof.
function closure(n,E,k,hull,S){
 let A=Array(n).fill(0); for(const [i,j] of E){A[i]|=1<<j;A[j]|=1<<i}
 let C=S
 function step(S){
  let C=S;
  for(let i=0;i<n;i++)if(S>>i&1){
   function dfs(path,M){
    let u=path[path.length-1];
    if(path.length>=2 && (S>>u&1)) C|=M;
    if(path.length-1===k) return;
    for(let v=0;v<n;v++) if((A[u]>>v&1) && !(M>>v&1) &&
      !(A[v]&(M^(1<<u)))) dfs(path.concat(v),M|1<<v);
   }
   dfs([i],1<<i)
  }
  return C
 }
 do {S=C;C=step(S)} while(hull&&S!==C)
 return C
}
function allsg(n,E,k,hull){
 let memo=new Map();function g(S){
   if(memo.has(S))return memo.get(S);
   let C=closure(n,E,k,hull,S), opts=new Set();
   for(let i=0;i<n;i++)if(!(C>>i&1))opts.add(g(S|1<<i));
   let x=0;while(opts.has(x))x++;memo.set(S,x);return x
 }return g
}
let count=0, graphs=0
for(let n=0;n<=4;n++){
 let P=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)P.push([i,j])
 for(let z=0;z<2**P.length;z++){
  graphs++;let E=P.filter((_,i)=>z>>i&1);
  let F=E.slice();for(let i=0;i<n+2;i++)for(let j=i+1;j<n+2;j++)if(j>=n)F.push([i,j])
  for(let k of [2,3,99])for(let h of [false,true]){
   let g=allsg(n,E,k,h),f=allsg(n+2,F,k,h)
   for(let S=0;S<2**n;S++){
     if(g(S)!==f(S))throw Error(JSON.stringify({n,z,k,h,S}));
     if(g(S)!==f(S|3<<n))throw Error('already selected twins');
     count+=2
   }
  }
 }
}
console.log({graphs,count,result:'PASS'})
