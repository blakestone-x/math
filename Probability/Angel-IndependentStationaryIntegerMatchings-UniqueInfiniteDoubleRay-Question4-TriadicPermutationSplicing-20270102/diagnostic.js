// Exact finite checks of the simultaneous sigma and cyclic-successor sigma splices.
// No simulation is used as a substitute for the infinite connectivity argument.
"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
function path(p,off=0){ // cyclic successor after sigma, starting at first label
 let n=p.length, out=[],x=0;
 for(let j=0;j<n;j++){assert(!out.includes(x),"cycle repeat");out.push(x+off);x=(p[x]+1)%n}
 assert(x===0,"cycle closure");return out
}
function cycle(p){let x=0,seen=new Set();for(let i=0;i<p.length;i++){if(seen.has(x))return false;seen.add(x);x=p[x]}return x===0}
function all(n){let arr=[];function rec(cur,left){if(!left.length){if(cycle(cur)&&cycle(cur.map(x=>(x+1)%n)))arr.push(cur);return}for(const x of left)rec([...cur,x],left.filter(y=>y!==x))}rec([],Array.from({length:n},(_,i)=>i));return arr}
function splice(ps,cut){
 let L=ps[0].length,p=ps.flatMap((q,i)=>q.map(x=>x+i*L));
 let blocks=ps.map((q,i)=>path(q,i*L));
 let us=blocks.map((b,i)=>b[cut[i]-1]),outs=us.map(u=>p[u]);
 for(let i=0;i<3;i++){assert(outs[i]!==L*(i+1)-1,"internal cut");p[us[i]]=outs[(i+1)%3]}
 assert(cycle(p),"sigma");let b=path(p);
 let parts=blocks.map((q,i)=>[q.slice(0,cut[i]),q.slice(cut[i])]);
 let expected=[...parts[0][0],...parts[1][1],...parts[2][0],...parts[0][1],...parts[1][0],...parts[2][1]];
 assert(b.join()===expected.join(),"B order");
 const pos=new Map(b.map((v,i)=>[v,i]));let checked=0;
 for(let i=0;i<3;i++){
  let q=blocks[i],P=parts[(i+2)%3][0].length,S=parts[(i+1)%3][1].length;
  // Every own-child interval that did not hit cut is preserved exactly.
  for(let a=0;a<L;a++)for(let z=a+1;z<L;z++){
   if(z<cut[i]||a>=cut[i])assert(pos.get(q[z])-pos.get(q[a])===z-a,"unchanged path");
   else {
    // Separating two pieces of each child uses the exact two other pieces.
    let between=i===0?parts[1][1].length+parts[2][0].length:
                 i===1?parts[2][0].length+parts[0][1].length:
                       parts[0][1].length+parts[1][0].length;
    let favorable=i===0?Math.max(parts[1][1].length,parts[2][0].length):
                  i===1?Math.max(parts[2][0].length,parts[0][1].length):
                        Math.max(parts[0][1].length,parts[1][0].length);
    assert(Math.abs(pos.get(q[z])-pos.get(q[a]))<=L+between-1,"separated path bound");
    if(favorable<=Math.ceil(L/2))assert(Math.abs(pos.get(q[z])-pos.get(q[a]))<=2*L,"favorable bound");
   }checked++;
  }
 }
 return [p,checked]
}
let merges=0,pairs=0;
for(const L of [3,5]){
 const P=all(L);for(const a of P)for(const b of P)for(const c of P)
 for(let i=1;i<L;i++)for(let j=1;j<L;j++)for(let k=1;k<L;k++){
  let [,q]=splice([a,b,c],[i,j,k]);merges++;pairs+=q
 }
 console.log("L="+L+" valid child permutations="+P.length)
}
// Several recursive exact hierarchy levels, deterministic pseudo-random choices.
let seed=1;function rnd(n){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed%n}
for(let r=0;r<30;r++){
 let level=Array.from({length:81},()=>[1,2,0]);
 while(level.length>1){
  let next=[];for(let i=0;i<level.length;i+=3){let ps=level.slice(i,i+3),L=ps[0].length,cut=ps.map(()=>1+rnd(L-1));
   // avoid quadratic all-pair check on giant parents by simply checking invariants via splice
   let [p,q]=splice(ps,cut);next.push(p);merges++;pairs+=q
  }level=next
 }
 assert(level[0].length===243&&cycle(level[0]),"recursive output")
}
console.log("PASS merges="+merges+" pairChecks="+pairs);
