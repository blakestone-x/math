'use strict';
const assert = require('node:assert/strict');
const directAll = process.argv.includes('--cross-check');
function breadth(a, circular) {
  let b=Infinity, m=a.length;
  for(let i=0;i<m;i++) for(let j=i+1;j<m;j++)
    b=Math.min(b,(circular?Math.min(j-i,m-j+i):j-i)+Math.abs(a[i]-a[j]));
  return b;
}
function scoreDirect(a) {
  const out=new Set(), m=a.length;
  for(let mask=1;mask<(1<<m);mask++){
    const vals=a.filter((_,i)=>mask&(1<<i));
    const index=new Map(vals.slice().sort((x,y)=>x-y).map((v,i)=>[v,i]));
    out.add(vals.map(v=>index.get(v)).join(','));
  }
  return out.size;
}
const tables = new Map();
function rankTable(m) {
  if(!tables.has(m)){
    const pop=new Uint8Array(1<<m);
    for(let i=1;i<pop.length;i++) pop[i]=pop[i>>1]+(i&1);
    tables.set(m,Array.from({length:m},(_,v)=>Uint8Array.from(pop,(_,s)=>pop[s&((1<<v)-1)])));
  }
  return tables.get(m);
}
function scoresAllCuts(a) {
  // Base 16, one leading digit 1 distinguishes lengths. m≤12 gives exact IEEE integers.
  const m=a.length, size=1<<m, RANK=rankTable(m), pow=Array.from({length:m+1},(_,i)=>16**i);
  assert(m<=12);
  const found=new Map(), pos=new Int8Array(m), bit=a.map(v=>1<<v);
  for(let s=1;s<size;s++){
    let code=0,k=0;
    for(let i=0;i<m;i++) if(s&bit[i]) {
      pos[k++]=i;
      code=16*code+RANK[a[i]][s];
    }
    for(let t=0;t<k;t++){
      const before=pos[(t+k-1)%k], here=pos[t];
      const cuts=(1<<(here+1))-(1<<(before+1))+(t===0?size-1:0);
      const key=pow[k]+code;
      found.set(key,(found.get(key)||0)|cuts);
      const lead=Math.floor(code/pow[k-1]);
      code=16*(code-lead*pow[k-1])+lead;
    }
  }
  const results=new Int32Array(m);
  for(let mask of found.values()) while(mask){
    const bit=mask&(-mask);
    results[31-Math.clz32(bit)]++;
    mask^=bit;
  }
  return results;
}
const cut=(p,k)=>p.slice(k).concat(p.slice(0,k));
function allChildren(p,visit) {
  const n=p.length;
  for(let g=1;g<=n;g++){
    const a=p.slice(0,g).concat([n],p.slice(g));
    const scores=scoresAllCuts(a);
    for(let k=0;k<=n;k++){
      const c=cut(a,k);
      if(directAll || n<=9) assert.equal(scores[k],scoreDirect(c));
      visit(c,scores[k]);
    }
  }
}
function linearParents(n,prefix,visit) {
  const p=prefix.slice(), used=new Set(p);
  function walk(){
    const k=p.length;
    if(k===n){visit(p);return;}
    for(let v=0;v<n;v++) if(!used.has(v) &&
        (k<1||Math.abs(v-p[k-1])>=3) && (k<2||Math.abs(v-p[k-2])>=2)) {
      p.push(v);used.add(v);walk();used.delete(v);p.pop();
    }
  }
  walk();
}
for(const [n,count,linearMargin,circMargin] of [[8,2,7,7],[9,4,14,14],[10,62,34,18],[11,816,70,33]]) {
  let c=0, children=0, minL=Infinity,minC=Infinity;
  linearParents(n,[0],p=>{
    if(breadth(p,true)<4) return;
    c++;
    const L=[-Infinity,-Infinity], C=L.slice();
    allChildren(p,(a,s)=>{
      children++;
      const l=+(breadth(a,false)>=4), h=+(breadth(a,true)>=4);
      L[l]=Math.max(L[l],s);C[h]=Math.max(C[h],s);
    });
    assert([...L,...C].every(Number.isFinite));
    minL=Math.min(minL,L[1]-L[0]); minC=Math.min(minC,C[1]-C[0]);
  });
  assert.deepEqual([c,children,minL,minC],[count,n*(n+1)*count,linearMargin,circMargin]);
  console.log(n,c,children,minL,minC);
}
for(let n=2;n<=8;n++){
  const rings=new Map();
  linearParents(n,[],p=>{
    const r=cut(p,p.indexOf(0));rings.set(r.join(','),r);
  });
  for(const p of rings.values()){
    let a=-Infinity,b=-Infinity;
    allChildren(p,(c,s)=>{a=Math.max(a,s);if(breadth(c,false)>=4)b=Math.max(b,s);});
    assert(!Number.isFinite(b)||a===b);
  }
  console.log('linear parent search',n,rings.size);
}
const p=[1,6,9,4,7,2,5,8,3].map(x=>x-1), out=[];
assert.deepEqual([breadth(p,false),breadth(p,true)],[4,3]);
allChildren(p,(a,s)=>out.push([s,breadth(a,false),breadth(a,true),a.map(v=>v+1)]));
assert.equal(out.length,90);
assert.equal(new Set(out.map(t=>t[3].join(','))).size,90);
const max=Math.max(...out.map(t=>t[0])), keep=Math.max(...out.filter(t=>t[1]>=4).map(t=>t[0]));
assert.deepEqual(out.filter(t=>t[0]===max),[[438,3,3,[7,2,10,5,8,3,1,6,9,4]]]);
assert.deepEqual(out.filter(t=>t[0]===keep && t[1]>=4),[[431,4,4,[7,2,5,8,3,10,1,6,9,4]]]);
console.log('linear breadth loss at parent length 9',max,keep);
