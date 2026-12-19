"use strict";
function check(x,msg){if(!x)throw Error(msg);}
let seed=732011, fixtures=0, good=0, mixed=0, oversized=0, doubleTouch=0, unionChecks=0;
const rnd=n=>(seed=(Math.imul(1664525,seed)+1013904223)>>>0)%n;
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
for(let t=0;t<20000;t++){
  const k=2+rnd(5), m=12+rnd(70), D=1+rnd(15);
  const T=Array.from({length:D},()=>{
    const a=[], j0=rnd(k);
    for(let j=0;j<k;j++) if(j===j0||rnd(3)>0){
      const n=j===j0?2+rnd(117):1+rnd(107);
      for(let i=0;i<n;i++) a.push(j);
    }
    for(let i=a.length-1;i>0;i--){const h=rnd(i+1);[a[h],a[i]]=[a[i],a[h]];}
    return a;
  });
  const w=Array.from({length:m},()=>rnd(k));
  const cuts=Array.from({length:D},()=>rnd(m+1)).sort((a,b)=>a-b);
  if(t%5===0){cuts[0]=0;cuts[D-1]=m;}
  const A=Array.from({length:k},()=>[]);
  const B=Array.from({length:D},()=>Array.from({length:k},()=>[]));
  let rank=0,h=0;
  for(let i=0;i<=m;i++){
    while(h<D&&cuts[h]===i){
      for(const j of T[h]) B[h][j].push(++rank);
      for(let j=0;j<k;j++) A[j].push(...B[h][j].slice().reverse());
      h++;
    }
    if(i<m) A[w[i]].push(++rank);
  }
  const P=A.flat();
  fixtures++;
  if(!Array.from({length:k-1},(_,j)=>w.lastIndexOf(j)>w.indexOf(j+1)&&w.includes(j+1)).every(Boolean)) continue;
  good++;
  mixed+=Number(B.some(x=>x.some(s=>s.length===1)));
  oversized+=Number(B.some(x=>x.some(s=>s.some((v,i)=>i>0&&v-s[i-1]>m))));
  const seams=[];
  const detected=Array.from({length:D},()=>Array.from({length:k},()=>[]));
  let p=0;
  function nextDescent(){
    while(p+1<P.length && P[p]<P[p+1]) p++;
    check(p+1<P.length,"missing descent");
  }
  for(let j=0;j<k;j++){
    for(let h=0;h<D;h++){
      const n=T[h].filter(x=>x===j).length;
      if(n<2)continue;
      nextDescent();
      for(let i=1;i<n;i++) check(P[p+i-1]>P[p+i],"block not descending");
      detected[h][j]=P.slice(p,p+n).reverse();
      check(eq(detected[h][j],B[h][j]),"wrong long block");
      p+=n-1;
    }
    if(j+1<k){ nextDescent(); seams.push(p+1); p++;}
  }
  check(eq(seams,A.slice(0,-1).map((_,i)=>A.slice(0,i+1).reduce((s,a)=>s+a.length,0))),"wrong seam");
  doubleTouch+=seams.filter(v=>P[v-2]>P[v-1]&&P[v]>P[v+1]).length;
  let prior=0;
  const pin=new Set(), rcuts=[];
  for(let h=0;h<D;h++){
    const j=detected[h].findIndex(a=>a.length>0);
    const c=detected[h][j][0]-1-T[h].indexOf(j)-prior;
    rcuts.push(c);
    for(let i=1;i<=T[h].length;i++) pin.add(c+prior+i);
    prior+=T[h].length;
  }
  check(eq(rcuts,cuts),"wrong anchors");
  const rw=[];
  let j=0;
  for(let i=0;i<P.length;i++){
    if(i===seams[j])j++;
    if(!pin.has(P[i]))rw.push([P[i],j]);
  }
  check(eq(rw.sort((a,b)=>a[0]-b[0]).map(x=>x[1]),w),"wrong active word");
}
for(let k=2;k<=5;k++)for(let m=2;m<=8;m++){
 let bad=0;
 const w=new Array(m);
 for(let a=0;a<k**m;a++){
   for(let i=0,x=a;i<m;i++,x=Math.floor(x/k))w[i]=x%k;
   if(w.indexOf(1)<0||w.lastIndexOf(0)<w.indexOf(1))bad++;
 }
 check(bad===(k-1)**m + m*(k-1)**(m-1),"wrong event probability");
 unionChecks++;
}
console.log({fixtures,good,mixed,oversized,doubleTouch,unionChecks});