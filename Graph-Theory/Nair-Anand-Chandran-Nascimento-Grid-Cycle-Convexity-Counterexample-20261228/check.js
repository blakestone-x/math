/* Node.js, no packages. Literal graph-based hull, not rectangle merge. */
const assert=require("node:assert/strict");
const W=[[4,7],[7,4],[5,1],[4,0],[7,5],[5,2],[5,6],[4,6],[2,0],[6,7],[3,2],[2,3],[4,2],[1,5],[4,5],[0,3]];
function hull(S,m,n) {
  const h=new Set(S.map(([i,j])=>i*n+j));
  function neigh(v){const i=Math.floor(v/n),j=v%n;
    return [[i-1,j],[i+1,j],[i,j-1],[i,j+1]]
      .filter(([a,b])=>a>=0&&a<m&&b>=0&&b<n).map(([a,b])=>a*n+b);
  }
  for(;;){
    const C=new Map;let num=0;
    for(const v of h)if(!C.has(v)){
      const Q=[v];C.set(v,num);
      for(let i=0;i<Q.length;i++)for(const w of neigh(Q[i]))
        if(h.has(w)&&!C.has(w)){C.set(w,num);Q.push(w);}
      num++;
    }
    const add=[];
    for(let v=0;v<m*n;v++)if(!h.has(v)){
      const seen=new Set;
      for(const w of neigh(v))if(C.has(w)){
        if(seen.has(C.get(w))){add.push(v);break;}
        seen.add(C.get(w));
      }
    }
    if(!add.length)return h;
    for(const v of add)h.add(v);
  }
}
assert.equal(new Set(W.map(([i,j])=>8*i+j)).size,16);
assert.equal(hull(W,8,8).size,64);
assert(!W.some(([i,j])=>i===2&&j===5));
assert(!W.some(([i,j])=>i===0&&j===0));
for(let i=0;i<W.length;i++)
  assert(!hull([...W.filter((_,j)=>i!==j),[2,5]],8,8).has(0));
console.log("8x8: 16 seeds, full hull, 16/16 pivot-resistant deletions PASS");
const U=[...W.map(([i,j])=>[i+1,j]),[0,0],[0,8]],p=[3,5];
for(let k=1;k<=4;k++){
  const S=[];
  for(let t=0;t<k;t++)for(const [i,j] of U)
    if(t===0||i!==0||j!==0)S.push([i+8*t,j+8*t]);
  const n=8*k+1;
  assert.equal(S.length,17*k+1);
  assert.equal(new Set(S.map(([i,j])=>n*i+j)).size,S.length);
  assert(!S.some(([i,j])=>i===p[0]&&j===p[1]));
  assert.equal(hull(S,n,n).size,n*n);
  for(let i=0;i<S.length;i++)
    assert(!hull([...S.filter((_,j)=>i!==j),p],n,n).has(n*n-1));
  console.log({k,n,seeds:S.length,deletions:S.length,status:"PASS"});
}
