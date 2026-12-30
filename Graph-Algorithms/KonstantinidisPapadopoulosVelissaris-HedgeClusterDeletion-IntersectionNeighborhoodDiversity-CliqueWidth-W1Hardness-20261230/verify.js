const assert=require('assert');
let local=0;
for(let a=0;a<2;a++)for(let b=0;b<2;b++){
 let isCluster=edges=>{for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)for(let k=j+1;k<3;k++)if(edges.filter(([u,v])=>[i,j,k].includes(u)&&[i,j,k].includes(v)).length===2)return false;return true;};
 let C=[[0,1,a],[1,2,b]].filter(e=>e[2]).map(e=>e.slice(0,2));
 let I=[[0,1,a],[1,2,a],[0,2,b]].filter(e=>e[2]).map(e=>e.slice(0,2));
 assert.equal(isCluster(C),!(a&&b));assert.equal(isCluster(I),!a||!!b);local+=2;
}
let total=0,assign=0;
for(let mask=0;mask<2**12;mask++){
 // All 3-partite instances, each class exactly two vertices.
 let k=3,V=Array.from({length:k},(_,i)=>[2*i,2*i+1]),G=Array.from({length:k},()=>[]),groups=V.map(g=>g.slice()),E=[],bit=0;
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++){
  let el=[];for(let u of V[i])for(let v of V[j]){if(mask>>bit&1){let e={id:6+E.length,u,v,i,j,g:groups.length};E.push(e);el.push(e.id);}bit++;}
  groups.push(el);
 }
 if(groups.some(g=>!g.length))continue;
 let Q=groups.length,L=6+E.length,types=Array(L),cons=[],adj=Array.from({length:L},()=>new Set());
 const add=(a,b,mode)=>{cons.push([a,b,mode]);adj[a].add(b);adj[b].add(a)};
 groups.forEach((g,j)=>{g.forEach(a=>types[a]=j);for(let h=0;h<g.length;h++)for(let i=h+1;i<g.length;i++)add(g[h],g[i],0);});
 for(let e of E)for(let z of [...V[e.i],...V[e.j]])add(e.id,z,+(z===e.u||z===e.v));
 for(let a=0;a<L;a++)for(let b=a+1;b<L;b++){
  let x=types[a],y=types[b],e=a>=6?E[a-6]:b>=6?E[b-6]:null;
  let expected=x===y|| (x<3&&y>=3&& (x===e.i||x===e.j)) || (y<3&&x>=3&&(y===e.i||y===e.j));
  assert.equal(adj[a].has(b),expected);
 }
 let cliques=0;
 for(let a of V[0])for(let b of V[1])for(let c of V[2]){
  if([[a,b],[a,c],[b,c]].every(([u,v])=>E.some(e=>e.u===u&&e.v===v)))cliques++;
 }
 let retained=0;
 function go(i,S){if(i===Q){assign++;if(cons.every(([a,b,m])=>m?(!S.has(a)||S.has(b)):!(S.has(a)&&S.has(b))))retained++;return;}for(let a of groups[i]){S.add(a);go(i+1,S);S.delete(a);}}
 go(0,new Set());
 assert.equal(retained,cliques);total++;
}
console.log('PASS local gadget assignments:',local,'; nonempty-pair 3-partite instances:',total,'; exactly-one group assignments:',assign);
