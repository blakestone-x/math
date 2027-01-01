"use strict";
const out=typeof text==="function"?text:console.log;
const mul=(a,b)=>{let c=0;while(b){if(b&1)c^=a;a<<=1;if(a&4)a^=7;b>>=1;}return c};
const sq=a=>mul(a,a), det=g=>mul(g[0],g[3])^mul(g[1],g[2]);
const mm=(g,h)=>[mul(g[0],h[0])^mul(g[1],h[2]),mul(g[0],h[1])^mul(g[1],h[3]),mul(g[2],h[0])^mul(g[3],h[2]),mul(g[2],h[1])^mul(g[3],h[3])];
const key=g=>g[0]|g[1]<<2|g[2]<<4|g[3]<<6;
const eq=(g,h)=>key(g)===key(h);
const mv=(g,v)=>[mul(g[0],v[0])^mul(g[1],v[1]),mul(g[2],v[0])^mul(g[3],v[1])];
const vec=v=>v[0]|v[1]<<2;
const sc=(a,v)=>v.map(x=>mul(a,x));
const mat=[];for(let a=0;a<4;a++)for(let b=0;b<4;b++)for(let c=0;c<4;c++)for(let d=0;d<4;d++){let g=[a,b,c,d];if(det(g))mat.push(g)}
let counts={},full=[],checks=0;
for(let M of mat){
 let lin=[],semi=[];
 for(let g of mat){let S=g.map(sq);checks+=2;
  if(eq(mm(S,M),mm(M,S)))lin.push(g);
  if(eq(mm(S,M.map(sq)),mm(M,S)))semi.push(g);
 }
 const kind=M[1]===0&&M[2]===0&&M[0]===M[3]?"scalar":lin.length===9?"split":lin.length===12?"Jordan":lin.length===15?"nonsplit":"unexpected";
 counts[kind]=(counts[kind]||0)+1;
 if(kind==="unexpected")throw Error("centralizer");
 let maxV=0,maxT=0;
 for(let v0=1;v0<16;v0++){
  let v=[v0&3,v0>>2],V=new Set,T=new Set;
  for(let g of lin){V.add(vec(mv(g,v)));T.add(vec(sc(det(g),mv(g,v))))}
  for(let g of semi){V.add(vec(mv(g,v.map(sq))));T.add(vec(sc(det(g),mv(g,v.map(sq)))))}
  maxV=Math.max(maxV,V.size);maxT=Math.max(maxT,T.size);
 }
 if(maxV===15&&maxT===15)full.push(key(M));
 if(kind!=="scalar"&&maxV===15&&maxT===15)throw Error("nongraded nonscalar cover");
 if(kind==="nonsplit"&&maxT>10)throw Error("T torus bound");
}
if(full.length!==3)throw Error("need scalar3");
out({invertibleMatrices:mat.length,centralizerChecks:checks,matrixCountsByCentralizerType:counts,simultaneouslyTransitiveNonzeroCorrectionMatrices:full,status:"PASS"});

