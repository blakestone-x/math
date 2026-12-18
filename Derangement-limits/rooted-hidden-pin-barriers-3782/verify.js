// Exact finite verification of the rooted two-point pin example. Run with Node.js.
function* perms(n) {
  const a=Array.from({length:n},(_,i)=>i+1);
  function* gen(i){if(i===n){yield a.slice();return;}for(let j=i;j<n;j++){[a[i],a[j]]=[a[j],a[i]];yield* gen(i+1);[a[i],a[j]]=[a[j],a[i]];}}
  yield* gen(0);
}
function marked(n){
  const out=[];
  for(const p of perms(n)) for(let h=0;h<=n;h++)
  for(let a=0;a<=n;a++) for(let b=a;b<=n;b++){
    const x=[0,a,b,n]; let ok=true;
    for(let c=0;c<3;c++){
      let low=0,high=0;
      for(let j=x[c];j<x[c+1];j++){
        const v=p[j];
        if(v<=h){if(v<=low)ok=false;low=v;}else{if(v<=high)ok=false;high=v;}
      }
    }
    if(ok)out.push([p,h,x]);
  }
  return out;
}
const M=Array.from({length:8},(_,i)=>marked(i));
for(let m=0;m<=7;m++){
  const models=new Set(),fromRoot=new Map(),descendingColored=new Map();let checked=0;
  for(let na=0;na<=m;na++)for(const [a,ha,ac] of M[na])for(const [b,hb,bc] of M[m-na]){
    const liftA=v=>v+(v>ha?hb:0);
    const liftB=v=>v+(v<=hb?ha:na);
    const p=[];
    for(let c=0;c<3;c++) p.push(...a.slice(ac[c],ac[c+1]).map(liftA),...b.slice(bc[c],bc[c+1]).map(liftB));
    const h=ha,v=ac[1],q=p.map(x=>x+(x>h?2:0)),key=p.join(',')+';'+h+';'+v;
    models.add(key); checked++;
    const rooted=[h+1,...q.slice(0,v),h+2,...q.slice(v)];
    const rp=rooted.indexOf(rooted[0]+1);
    if(rp!==v+1)throw Error('root propagation');
    const decoded=rooted.filter((_,i)=>i!==0&&i!==rp).map(x=>x<rooted[0]?x:x-2).join(',')+';'+(rooted[0]-1)+';'+(rp-1);
    if(decoded!==key)throw Error('wrong rooted decode');
    const rkey=rooted.join(',');
    if(fromRoot.has(rkey)&&fromRoot.get(rkey)!==key)throw Error('rooted collision');
    fromRoot.set(rkey,key);
    const desc=[...q.slice(0,v),h+2,h+1,...q.slice(v)];
    const dkey=desc.join(',')+';'+v;
    if(descendingColored.has(dkey)&&descendingColored.get(dkey)!==key)throw Error('colored collision');
    descendingColored.set(dkey,key);
  }
  if(fromRoot.size!==models.size||descendingColored.size!==models.size)throw Error('model mismatch');
  console.log([m+2,checked,models.size].join(' '));
}
