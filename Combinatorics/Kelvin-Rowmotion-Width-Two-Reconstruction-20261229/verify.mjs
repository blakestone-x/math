function formulas(kind,a,b){
 if(kind==="chain")return {N:a,K:0,p1:a,p2:0};
 if(kind==="hook"){const N=a+b+1,K=a*b,X=a+1,Y=b+1;const gcd=(x,y)=>y?gcd(y,x%y):x,L=X*Y/gcd(X,Y);const p1=L/X+L/Y-1;return {N,K,p1,p2:L-p1}}
 const N=a+b,K=a*b-b*(b+1)/2,d=a-b;
 if(!d)return {N,K,p1:2,p2:b-1};
 let q=Math.floor((d-1)/(b+1)),t=(d-1)%(b+1);
 return t===0?{N,K,p1:q+1,p2:b*(q+1)}:{N,K,p1:2*q+4,p2:2*(q+1)*b+t-1};
}
function* shapes(N){yield ["chain",N,0,[N]];for(let b=2;b<=N/2;b++)yield ["rows",N-b,b,[N-b,b]];
 for(let A=1;A<=(N-1)/2;A++){let B=N-1-A;yield ["hook",A,B,[A+1,...Array(B).fill(1)]]}}
function literal(lambda){
 const m=lambda.length,I=Array(m).fill(0),N=lambda.reduce((a,b)=>a+b,0);let K=0;
 for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)for(let k=1;k<=lambda[j];k++)K+=Math.max(0,lambda[i]-k);
 let state=I,p1=0,p2=0,seen=new Set();
 do{
  let key=state.join(",");if(seen.has(key))throw Error("cycle repeated before empty");seen.add(key);
  const size=state.reduce((s,r,i)=>s+(r>(state[i+1]??0)?1:0),0);
  if(size===1)p1++;else if(size===2)p2++;else if(size!==0)throw Error("width");
  const cand=state.map((v,i)=>v<lambda[i]&&(i===0||state[i-1]>v)?v+1:0);
  for(let i=m-2;i>=0;i--)cand[i]=Math.max(cand[i],cand[i+1]);state=cand;
 }while(state.some(Boolean));
 return {N,K,p1,p2,states:seen.size};
}
let checked=0,states=0,formulaCount=0,globalOnlyPairs=0;
for(let N=1;N<=300;N++){
 let f=new Map(),g=new Set();
 for(let [kind,a,b,lambda] of shapes(N)){
   let x=formulas(kind,a,b);
   if(N<=45){let y=literal(lambda);for(let k of ["N","K","p1","p2"])if(x[k]!==y[k])throw Error("formula disagrees");checked++;states+=y.states;}
   globalOnlyPairs+=f.get(x.K)??0;f.set(x.K,(f.get(x.K)??0)+1);
   let key=[x.K,x.p1,x.p2].join(",");if(g.has(key))throw Error("combined invariant collision");g.add(key);formulaCount++;
 }
}
const result={literal_diagrams:checked,literal_empty_orbit_states:states,formula_diagrams:formulaCount,global_only_collision_pairs:globalOnlyPairs,combined_collisions:0};
console.log(JSON.stringify(result,null,2));
