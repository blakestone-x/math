// Independent exact integer control of fixed-block summaries and uncertain occupancy.
// Author checker; not a substitute for Frank–Tardos theorem or independent audit.
let seed=20261225, random=n=>((seed=(1664525*seed+1013904223)>>>0)%n);
const min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
let checks=0, fixedImpossible=0, ties=0, accepted=0;
for(let trial=0;trial<1500;trial++){
  let T=1+random(15), n=1+random(4);
  let cap=BigInt(random(30)), b0=BigInt(random(Number(cap)+1)), load=BigInt(random(25));
  let den=BigInt(1+random(4)), effIn=BigInt(1+random(Number(den))), effOut=BigInt(1+random(Number(den)));
  // Use scaled state units den and integer input, so effective increments
  // are exact multiples in common denominator den.
  cap*=den;b0*=den;load*=den;
  let scale=trial%10===0?10n**40n:1n;cap*=scale;b0*=scale;load*=scale;
  let F=Array.from({length:T},()=>BigInt(random(30))*scale);
  let jobs=[];
  for(let i=0;i<n;i++){
    let r=random(T),h=1+random(T-r),l=1+random(h);
    jobs.push({r,h,l,phi:h-l+1,e:BigInt(1+random(12))*scale});
  }
  const active=(j,a,t)=>j.r+a<=t&&t<j.r+a+j.l;
  const g=(t,offsets)=>{
    let D=F[t];
    for(let i=0;i<n;i++)if(active(jobs[i],offsets[i],t))D-=jobs[i].e;
    return min(load,D>=0n?D*effIn:D*den*effOut);
  };
  // effOut factor is integer >=1; still an admissible exact reciprocal
  // efficiency. No physical sign ambiguity for D=0.
  let U=Array.from({length:T},(_,t)=>jobs.some(j=>(j.r<=t&&t<=j.r+j.phi-2)||(j.r+j.l<=t&&t<=j.r+j.l+j.phi-2)));
  let records=[], impossible=false;
  for(let t=0;t<T;){
    if(U[t]){records.push({t});t++;continue}
    let S=0n,L=0n,C=null,start=t;
    while(t<T&&!U[t]){
      // Verify supposedly fixed occupancy for every legal offset.
      for(let j of jobs)for(let a=0;a<j.phi;a++)if(active(j,a,t)!==active(j,0,t))throw Error("uncertain omission");
      let v=g(t,Array(n).fill(0));S+=v;L=max(L,-S);C=C===null?cap:min(cap,C+v);
      if(C<0n)impossible=true;
      t++;
    }
    records.push({S,L,C,start,stop:t});
  }
  if(impossible)fixedImpossible++;
  function recur(i,offs){
    if(i<n){for(let a=0;a<jobs[i].phi;a++)recur(i+1,[...offs,a]);return}
    let x=b0,ok=true, states=[];
    for(let t=0;t<T;t++){x=min(cap,x+g(t,offs));states.push(x);if(x<0n)ok=false}
    let y=b0,yes=!impossible;
    if(yes)for(let rec of records){
      if("t" in rec){let z=g(rec.t,offs);y=min(cap,y+z);if(y!==states[rec.t])throw Error("variable state");if(y<0n){yes=false;break}}
      else{
        if(y===rec.L)ties++;
        if(y<rec.L){yes=false;break}
        y=min(rec.C,y+rec.S);
        if(y!==states[rec.stop-1])throw Error("fixed state");
      }
    }
    if(ok!==yes)throw Error("acceptance mismatch");checks++;if(ok)accepted++;
  }
  recur(0,[]);
}
text({trials:1500,checks,fixedImpossible,ties,accepted});
