// Run with Node.js: node audit-shadow.js. Supplements, not replaces, the proof.
let tests=0;
for(const k of [4,5,6]){
 const pairs=[]; for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)pairs.push([i,j]);
 for(let mask=0;mask<(1<<pairs.length);mask++){
  const es=pairs.filter((_,i)=>((mask>>i)&1)!==0);
  const d=Array(k).fill(0);for(const [u,v] of es){d[u]++;d[v]++;}
  const noCommon=d.every(x=>x>0);
  let omitPossible=false;
  for(let x=0;x<k;x++){
   if(es.every(([u,v])=>u!==x&&v!==x))omitPossible=true;
  }
  if(noCommon===omitPossible)throw Error('facet test '+k+' '+mask);
  if(noCommon){
   let rem=[...es];
   for(let i=rem.length-1;i>=0;i--){
    const [u,v]=rem[i];
    if(d[u]>1&&d[v]>1){rem.splice(i,1);d[u]--;d[v]--;}
   }
   if(d.some(x=>x===0)||rem.some(([u,v])=>d[u]!==1&&d[v]!==1))throw Error('star obstruction');
   if(k===5){
    const ds=d.slice().sort().join(',');
    if(ds!=='1,1,1,1,4'&&ds!=='1,1,1,1,2')throw Error('classification');
   }
  }
  tests++;
 }
}
console.log('PASS',tests,'exhaustive local shadow patterns');
