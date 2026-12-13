function run(log){
 const yes=(q,s)=>{if(!q)throw Error(s);};
 function* words(n,k,p=[]){if(p.length===n){yield p;return;}for(let i=1;i<=k;i++)yield*words(n,k,[...p,i]);}
 function cap(w,S,l){const I=w.map((z,i)=>z>=S?i:-1).filter(i=>i>=0);return I.reduce((a,i,j)=>a+Math.min(l+1,((I[(j+1)%I.length]-i+w.length-1)%w.length)+1),0);}
 const split=(w,i,x)=>[...w.slice(0,i),x,w[i]-x,...w.slice(i+1)];
 const marked=(w,i,x,S)=>w[i]>=S&&(x>=S)===(w[i]-x>=S);
 let branch=0,death=0,other=0;
 for(let n=2;n<=5;n++)for(const w of words(n,5))for(let S=2;S<=4;S++)for(let l=1;l<=4;l++)for(let i=0;i<n;i++)for(let x=1;x<w[i];x++){
   const y=w[i]-x, v=split(w,i,x), before=cap(w,S,l), after=cap(v,S,l), k=(x>=S?1:0)+(y>=S?1:0);
   if(w[i]>=S&&k===2){branch++;yes(after===before+1,"branch potential");}
   else if(w[i]>=S&&k===0){death++;yes(after>=before-2*(l+1),"death potential");}
   else {other++;yes(after===before||after===before+1,"monotone continuation");}
 }
 log(["potential",branch,death,other].join(" "));
 const heavy=(w,R,S)=>w.slice(0,R).map(z=>z>=S?1:0).join("");
 let tested=0;
 for(let R=1;R<=4;R++)for(const w of words(R+2,5))for(let S=2;S<=4;S++)for(let i=0;i<R;i++)for(let x=1;x<w[i];x++){
   if(marked(w,i,x,S))continue;
   const v=split(w,i,x),I=i+1,t=heavy(w,R,S);if(heavy(v,R,S)!==t)continue;
   for(let j=0;j<R;j++)for(let z=1;z<v[j];z++){
     if(marked(v,j,z,S))continue;const y=split(v,j,z);if(heavy(y,R,S)!==t)continue;
     const from=I+(j<I?1:0),to=j+1,slab=y.slice(Math.min(from,to),Math.max(from,to));tested++;
     yes(slab.length<=R&&slab.every(z=>z<S),"two hits straddle heavy");
   }
 }
 log(["unmarked same-slot hit pairs",tested].join(" "));
 const n=16,block=4;let ranks=0,pairs=0;
 for(let b=0;b<1<<(n-1);b++){
   const R=[0];for(let i=0;i<n-1;i++)R.push(R[i]+((b>>i)&1));const all=[...new Set(R)];
   const flat=Array.from({length:n/block},(_,k)=>R[k*block]===R[(k+1)*block-1]);
   for(const q of all){ranks++;let nf=0;for(let k=0;k<n/block;k++)if(!flat[k]&&R.slice(k*block,(k+1)*block).includes(q))nf++;yes(nf<=2,"rank covers too many nonflat blocks");}
   for(const q of all)for(const r of all)if(q<=r){pairs++;const hits=R.filter(z=>z===q||z===r).length;yes(hits<=block*(flat.filter(Boolean).length+4),"coverage bound");}
 }
 log(["gap coverage",1<<(n-1),ranks,pairs].join(" "));
}
run(console.log);
