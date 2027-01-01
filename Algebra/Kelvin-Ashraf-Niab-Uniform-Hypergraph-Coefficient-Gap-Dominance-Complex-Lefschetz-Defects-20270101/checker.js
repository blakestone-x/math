// Exact diagnostics (Node or V8). No numerical evidence used for universal large-n theorem.
const out=typeof text==="function"?text:console.log;
let graphCount=0,faceCount=0,coverCount=0,matchCount=0,funcCount=0,rowCount=0,hyperCount=0,repairChecks=0;
const pc=x=>{let t=0;while(x){x&=x-1;t++}return t};
function fail(s){throw Error(s)}
function checkFaces(n,edges,doRepair){
 const N=1<<n, faces=Array(N).fill(true), layers=Array.from({length:n+1},()=>[]);
 for(let f=0;f<N;f++){faces[f]=!edges.some(e=>(f&e)===e);if(faces[f]){layers[pc(f)].push(f);faceCount++}}
 for(let k=0;k<n;k++){
  let sum=0,bsum=0;
  for(let f of layers[k])for(let v=0;v<n;v++)if(!(f>>v&1)){if(faces[f|1<<v]){sum++;coverCount++}else bsum++}
  if(sum!==(k+1)*layers[k+1].length||sum+bsum!==(n-k)*layers[k].length)fail("cover count");
 }
 if(doRepair){for(let e of new Set(edges)){if(edges.some(h=>h!==e&&(e&h)===h))continue;for(let w=0;w<n;w++)if(e>>w&1){
  const S=e^(1<<w);let R=0;for(let h of edges)if(h&e)R|=h;
  for(let k=Math.ceil(n/3);k<=Math.floor(n/2);k++)for(let f of layers[k]){
   const f0=(f&~R)|S;
   if(!faces[f0]||faces[f0|1<<w]||(f0>>w&1))fail("repair/block");
   for(let v=0;v<n;v++)if(!((R|f)>>v&1)&&faces[f|1<<v]&&!faces[f0|1<<v])fail("outside addability");
   repairChecks++;
  }
 }}}
 return {faces,layers};
}
function graphRun(n,mask){
 let neigh=Array.from({length:n},(_,i)=>1<<i), ed=[],t=0;
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++,t++)if(mask>>t&1){neigh[i]|=1<<j;neigh[j]|=1<<i;ed.push([i,j])}
 const {faces,layers}=checkFaces(n,neigh,false);graphCount++;
 let best=[];
 function rec(i,used,M){if(M.length>best.length)best=M.slice();if(i===ed.length)return;for(let t=i;t<ed.length;t++){const [u,v]=ed[t],b=(1<<u)|(1<<v);if(!(used&b)){M.push(ed[t]);rec(t+1,used|b,M);M.pop()}}}
 rec(0,0,[]);
 matchCount++;
 for(let s=1;s<=best.length;s++){
  let supports=new Set;
  for(let J=1;J<(1<<best.length);J++)if(pc(J)===s){
   const a=best.filter((p,i)=>J>>i&1), T=new Map;
   for(let z=0;z<(1<<s);z++){let f=0;for(let i=0;i<s;i++)f|=1<<a[i][z>>i&1];if(!faces[f]||supports.has(f))fail("transversal support");supports.add(f);T.set(f,pc(z)%2?-1:1)}
   for(let f of layers[s-1]){let sum=0;for(let v=0;v<n;v++)if(!(f>>v&1))sum+=T.get(f|1<<v)||0;if(sum!==0)fail("cancellation");rowCount++}
   funcCount++;
  }
 }
}
for(let n=1;n<=6;n++)for(let mask=0;mask<(1<<(n*(n-1)/2));mask++)graphRun(n,mask);
// Deterministic random hypergraphs (including singleton/duplicate/nonminimal edges).
let seed=314159265;function rnd(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
for(let n=4;n<=10;n++)for(let z=0;z<24;z++){let edges=[];for(let t=0;t<2*n;t++){let e=0,sz=1+(rnd()>>>16)%Math.min(n,4);while(pc(e)<sz)e|=1<<((rnd()>>>16)%n);edges.push(e)}checkFaces(n,edges,true);hyperCount++}
out(JSON.stringify({graphCount,faceCount,coverCount,matchCount,funcCount,rowCount,hyperCount,repairChecks})+" PASS");

