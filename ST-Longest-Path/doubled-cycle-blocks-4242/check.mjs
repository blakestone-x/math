// Verify both alternating selections under every physical rotation and reversed polygon indexing.
function runs(order, k, phase){
 const cuts=order.filter(a=>(a&1)===(((a>>1)&1)^phase));
 if(cuts.length!==k)return false;
 const pairPairs=[];
 const lr=a=>{const i=a>>1,j=(i+1)%k;return (a&1)?[j,i]:[i,j];};
 for(let i=0;i<k;i++){
   const a=lr(cuts[i])[1],b=lr(cuts[(i+1)%k])[0];
   pairPairs.push(a===b? -1:((a+1)%k===b ? a : ((b+1)%k===a? b:-1)));
 }
 return [...new Set(pairPairs)].sort((a,b)=>a-b).every((v,i)=>v===i)&&new Set(pairPairs).size===k;
}
let orientations=0, open=0;
for(let k=3;k<=41;k++){
 const o=[...Array.from({length:k},(_,i)=>2*i),...Array.from({length:k},(_,i)=>2*k-1-2*i)];
 for(const order of [o,[...o].reverse().map(a=>a^1)]) for(let r=0;r<2*k;r++){
   const v=order.slice(r).concat(order.slice(0,r));
   for(let phase=0;phase<2;phase++){if(!runs(v,k,phase))throw Error("closed");orientations++;}
 }
 for(const order of [o,[...o].reverse().map(a=>a^1)]) for(let j=0;j<2*k;j++){
   const missing=order[j], phase=1^((missing>>1)&1)^(missing&1);
   const tr=order.slice(j+1).concat(order.slice(0,j));
   if(!runs(tr,k,phase))throw Error("open"); open++;
 }
}
console.log({orientations,open});

// Check the exact local converse for every contiguous missing block in either pass, including full passes.
function oneCycleOfSegments(seq,k){
 const n=seq.length, loc=Array.from({length:k},()=>[]);
 if(!n)return false;
 seq.forEach((a,i)=>{let x=a>>1,y=(x+1)%k;if(a&1)[x,y]=[y,x];loc[x].push((i+n-1)%n);loc[y].push(i);});
 if(loc.some(a=>a.length&&a.length!==2))return false;
 const p=Array.from({length:n},(_,i)=>i),root=i=>p[i]===i?i:root(p[i]);
 for(const a of loc)if(a.length)p[root(a[0])]=root(a[1]);
 return p.every((_,i)=>root(i)===root(0));
}
let converseCases=0, candidateSubsets=0;
for(let k=3;k<=8;k++){
 const o=[...Array.from({length:k},(_,i)=>2*i),...Array.from({length:k},(_,i)=>2*k-1-2*i)];
 for(let j=0;j<2*k;j++)for(let q=2;q<=k-(j%k);q++){
   const tr=o.slice(j+q).concat(o.slice(0,j));converseCases++;
   for(let mask=1;mask<1<<tr.length;mask++){
     candidateSubsets++;
     const cuts=tr.filter((_,i)=>mask>>i&1);
     if(oneCycleOfSegments(cuts,k))throw Error("local converse");
   }
 }
}
console.log({converseCases,candidateSubsets});
