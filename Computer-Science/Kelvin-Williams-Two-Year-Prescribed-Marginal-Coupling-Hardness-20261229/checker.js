'use strict';
let seed=31337;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
const key=(a,b)=>a+'|'+b;
function build(n,clauses){
 const P=clauses.length, pool=[[],[]], edges=[new Map(),new Map()], groups=[[],[]];
 for(let t=0;t<2;t++){
  let ids=[0,0]; // private left and right counts
  const priv=s=>'D'+t+'_'+(ids[s]++);
  function add(u,v,bit,i){
   if(u.s===v.s)throw Error('same shore');
   const l=u.s===0?u:v,r=u.s===0?v:u;
   const k=key(l.id,r.id);if(edges[t].has(k))throw Error('duplicate edge');
   edges[t].set(k,[i,bit]);
  }
  for(let i=0;i<n;i++){
   const ports=clauses.flatMap((c,j)=>c[2*t]===i?[[j,c[2*t+1]]]:[]);
   if(!ports.length)throw Error('missing variable');
   const points=ports.map(([j,b])=>[{s:b,id:'C'+j},{s:1-b,id:'C'+j}]);
   for(let j=0;j<ports.length;j++){
    const [a,b]=points[j], z=points[(j+1)%points.length][0];
    add(a,b,a.s,i);
    let len=b.s===z.s?2:3;
    if(i===0&&j===0)len+=8;
    let u=b;
    for(let k=1;k<len;k++){const v={s:1-u.s,id:priv(1-u.s)};add(u,v,u.s,i);u=v;}
    add(u,z,u.s,i);
   }
  }
  if(ids[0]!==ids[1]||ids[0]<4)throw Error('bad private size');
  pool[t]=Array.from({length:ids[0]},(_,j)=>'D'+t+'_'+j);
 }
 for(let t=0;t<2;t++){
  const d=pool[1-t], match=new Map();
  function aug(a,vis){for(const b of d)if(!vis.has(b)&&!edges[1-t].has(key(a,b))){
   vis.add(b);if(!match.has(b)||aug(match.get(b),vis)){match.set(b,a);return true;}
  }return false;}
  for(const a of d)if(!aug(a,new Set()))throw Error('complement matching');
  for(const [b,a] of match)edges[t].set(key(a,b),[-1,0]);
 }
 const all=Array.from({length:P},(_,j)=>'C'+j).concat(...pool);
 const shared=[...edges[0].keys()].filter(k=>edges[1].has(k));
 if(shared.length!==P||shared.some(k=>!k.startsWith('C')||k.split('|')[0]!==k.split('|')[1]))throw Error('shared');
 for(let j=0;j<P;j++){
  const c=clauses[j],k=key('C'+j,'C'+j);
  for(let t=0;t<2;t++)if(edges[t].get(k).join()!==c.slice(2*t,2*t+2).join())throw Error('label');
 }
 function assignment(t,mask){
  const selected=[...edges[t]].filter(([,a])=>a[0]<0||((mask>>a[0])&1)===a[1]).map(([k])=>k);
  const R=new Set(),C=new Set();
  for(const k of selected){const [r,c]=k.split('|');R.add(r);C.add(c);}
  if(selected.length!==all.length||R.size!==all.length||C.size!==all.length)throw Error('not matching');
  return new Set(selected);
 }
 return {assignment,all,shared,edges};
}
let formulas=0,pairs=0,matched=0,ports=0,graphs=0,stable=0,colours=0;
for(let z=0;z<360;z++){
 const n=1+rnd(5), c=[];
 for(let i=0;i<n;i++)c.push([i,0,i,1],[i,1,i,0]);
 for(let j=0;j<8;j++)c.push([rnd(n),rnd(2),rnd(n),rnd(2)]);
 const B=build(n,c),As=[[],[]];
 for(let t=0;t<2;t++)for(let m=0;m<(1<<n);m++){As[t].push(B.assignment(t,m));matched++;}
 for(let a=0;a<(1<<n);a++)for(let b=0;b<(1<<n);b++){
  const predicted=!c.some(([i,x,j,y])=>((a>>i)&1)===x&&((b>>j)&1)===y);
  const actual=![...As[0][a]].some(k=>As[1][b].has(k));
  if(actual!==predicted)throw Error('formula mismatch');pairs++;
 }
 formulas++;ports+=c.length;
}
for(let n=1;n<=4;n++){
 const es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);
 for(let h=0;h<(1<<es.length);h++){
  const E=es.filter((_,j)=>(h>>j)&1),m=3*n,H=[];
  for(let i=0;i<n;i++)for(let a=0;a<3;a++)for(let b=a+1;b<3;b++)H.push([3*i+a,3*i+b]);
  for(const [i,j] of E)for(let a=0;a<3;a++)H.push([3*i+a,3*j+a]);
  const c=[];for(let i=0;i<m;i++)c.push([i,0,i,1],[i,1,i,0]);for(const [i,j] of H)c.push([i,1,j,1]);
  const B=build(m,c);
  const Z0=B.assignment(0,0),Z1=B.assignment(1,0);
  if([...Z0].some(k=>Z1.has(k)))throw Error('zero assignment');
  let k1=0,k2=0;
  for(let a=0;a<(1<<m);a++){
   if(H.some(([i,j])=>((a>>i)&1)&&((a>>j)&1)))continue;
   const U=B.assignment(0,a),V=B.assignment(1,a);
   if([...U].some(k=>V.has(k)))throw Error('stable mismatch');
   stable++;let full=true;for(let i=0;i<n;i++)if(((a>>(3*i))&7)===0)full=false;
   if(full)k1++;
  }
  for(let a=0;a<3**n;a++){
   let x=a, v=[];for(let i=0;i<n;i++){v.push(x%3);x=Math.floor(x/3);}
   if(!E.some(([i,j])=>v[i]===v[j])){k2++;colours++;}
  }
  if(k1!==k2)throw Error('colour mismatch');graphs++;
 }
}
console.log(JSON.stringify({formulas,ports,matched,pairs,graphs,stable,colours}));
