// Exact selector and unique-extension diagnostic for promised degree-fiber reduction.
'use strict';
const assert=(x,s='assertion')=>{if(!x)throw Error(s);};
let stats={formulas:0,selectorSolutions:0,active:0,fallback:0,clauseTruthRows:0};
for(let a1=0;a1<=1;a1++)for(let a2=0;a2<=1;a2++)for(let a3=0;a3<=1;a3++){
 let cnt=0;
 for(let M=0;M<32;M++){let[u,v,w,t,x]=Array.from({length:5},(_,i)=>(M>>i)&1);if(a1+u+v===1&&1-a2+u+w===1&&v+w+t===1&&1-a3+v+x===1)cnt++;}
 assert(cnt===(a1||a2||a3),'truth gadget');stats.clauseTruthRows++;
}
function test(v,F){
 let A=v+F.length+1,G=[],V=v+1+A,b=v+1;
 for(let x=1;x<=v;x++)G.push([b,-x]);for(let j=0;j<A;j++)G.push([b,-(v+2+j)]);
 for(let C of F){
  let[l1,l2,l3]=C,gate=++V;G.push([-l1,gate],[-l2,gate],[l1,l2,-gate],[-b,gate,l3]);
 }
 assert(V<=2*A&&G.length<=5*A);
 let src=V,oldFormula=G.slice(),clauses=[],a=++V,h=++V,z=++V,d=++V,e=++V,f=++V;
 // Use 1-based variables; each auxiliary is positive.
 function add(...x){assert(new Set(x).size===3);clauses.push(x);}
 add(a,h,z);add(a,h,d);add(z,d,e);add(a,e,f);
 let comp=[];for(let i=1;i<=src;i++){let t=++V;comp[i]=t;comp[t]=i;add(i,t,z);}comp[z]=e;comp[e]=z;
 for(let C of oldFormula){let L=C.map(l=>l>0?l:comp[-l]);while(L.length<3)L.push(z);let [a1,a2,a3]=L,u=++V,v=++V,w=++V,t=++V,x=++V;add(a1,u,v);add(comp[a2],u,w);add(v,w,t);add(comp[a3],v,x);}
 assert(clauses.length<=26*A);
 let got=new Set(),fallback=0;
 function solve(x){
  let changed=true;while(changed){changed=false;for(let C of clauses){
   let s=0,U=[];for(let i of C)if(x[i]===-1)U.push(i);else s+=x[i];
   if(s>1||s+U.length<1)return;
   if(U.length&&(s===1||s+U.length===1)){for(let i of U)x[i]=s===1?0:1;changed=true;}
  }}
  let i=x.indexOf(-1,1);if(i>=0){let y=x.slice();y[i]=0;solve(y);x[i]=1;solve(x);return;}
  assert(oldFormula.every(C=>C.some(l=>l>0?x[l]===1:x[-l]===0)),'source formula');
  let key=x.slice(1,src+1).join('');assert(!got.has(key),'unique extension');got.add(key);
  if(x[b]){assert(F.every(C=>C.some(l=>l>0?x[l]===1:x[-l]===0)),'active witness');stats.active++;}
  else {assert(x.slice(1,v+2+A).every(q=>q===0),'fallback all zeros');fallback++;stats.fallback++;}
 }
 solve(Array(V+1).fill(-1));
 let cnt=0;for(let S=0;S<(1<<v);S++)if(F.every(C=>C.some(l=>(((S>>(Math.abs(l)-1))&1)===Number(l>0)))))cnt++;
 assert(fallback===1&&got.size===1+2**A*cnt,'selector count');stats.formulas++;stats.selectorSolutions+=got.size;
}
test(1,[[1,1,1]]);
test(1,[[1,1,1],[-1,-1,-1]]);
test(2,[[1,2,2]]);
test(2,[[1,-2,1],[-1,2,-2]]);
test(2,[]);
console.log('PASS',JSON.stringify(stats));