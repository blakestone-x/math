// Exact finite algebra diagnostic: commuting full generators and degree filtration.
// No asymptotic numerical evidence used.
function gcd(a,b){return b?gcd(b,a%b):a} function lcm(a,b){return a/gcd(a,b)*b}
function pop(x){let c=0;while(x){x&=x-1;c++}return c}
function assert(v,msg){if(!v)throw Error(msg)}
let cases=0,commEntries=0,filtrationEntries=0,orbitEdges=0;
for(const sizes of [[2,2],[2,3],[1,2,3],[2,2,3],[1,3,4],[2,3,4]]){
 const N=sizes.reduce((a,b)=>a+b,0), all=1<<N, id=[]; for(let i=0;i<sizes.length;i++)for(let j=0;j<sizes[i];j++)id.push(i); const hscale=sizes.reduce(lcm,1);
 for(let k=1;k<=Math.floor(N/2);k++){
  const masks=Array.from({length:all},(_,a)=>a).filter(a=>pop(a)===k), index=new Map(masks.map((a,i)=>[a,i])), K=[],H=[];
  function make(a,internal){const row=new Map(); let diag=0; for(let x=0;x<N;x++)if(a&(1<<x))for(let y=0;y<N;y++)if(!(a&(1<<y))){if(internal&&id[x]!==id[y])continue;const z=a^(1<<x)^(1<<y),w=internal?hscale/sizes[id[x]]:1;row.set(index.get(z),(row.get(index.get(z))||0)+w);diag-=w;if(internal)orbitEdges++}row.set(index.get(a),diag);return row}
  for(const a of masks){K.push(make(a,false));H.push(make(a,true))}
  function mul(A,B,i){let m=new Map();for(const [h,x] of A[i])for(const [j,y] of B[h])m.set(j,(m.get(j)||0)+x*y);return m}
  for(let i=0;i<masks.length;i++){let a=mul(K,H,i),b=mul(H,K,i);for(let j=0;j<masks.length;j++){assert((a.get(j)||0)===(b.get(j)||0),"commutation");commEntries++}}
  for(let ell=1;ell<=k;ell++)for(let B=0;B<all;B++)if(pop(B)===ell)for(let i=0;i<masks.length;i++){const A=masks[i],contains=(A&B)===B;let lhs=0;for(const [j,w] of K[i])if((masks[j]&B)===B)lhs+=w;let lower=0;for(let v=0;v<N;v++)if(B&(1<<v)){let C=B^(1<<v);if((A&C)===C)lower++}let rhs=-ell*(N-ell+1)*Number(contains)+(k-ell+1)*lower;assert(lhs===rhs,"inclusion eigenfiltration");filtrationEntries++}
  cases++;
 }
}
console.log({cases,commEntries,filtrationEntries,orbitEdges,pass:true});
