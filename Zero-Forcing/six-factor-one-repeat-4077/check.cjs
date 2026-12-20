const P=77n,Q=100n, MC=5;
const pairs=(m)=>[...Array(m).keys()].flatMap(i=>[...Array(m-i-1).keys()].map(t=>[i,i+t+1]));
const fact=Array.from({length:26},(_,i)=>Q**BigInt(i));
const mode=typeof process!=='undefined'&&process.argv.includes('--ie');
const pMass=fact.map((x,i)=>P**BigInt(i)*fact[25-i]);
const groups=new Map(); let masks=0,models=0,worst=-1n,proofcase=[];
function maxFail(H,w){
 const V=H.map((a,i)=>i).filter(i=>i!==w&&!H[w].has(i));
 const s=V.map(i=>5-H[i].size);
 const E=pairs(V.length);
 const initially=E.reduce((a,[i,j],k)=>a|(+[...H[V[i]]].some(t=>H[V[j]].has(t))<<k),0);
 const key=JSON.stringify([s,initially]); if(groups.has(key))return groups.get(key);
 let best=-1n;
 let hyper=[];
 for(let h=1;h<(1<<V.length);h++){
  const I=V.map((_,i)=>i).filter(i=>h>>i&1);
  if(I.length<2||I.length>MC)continue;
  let req=0,good=true;
  for(const [i,j] of pairs(I.length)){const k=E.findIndex(([a,b])=>a===I[i]&&b===I[j]);if(k<0){good=false;break;}req|=1<<k;}
  if(good)hyper.push([h,I,req]);
 }
 (function visit(k,sz,shared,occupied,repeated){
   if(k<hyper.length){
     visit(k+1,sz,shared,occupied,repeated);
     const [h,I,req]=hyper[k];
     let curr=occupied, rep=repeated, z=sz.slice(), list=shared;
     for(let copies=0;copies<2;copies++){
      const overlap=curr&req;
      if((overlap&&(rep||(overlap&(overlap-1))))||I.some(i=>z[i]===0))break;
      rep=rep||!!overlap;curr|=req;
      for(const i of I)z[i]--;
      list=[...list,h];
      visit(k+1,z.slice(),list,curr,rep);
     }
     return;
   }
   models++;
   if(mode){
   let result=0n;
   for(let U=0;U<(1<<V.length);U++){
    let m=0,sign=1;
    for(let i=0;i<V.length;i++)if(U>>i&1){m+=sz[i];sign=-sign;}
    for(const h of shared)if(h&U)m++;
    if(sign===1)result+=pMass[m];else result-=pMass[m];
   }
   if(result>best)best=result;
   }else{
   const vars=shared.concat(sz.flatMap((r,i)=>Array(r).fill(1<<i)));
   let d=Array(1<<V.length).fill(0n);d[d.length-1]=1n;
   for(const b of vars){const o=d.map(x=>x*P);d.forEach((x,j)=>o[j&~b]+=x*(Q-P));d=o;}
   const result=d[0]*fact[25-vars.length];if(result>best)best=result;
   }

 })(0,s,[],initially,false);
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

if(worst!==198446911549710412167146238622872090000000000000000n||models!==1017272)throw Error("Unexpected replay envelope");
if(125n*(19n*good+bad)<=20n*63n*den)throw Error("Density threshold fails");
console.log({masks,groups:groups.size,models,worst:String(worst),maximizers:proofcase.length,first:proofcase[0],survival:Number(good)/Number(den),robustSurvival:Number(19n*good+bad)/Number(20n*den)});

