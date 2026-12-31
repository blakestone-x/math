const n=6,N=1<<n,edges=[];
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
const bitcount=x=>{let k=0;while(x){x&=x-1;k++}return k};
let recurrenceChecks=0, triangleFormulaChecks=0, globalChecks=0, goodCases=0,sandwichChecks=0,ambiguousCases=0;
function matching(adj){let M=new Int8Array(N);for(let mask=1;mask<N;mask++){let i=31-Math.clz32(mask&-mask),rest=mask^(1<<i),best=M[rest];for(let js=adj[i]&rest;js;js&=js-1){let b=js&-js;best=Math.max(best,1+M[rest^b])}M[mask]=best}return M}
function triangles(adj){let out=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(adj[i]>>j&1)for(let k=j+1;k<n;k++)if((adj[i]>>k&1)&&(adj[j]>>k&1))out.push([i,j,k]);return out}
function label(adj,root,R,boundary){let visited=0,fail=false;function walk(v,parent,depth){if(visited>>v&1){fail=true;return 0}visited|=1<<v;if(depth===R)return boundary;let d=0;for(let u=0;u<n;u++)if(u!==parent&&(adj[v]>>u&1)){if(walk(u,v,depth+1)===0)d=1}return d}let d=walk(root,-1,0); // check induced tree edges incl boundary-boundary
let e=0;for(let v=0;v<n;v++)if(visited>>v&1)e+=bitcount(adj[v]&visited);
if(e/2!==bitcount(visited)-1)fail=true;return {d,visited,fail};}
for(let mask=0;mask<(1<<edges.length);mask++){
 let adj=new Int32Array(n);for(let j=0;j<edges.length;j++)if(mask>>j&1){let [u,v]=edges[j];adj[u]|=1<<v;adj[v]|=1<<u}
 let M=matching(adj),full=N-1;
 for(let v=0;v<n;v++){let rest=full^(1<<v),d=M[full]-M[rest],expected=0;for(let u=0;u<n;u++)if(adj[v]>>u&1)if(M[rest]===M[rest^(1<<u)])expected=1;if(d!==expected)throw Error('recurrence');recurrenceChecks++}
 const ts=triangles(adj);if(!ts.length)continue;
 let seen=0,disjoint=true,goods=0,stable=true,balls=0;
 for(let T of ts){
  const tm=T.reduce((s,x)=>s|(1<<x),0);if(seen&tm)disjoint=false;seen|=tm;
  let a=adj.slice();for(let u of T)for(let v of T)if(u!==v)a[u]&=~(1<<v);
  let M0=matching(a),bits=T.map(v=>M0[full]-M0[full^(1<<v)]);
  // exact check if deletion bits stable for every subset of other roots (regardless balls)
  let st=true;for(let i=0;i<3;i++)for(let s=0;s<8;s++)if(!(s>>i&1)){let rem=full;for(let j=0;j<3;j++)if(s>>j&1)rem^=1<<T[j];if(M0[rem]-M0[rem^(1<<T[i])]!==bits[i])st=false;}
  if(st){let k=bits.reduce((a,b)=>a+b,0);if(M[full]-M[full^tm]!==k+(k<=1?1:0))throw Error('triangle formula');triangleFormulaChecks++}
  let found=false;
  for(let R=1;R<=3&&!found;R++){
    let bs=0,lab=[],ok=true;
    for(let v of T){let a0=label(a,v,R,0),a1=label(a,v,R,1);if(a0.fail||a1.fail||a0.d!==a1.d||(bs&a0.visited))ok=false;bs|=a0.visited;lab.push(a0.d)}
    if(ok){if(lab.some((d,i)=>d!==bits[i])||!st)throw Error('local certificate');if(bs&balls)stable=false;balls|=bs;goods+=lab.every(x=>x===0);found=true}
  }
  if(!found)stable=false;
 }
 if(disjoint){
 for(let R=1;R<=3;R++){
 let clean=true,allBalls=0,lo=0,hi=0;
 for(let T of ts){let a=adj.slice();for(let u of T)for(let v of T)if(u!==v)a[u]&=~(1<<v);let l=[],bs=0;for(let v of T){let a0=label(a,v,R,0),a1=label(a,v,R,1);if(a0.fail||a1.fail||(bs&a0.visited))clean=false;bs|=a0.visited;l.push(a0.d===a1.d?a0.d:-1)}if(bs&allBalls)clean=false;allBalls|=bs;lo+=l.every(x=>x===0);hi+=l.every(x=>x!==1)}
 if(clean){let best=M[full];for(let s=0;s<1<<ts.length;s++){let rem=full,k=0;for(let j=0;j<ts.length;j++)if(s>>j&1){for(let v of ts[j])rem^=1<<v;k++}best=Math.max(best,2*k+M[rem])}let D=best-M[full];if(D<lo||D>hi)throw Error('sandwich');sandwichChecks++;ambiguousCases+=hi>lo}
 }
 }
 if(disjoint&&stable){
   let best=M[full];for(let s=0;s<1<<ts.length;s++){let rem=full,k=0;for(let j=0;j<ts.length;j++)if(s>>j&1){for(let v of ts[j])rem^=1<<v;k++}best=Math.max(best,2*k+M[rem])}
   if(best-M[full]!==goods)throw Error('global correction');globalChecks++;goodCases+=goods;
 }
}
console.log({graphs:1<<edges.length,recurrenceChecks,triangleFormulaChecks,globalChecks,goodCases,sandwichChecks,ambiguousCases});
