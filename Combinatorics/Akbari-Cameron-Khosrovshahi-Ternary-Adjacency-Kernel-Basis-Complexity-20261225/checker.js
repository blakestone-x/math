// Exact small positive 1-in-3 SAT -> subcubic bipartite kernel test.
const assert = require('node:assert/strict');
let cases=0, assignments=0, rankChecks=0;
function run(n, clauses) {
  const orig=[], add=(...row)=>orig.push(row);
  for(let i=0;i<n;i++)add(['x'+i,1],['y'+i,1],['s',-1]);
  for(let j=0;j<clauses.length;j++){
    const [a,b,c]=clauses[j],p='p'+j,q='q'+j,z='z'+j,v='v'+j,w='w'+j;
    add(['x'+a,1],['x'+b,1],[p,-1]);
    add([p,1],['x'+c,1],[q,-1]);
    add([q,1],['s',-1],[z,-1]);
    add([z,1],['s',1],[v,-1]);
    add([z,1],['s',-1],[w,-1]);
  }
  const occ=new Map(), rows=[], cols=[];
  const col=(name,sign)=>{let i=cols.length;cols.push([name,sign]);return i};
  for(const row of orig){
    rows.push(row.map(([name,sign])=>{const i=col(name,sign);
      if(!occ.has(name))occ.set(name,[]);occ.get(name).push(i);return i}));
  }
  for(const [name,ii] of occ)for(let j=1;j<ii.length;j++){
    const a=ii[j-1],b=ii[j];
    if(cols[a][1]!==cols[b][1])rows.push([a,b]);
    else {const h=col(name,-cols[a][1]);rows.push([a,h],[h,b]);}
  }
  const degree=Array(cols.length).fill(0);
  for(const r of rows){assert(r.length<=3&&new Set(r).size===r.length);for(const i of r)degree[i]++}
  assert(degree.every(d=>d<=3&&d>0));
  const basis=new Map();
  for(const row of rows){let v=row.reduce((z,i)=>z^(1n<<BigInt(i)),0n);
    while(v){const key=v.toString(2).length;if(!basis.has(key)){basis.set(key,v);break}v^=basis.get(key);}
  }
  assert.equal(basis.size,rows.length);assert.equal(cols.length-rows.length,n+1);rankChecks++;
  // Check actual connectivity.
  const neighbors=Array.from({length:cols.length+rows.length},()=>[]);
  rows.forEach((r,j)=>r.forEach(i=>{neighbors[i].push(cols.length+j);neighbors[cols.length+j].push(i)}));
  let seen=new Set([0]), stack=[0];while(stack.length){for(const j of neighbors[stack.pop()])if(!seen.has(j)){seen.add(j);stack.push(j)}}
  assert.equal(seen.size,neighbors.length);
  let sat=false, span=false, units=new Set();
  for(let mask=0;mask<2**n;mask++)sat ||= clauses.every(c=>c.reduce((s,i)=>s+((mask>>i)&1),0)===1);
  for(let s=-1;s<=1;s++)for(let k=0;k<3**n;k++){
    let v={s},x=[],z=k;
    for(let i=0;i<n;i++){x.push(z%3-1);z=Math.floor(z/3);v['x'+i]=x[i];v['y'+i]=s-x[i]}
    clauses.forEach(([a,b,c],j)=>{v['p'+j]=x[a]+x[b];v['q'+j]=v['p'+j]+x[c];v['z'+j]=v['q'+j]-s;v['v'+j]=v['z'+j]+s;v['w'+j]=v['z'+j]-s});
    const u=cols.map(([name,sgn])=>sgn*v[name]);assert(rows.every(r=>r.reduce((a,i)=>a+u[i],0)===0));
    let ternary=u.every(a=>Math.abs(a)<=1);if(ternary&&s){span=true;assert(clauses.every(c=>c.reduce((a,i)=>a+x[i],0)===s))}
    if(ternary&&!s&&x.filter(a=>a!==0).length===1)units.add(x.findIndex(a=>a!==0));
    assignments++;
  }
  assert.equal(units.size,n);assert.equal(sat,span);cases++;
}
for(let n=1;n<=5;n++){const all=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)all.push([a,b,c]);
for(let m=0;m<2**all.length;m++)run(n,all.filter((_,i)=>(m>>i)&1));}
console.log({cases,assignments,rankChecks,status:'PASS'});
