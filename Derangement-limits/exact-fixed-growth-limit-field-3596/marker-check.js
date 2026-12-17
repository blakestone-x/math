// Exact finite verification of optional-marker combinatorics. Run: node marker-check.js
function simple(a){
  for(let i=0;i<a.length-1;i++){
    let min=a[i],max=a[i];
    for(let j=i+1;j<a.length;j++){
      min=Math.min(min,a[j]);max=Math.max(max,a[j]);
      if(max-min===j-i&&(i>0||j+1<a.length))return false;
    }
  }
  return true;
}
function permutations(a,from,f){
  if(from===a.length){f(a);return;}
  for(let i=from;i<a.length;i++){
    [a[from],a[i]]=[a[i],a[from]];
    permutations(a,from+1,f);
    [a[from],a[i]]=[a[i],a[from]];
  }
}
function subsets(a,from,s,f){
  f(s);
  if(s.length===3)return;
  for(let i=from;i<a.length;i++)subsets(a,i+1,[...s,a[i]],f);
}
function assert(cond,why){if(!cond)throw Error(why);}
let bases=0,skels=0,envelopes=0,filled=0;
for(let k=4;k<=8;k++)permutations(Array.from({length:k},(_,i)=>i+1),0,tau=>{
  if(!simple(tau))return;
  bases++;
  for(let h=1;h<=3;h++){
    const top=tau.indexOf(k);
    const G=Array.from({length:k-h},(_,i)=>i+1).filter(i=>i!==top&&i!==top+1);
    subsets(G,0,[],chosen=>{
      if(chosen.length>h)return;
      for(let a=0;a<2;a++){
        const byGap=new Map(chosen.map((g,i)=>[g,k+(a?chosen.length-i:i+1)]));
        const sig=[];
        for(let i=0;i<k;i++){
          sig.push(tau[i]);
          if(byGap.has(i+1))sig.push(byGap.get(i+1));
        }
        assert(simple(sig),"enlarged marker scaffold is not simple");
        assert(sig.filter(x=>x<=k).join(",")===tau.join(","),"old scaffold does not recover");
        for(let i=0;i<sig.length;i++)if(sig[i]>k){
          for(let p=0;p<5;p++){ // five deterministic nonempty varying old-block assignments
            const sz=v=>v>k?1:1+(v*v+p*v+p)%5;
            const pos=1+sig.slice(0,i).reduce((s,v)=>s+sz(v),0);
            const val=1+sig.filter(v=>v<sig[i]).reduce((s,v)=>s+sz(v),0);
            assert(pos<val,"marker supplied a fixed point");
            filled++;
          }
        }
        skels++;
      }
    });
    // Disjoint gap bundles of size c verify weighted coefficient binom(h,t)c^t.
    for(let c=1;c<=3;c++){
      const b=Math.floor(G.length/c);
      if(b>3)continue;
      const allowed=G.slice(0,b*c);
      const counts=Array(b+1).fill(0);
      subsets(allowed,0,[],s=>{
        const bundles=s.map(g=>Math.floor(allowed.indexOf(g)/c));
        if(new Set(bundles).size===s.length)counts[s.length]++;
      });
      let choose=1;
      for(let t=0;t<=b;t++){
        if(t)choose=choose*(b-t+1)/t;
        assert(counts[t]===choose*c**t,"bundle weight polynomial differs");
      }
      envelopes++;
    }
  }
});
console.log(JSON.stringify({bases,annotatedSkeletons:skels,markerFillChecks:filled,bundleCounts:envelopes}));
