// Deterministic checks of SAT equivalence and width on tiny formulas.
// Forced centers must be chosen; private leaves then need never be chosen,
// because removing a selected leaf preserves domination and only decreases membership.
let seed=42;let rnd=()=>((seed=(seed*1664525+1013904223)>>>0)/2**32);
function graph(n,clauses){
 const cap=n+1,G=new Map(),order=[],F=[],literal=[],qs=[],cs=[],zs=[],blocks=[];
 function vertex(v){if(G.has(v))throw Error('dup');G.set(v,new Set());return v}
 function e(x,y){G.get(x).add(y);G.get(y).add(x)}
 function star(x){const block=[vertex(x)];F.push(x);for(let j=0;j<cap+1;j++){const l=vertex(x+'_'+j);e(x,l);block.push(l)}order.push(...block);blocks.push(block)}
 star('g1');star('g2');let h=vertex('h');order.push(h);blocks.push([h]);
 for(let i=0;i<n;i++){let a=vertex('p'+i),b=vertex('n'+i),q=vertex('q'+i);literal.push(a,b);qs.push(q);order.push(a,b,q);blocks.push([a,b,q]);e(a,q);e(b,q);e(h,q)}
 for(let i=0;i<clauses.length;i++){let c=vertex('c'+i);cs.push(c);order.push(c);blocks.push([c]);e(c,'g1');e(c,'g2');e(c,h);for(let l=0;l<2*n;l++)if(!clauses[i].includes(l))e(c,literal[l])}
 star('f');for(let l of literal)e('f',l);
 for(let j=0;j<cap;j++){let z='z'+j;star(z);e(h,z);zs.push(z)}
 return {G,order,F,literal,qs,cs,h,zs,cap,blocks}
}
function sat(n,C){for(let mask=0;mask<(1<<n);mask++){if(C.every(c=>c.some(l=>((mask>>(l>>1))&1)===(l&1))))return true}return false}
function feasible(M,D){for(let [v,N]of M.G){let t=D.has(v)?1:0;for(let w of N)t+=D.has(w)?1:0;if(t===0||t>M.cap)return false}return true}
let counts={cases:0,coreSubsets:0,widthCuts:0,maxLinear:0,maxGrouped:0};
function cutWidth(M,left){const G=M.G;let E=[];for(let u of left)for(let v of G.get(u))if(!left.has(v))E.push([u,v]);let comps=E.map(([u,v],i)=>E.map(([x,y],j)=>j>i&&u!==x&&v!==y&&!G.get(u).has(y)&&!G.get(x).has(v)));let best=0;function dfs(S,d){if(d+S.length<=best)return;best=Math.max(best,d);for(let z=0;z<S.length;z++){if(d+S.length-z<=best)break;let i=S[z];dfs(S.slice(z+1).filter(j=>comps[i][j]),d+1)}}dfs(E.map((_,i)=>i),0);counts.widthCuts++;return best}
function width(M){
 let grouped=0,linear=0,ends=new Set(),offset=0;
 for(let B of M.blocks){offset+=B.length;ends.add(offset)}
 for(let k=1;k<M.order.length;k++){let w=cutWidth(M,new Set(M.order.slice(0,k)));linear=Math.max(linear,w);if(ends.has(k))grouped=Math.max(grouped,w)}
 // Check every subset of each block, a superset of actual internal tree cuts.
 for(let B of M.blocks)for(let mask=1;mask<(1<<B.length);mask++){let w=cutWidth(M,new Set(B.filter((_,i)=>(mask>>i)&1)));grouped=Math.max(grouped,w)}
 if(linear>5||grouped>4)throw Error('width');counts.maxLinear=Math.max(counts.maxLinear,linear);counts.maxGrouped=Math.max(counts.maxGrouped,grouped);
}
for(let t=0;t<40;t++){
 const n=3,m=3+Math.floor(rnd()*6),C=[];
 for(let j=0;j<m;j++){let L=[];for(let i=0;i<n;i++)if(rnd()<.65)L.push(2*i+(rnd()<.5?0:1));if(!L.length)L=[Math.floor(rnd()*2*n)];C.push(L)}
 if(t%4===0){C.push([0],[1])}
 const M=graph(n,C),v=[...M.literal,...M.qs,...M.cs,M.h],F=new Set(M.F);
 let yes=false;for(let mask=0;mask<2**v.length;mask++){
  counts.coreSubsets++;let D=new Set(F);for(let i=0;i<v.length;i++)if(mask>>i&1)D.add(v[i]);
  if(feasible(M,D)){yes=true;break}
 }
 if(yes!==sat(n,C))throw Error('SAT mismatch');
 counts.cases++;
 if(t<12)width(M);
}
console.log(JSON.stringify(counts));
