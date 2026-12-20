'use strict';
const assert=require('node:assert/strict');
let trees=0,branches=0;
for(const m of [3,5,9,17,33,65,129]) for(const C of [1,2,4]){
  const R=Math.ceil(Math.sqrt(m)),L=2*Math.ceil((C+1)*Math.sqrt(m)),Q=2*Math.ceil(m**0.25);
  const G=[[]], color=[0];
  const join=v=>{const w=G.length;G.push([v]);G[v].push(w);color.push(1-color[v]);return w;};
  for(let j=0;j<R;j++){
    let v=0;
    for(let d=1;d<=L;d++){v=join(v);if(d<L&&d%Q===0) join(v);}
  }
  assert.equal(G.length-1,R*(L+Math.floor((L-1)/Q)));
  assert(G.length-1>=C*m);
  for(let v=0;v<G.length;v++) if(color[v]===0){
    for(const u of G[v]){
      let count=0,q=0;
      const stack=[[u,v]];
      while(stack.length){const [x,parent]=stack.pop();q+=color[x]===0?-1:1;count++;for(const y of G[x])if(y!==parent)stack.push([y,x]);}
      assert(q>=0);assert.equal((count-q)%2,0);branches++;
    }
  }
  trees++;
}
console.log({trees,branches});