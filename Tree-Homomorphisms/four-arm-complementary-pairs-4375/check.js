// Exact folded walk checker for two complementary arm pairs (Dec 22 2026)
function cert(m,e1,e2){
  const H=(m-1)/2,g=x=>{x=((x%m)+m)%m;return Math.min(x,m-x)},assert=(c,msg)=>{if(!c)throw Error([msg,m,e1,e2].join(' '))};
  const lens=[e1,m-e1,e2,m-e2];
  if(e1===e2){let x=-e1;return [[...lens.map((L,i)=>Array.from({length:L+1},(_,k)=>g(x+(i%2?-k:k))))]];}
  function down(j,k=0){return Array.from({length:j-k+1},(_,i)=>j-i)}
  function top(j,k,n){return [...Array.from({length:H-j+1},(_,i)=>j+i),...Array(n).fill(H),...down(H,k).slice(1)]}
  function pair1(j){return e1>=j?[down(j),top(j,j,1)]:[[j],top(j,0,1)]}
  function assemble(j,maps,demand){
    const extras=lens.map((L,i)=>L-(maps[i].length-1));
    assert(extras.every(x=>x>=0&&x%2===0),'nonnegative even extras');
    let cs=maps.findIndex((p,i)=>p.at(-1)===j&&i<2);
    assert(cs>=0,'pair1 closed');
    let b=extras[cs]/2;
    assert(b<=j,'downward excursion fits');
    let excursion=down(j,j-b).concat(Array.from({length:b},(_,k)=>j-b+1+k));
    for(let f=j-b;f<j;f++){assert(demand[f]>0,'closed excursion demand');demand[f]--;}
    maps[cs]=excursion.concat(maps[cs].slice(1));extras[cs]=0;
    for(let i=0;i<4;i++){
      let rem=extras[i]/2;
      if(rem===0)continue;
      assert(maps[i].at(-1)===0,'remaining spare on endpoint arm');
      let alloc=Array(H).fill(0);
      for(let f=0;f<j&&rem;f++){let n=Math.min(rem,demand[f]);alloc[f]=n;demand[f]-=n;rem-=n}
      assert(rem===0,'endpoint demand fits');
      let old=maps[i],q=[old[0]];
      for(let k=1;k<old.length;k++){let u=old[k-1],v=old[k],f=Math.min(u,v);
        if(f<H)while(alloc[f]>0){q.push(v,u);alloc[f]--}q.push(v)}
      assert(alloc.every(x=>x===0),'all padding inserted');maps[i]=q;
    }
    assert(demand.every(x=>x===0),'all demand exhausted');return maps;
  }
  const h=e2/2;
  if(h%2===0){let j=h,p=pair1(j),D=Array(H).fill(0);for(let f=0;f<j;f++)D[f]=1;return [assemble(j,[...p,down(j),top(j,j,1)],D)]}
  const lo=h-1,hi=h+1;
  if(hi<=H){
    let out=[];
    for(let j of [lo,hi]){let k=lo+hi-j,D=Array(H).fill(0);
      if(j===lo){for(let f=0;f<lo;f++)D[f]=1;D[0]++}
      else for(let f=1;f<hi;f++)D[f]=1;
      out.push(assemble(j,[...pair1(j),down(j),top(j,k,1)],D))
    }return out;
  }
  assert(h===H&&H%2===1,'boundary');
  const Dlo=Array(H).fill(0),Dhi=Array(H).fill(0);
  for(let f=0;f<lo;f++)Dlo[f]=1;Dlo[0]++;
  for(let f=1;f<H;f++)Dhi[f]=1;
  let a=assemble(lo,[...pair1(lo),down(lo),[lo,H]],Dlo);
  let p=e1<=H+1?[top(H,H,2),down(H)]:[top(H,0,1),top(H,H,1)];
  let b=assemble(H,[...p,top(H,0,1),[H,lo]],Dhi);
  return [a,b];
}
function verify(m,e1,e2){
 const H=(m-1)/2,lens=[e1,m-e1,e2,m-e2],maps=cert(m,e1,e2),t=BigInt(maps.length),edges=Array(H+1).fill(0n),occ=Array(H+1).fill(0n),ch=Array(H+1).fill(0n);let count=0;
 function a(c,msg){if(!c)throw Error([msg,m,e1,e2].join(' '))}
 for(let ws of maps){let j=ws[0][0];occ[j]++;ch[j]+=2n;
  for(let i=0;i<4;i++){let w=ws[i];a(w.length===lens[i]+1&&w[0]===j,'length/hub');
   ch[w.at(-1)]--;
   for(let k=1;k<w.length;k++){let x=w[k-1],y=w[k];a(y>=0&&y<=H&&(Math.abs(x-y)===1||(x===H&&y===H)),'homomorphism');edges[Math.min(x,y)]++;occ[y]++;count++}
  }}
 for(let f=0;f<H;f++)a(edges[f]===4n*t,'nonloop load');a(edges[H]===2n*t,'loop load');
 for(let i=0;i<=H;i++){a(occ[i]<=4n*t,'occupancy');a(ch[i]>=(i===0?-4n*t:0n),'charge');let deg=i===0?edges[0]:i===H?edges[H-1]+2n*edges[H]:edges[i-1]+edges[i];a(2n*occ[i]===deg-ch[i],'Euler charge')}
 return count;
}
let profiles=0,walkEdges=0;
for(let m=3;m<=101;m+=2)for(let a=2;a<m;a+=2)for(let b=a;b<m;b+=2){walkEdges+=verify(m,a,b);profiles++}
let seed=314159265;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let k=0;k<512;k++){let m=103+2*rand(1024),a=2+2*rand((m-1)/2),b=2+2*rand((m-1)/2);walkEdges+=verify(m,Math.min(a,b),Math.max(a,b));profiles++}
console.log({profiles,walkEdges});