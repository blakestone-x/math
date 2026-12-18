// Node >=18. Deterministic sampled 3-per-cell original griddings;
// for each, exhaustive alternatives including all possible empty cells.
function* comp(n,k,prefix=[]){if(k===1){yield [...prefix,n];return;}
for(let i=0;i<=n;i++)yield*comp(n-i,k-1,[...prefix,i]);}
function shuffle(v){let s=[...v];for(let i=s.length-1;i>0;i--){
 seed=(Math.imul(seed,1664525)+1013904223)>>>0;
 const j=seed%(i+1);[s[i],s[j]]=[s[j],s[i]];}return s;}
let seed=884293;
const ends=counts=>counts.map((_,i)=>counts.slice(0,i+1).reduce((s,v)=>s+v,0));
function test(r,s,N){const a=3,b=3*r,h=a+b,n=h+3*s,bx=ends(Array(r).fill(3)),cy=ends(Array(s).fill(3)).map(v=>v+h);
const colCuts=[...comp(n,r+1)].map(a=>ends(a).slice(0,-1)),rowCuts=[...comp(n,s+1)].map(a=>ends(a).slice(0,-1));
let tested=0,valid=0;
for(let trial=0;trial<N;trial++){
 const X=shuffle(Array.from({length:r+1},(_,i)=>[i,i,i]).flat()),Y=shuffle(Array.from({length:s+1},(_,i)=>[i,i,i]).flat());
 const XP=Array.from({length:r+1},()=>[]),YP=Array.from({length:s+1},()=>[]);
 X.forEach((t,i)=>XP[t].push(i));Y.forEach((t,i)=>YP[t].push(i));let P=Array(n);
 if(!XP.slice(1,-1).every((z,j)=>z[0]<XP[j+2].at(-1))
    ||!YP.slice(1,-1).every((z,j)=>z[0]<YP[j+2].at(-1)))continue;
 for(let i=1;i<=r;i++)XP[i].forEach((y,j)=>P[bx[i-1]-1-j]=y);
 XP[0].forEach((y,j)=>P[b+YP[0][j]]=y);
 for(let i=1;i<=s;i++)YP[i].forEach((x,j)=>P[b+x]=cy[i-1]-1-j);
 for(const u of colCuts)for(const v of rowCuts){
  const cells=new Map();let works=true;
  for(let x=0;x<n;x++){
   const y=P[x]; let i=0,j=0;while(i<r&&x>=u[i])i++;while(j<s&&y>=v[j])j++;
   if(i<r&&j>0){works=false;break;}
   const k=j*(r+1)+i, prev=cells.get(k);
   if(prev!==undefined&&((i===r&&j===0)?prev>y:prev<y)){works=false;break;}
   cells.set(k,y);
  }
  if(!works)continue;
  valid++;
  if(u.slice(0,-1).some((x,i)=>x!==bx[i])||v.slice(1).some((y,i)=>y!==cy[i])
    ||Math.abs(u.at(-1)-b)>1||Math.abs(v[0]-h)>1)throw Error("nonlocal gridding: "+JSON.stringify({r,s,P,u,v}));
 }
 tested++;
}
if(!tested||valid<tested)throw Error("missing test coverage");
return {r,s,n,tested,valid,candidates:tested*colCuts.length*rowCuts.length};
}
console.log(JSON.stringify([test(2,1,80),test(1,2,80),test(2,2,40)]));
