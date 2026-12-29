for(const P of [[3,5,7],[3,5,7,11]]) {
 const m=1<<P.length,Q=P.reduce((a,b)=>a*b,1);
 const w=Array.from({length:m},(_,s)=>2*P.reduce((a,p,j)=>a*((s>>j&1)?1:p-1),1));
 const d=w.map((_,s)=>w.reduce((z,v,t)=>z+((s&t)?v:0),0));
 let best=Infinity,ct=0,wit;
 for(let F=0;F<(1<<m);F++){
  let wsum=0;for(let s=0;s<m;s++) if(F>>s&1)wsum+=w[s];
  let rem=Q-wsum;if(rem<0)continue;
  let db=0,intr=0,links=new Array(m).fill(0);
  for(let s=0;s<m;s++)if(F>>s&1){db+=w[s]*d[s];for(let t=0;t<m;t++)if(s&t)links[t]+=w[s]}
  for(let s=0;s<m;s++)if(F>>s&1)intr+=w[s]*links[s];
  if(!rem){ct++;if(db-intr<best){best=db-intr;wit=[F,-1,0]}continue}
  for(let s=0;s<m;s++)if(!(F>>s&1)&&rem<w[s]){
   ct++;let val=db-intr+rem*(d[s]-2*links[s])-(s?rem*rem:0);
   if(val<best){best=val;wit=[F,s,rem]}
  }
 }
 const expected=P.length===3?[168,189]:[46716,33005];
 if(ct!==expected[0]||best!==expected[1])throw Error("certificate mismatch");
 console.log({P,ct,best,wit});
}
