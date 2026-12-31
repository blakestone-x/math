let rng=0x72ca91f;function rand(){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng/2**32}
function verify(k,c,I){const M=2*c+2, marked=new Set(), key=(a,b)=>a<b?a+','+b:b+','+a;
  let original=0, localMarks=Array(k).fill(0);
  for(let j=0;j<k;j++){
    const z=2*j,t=z+1,gz=I[z].length,gt=I[t].length;
    let groups=[];
    if(Math.min(gz,gt)>M+c){}
    else if(Math.max(gz,gt)<=2*M+2*c)groups=[z,t];
    else groups=[gz<gt?z:t];
    for(const v of groups)for(const i of I[v]){marked.add(key(i,j));localMarks[j]++}
  }
  const markDegree=Array(k).fill(0);for(const e of marked){const [i,j]=e.split(',').map(Number);markDegree[i]++;markDegree[j]++}
  if(markDegree.some(x=>x>13*c+8))throw Error('degree');
  if(localMarks.some(x=>x>4*M+4*c))throw Error('local');
  const usedOut=Array.from({length:k},()=>new Set()),usedIn=Array.from({length:k},()=>new Set());
  let surviving=0,transfers=0,maxsize=0;
  for(let v=0;v<2*k;v++){
    original+=I[v].length;const j=v>>1,G=I[v].filter(i=>!marked.has(key(i,j)));if(!G.length)continue;
    surviving++;maxsize=Math.max(maxsize,G.length);if(G.length<=M)throw Error('small survivor');
    const repair=Array(G.length).fill(-1);
    function aug(a,seen){for(let b=0;b<G.length;b++)if(!seen[b]&&a!==b&&!usedOut[G[a]].has(G[b])){
      seen[b]=1;if(repair[b]<0||aug(repair[b],seen)){repair[b]=a;return true}
    }return false}
    for(let a=0;a<G.length;a++)if(!aug(a,new Uint8Array(G.length)))throw Error('Hall');
    for(let b=0;b<G.length;b++){const donor=G[repair[b]],receiver=G[b];if(donor===receiver||usedOut[donor].has(receiver)||usedIn[receiver].has(donor))throw Error('repeat');usedOut[donor].add(receiver);usedIn[receiver].add(donor);transfers++}
  }
  return {original,surviving,transfers,maxsize,markDegree:Math.max(...markDegree)}
}
let totals={cases:0,original:0,surviving:0,transfers:0,maxsize:0,markDegree:0};
for(let trial=0;trial<3000;trial++){
 const k=20+Math.floor(rand()*180),c=1+Math.floor(rand()*12),I=Array.from({length:2*k},()=>[]);
 const hot=Array.from({length:1+Math.floor(rand()*Math.min(12,k)),},()=>Math.floor(rand()*2*k));
 for(let i=0;i<k;i++){
  const seen=new Set(),d=Math.floor(rand()*(c+1));while(seen.size<d){let v=rand()<.8?hot[Math.floor(rand()*hot.length)]:Math.floor(rand()*2*k);if((v>>1)!==i&&!seen.has(v))seen.add(v)}
  for(const v of seen)I[v].push(i)
 }
 let r=verify(k,c,I);totals.cases++;totals.original+=r.original;totals.surviving+=r.surviving;totals.transfers+=r.transfers;totals.maxsize=Math.max(totals.maxsize,r.maxsize);totals.markDegree=Math.max(totals.markDegree,r.markDegree)
}
console.log(JSON.stringify(totals));