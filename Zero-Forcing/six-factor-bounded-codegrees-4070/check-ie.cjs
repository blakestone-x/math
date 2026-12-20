const P=41n,Q=50n;
const pairs=(m)=>[...Array(m).keys()].flatMap(i=>[...Array(m-i-1).keys()].map(t=>[i,i+t+1]));
const fact=Array.from({length:26},(_,i)=>Q**BigInt(i));
const groups=new Map(); let masks=0,models=0,worst=-1n,proofcase=[];
function maxFail(H,w){
 const V=H.map((a,i)=>i).filter(i=>i!==w&&!H[w].has(i));
 const s=V.map(i=>5-H[i].size);
 const E=pairs(V.length).filter(([i,j])=>[...H[V[i]]].every(t=>!H[V[j]].has(t)));
 const key=JSON.stringify([s,E]); if(groups.has(key))return groups.get(key);
 let best=-1n;
 (function visit(k,sz,shared){
   if(k<E.length){
     visit(k+1,sz,shared);
     const [i,j]=E[k];
     if(sz[i]>0&&sz[j]>0){const z=sz.slice();z[i]--;z[j]--;visit(k+1,z,[...shared,(1<<i)|(1<<j)]);}
     return;
   }
   models++;
   const edges=shared;
   const subsetCount=1<<V.length;
   let result=0n;
   for(let U=0;U<subsetCount;U++){
     let num=0,t=0;
     for(let i=0;i<V.length;i++)if(U>>i&1){num+=s[i];t++;}
     for(const edgeMask of edges)if((U&edgeMask)===edgeMask)num--;
     const mass=P**BigInt(num)*fact[25-num];
     result+=t%2===0?mass:-mass;
   }
   if(result>best)best=result;
 })(0,s,[]);
 groups.set(key,best);return best;
}
for(let g=0;g<32768;g++){
 const H=Array.from({length:6},()=>new Set());
 pairs(6).forEach(([i,j],k)=>{if(g&(1<<k)){H[i].add(j);H[j].add(i);}});
 if(H.some(a=>a.size>2)||pairs(6).some(([i,j])=>[...H[i]].filter(t=>H[j].has(t)).length>1))continue;
 masks++;
 const f=H.reduce((sum,_,w)=>sum+maxFail(H,w),0n);
 if(f>worst){worst=f;proofcase=[g];}else if(f===worst)proofcase.push(g);
}
const den=Q**32n;
const good=P*Q**31n-P**7n*Q**25n-(Q-P)*P**6n*worst;
const bad=P*Q**31n-P**7n*Q**25n-6n*(Q-P)*P**6n*Q**25n;
if(125n*(39n*good+bad)<=40n*63n*den)throw Error("Density certificate failed");
console.log({masks,groups:groups.size,models,worst:String(worst),maximizers:proofcase.length,first:proofcase[0],survival:Number(good)/Number(den),robustSurvival:Number(39n*good+bad)/Number(40n*den)});

