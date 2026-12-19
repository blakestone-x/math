"use strict";
const assert=(b,m)=>{if(!b)throw Error(m);};
function merge(intervals){
  intervals=intervals.slice().sort((a,b)=>a[0]-b[0]);
  const out=[];
  for(const [l,h] of intervals){
    if(out.length&&l<=out.at(-1)[1])out.at(-1)[1]=Math.max(out.at(-1)[1],h);
    else out.push([l,h]);
  }
  return out;
}
function scalars(labels,iv){
  const tokens=[];
  for(let j=0,z=0;j<labels.length;){
    const next=iv[z];
    if(next&&next[0]===j){tokens.push(labels.slice(j,next[1]+1).join(""));j=next[1]+1;z++;}
    else tokens.push(String(labels[j++]));
  }
  return tokens;
}
function normalize(p,k){
  const iv=[];
  for(let j=1;j<=k;j++){
    let a=p.indexOf(String(j)),b=p.lastIndexOf(String(j));
    if(a!==b)iv.push([a,b]);
  }
  return scalars(p.split(""),merge(iv));
}
function picture(record,k){
  const stage=Array.from({length:k},()=>[]);
  let base=0;
  for(const p of record){
    for(let i=p.length-1;i>=0;i--)stage[Number(p[i])-1].push(base+i);
    base+=p.length;
  }
  return stage.flat();
}
function extract(pi,k,M){
  const cuts=[0];
  for(let i=1;i<pi.length;i++)if(pi[i-1]-pi[i]>M)cuts.push(i);
  if(cuts.length!==k)return null;
  cuts.push(pi.length);
  const labels=Array(pi.length),iv=[];
  for(let j=0;j<k;j++){
    for(let i=cuts[j];i<cuts[j+1];i++)labels[pi[i]]=j+1;
    for(let i=cuts[j];i+1<cuts[j+1];){
      let l=i;
      while(i+1<cuts[j+1]&&pi[i]>pi[i+1])i++;
      if(i>l)iv.push([pi[i],pi[l]]);
      i++;
    }
  }
  return scalars(labels,merge(iv));
}
const name=(ws)=>[...new Set(ws)].sort().join("|");

function aut(gen,k){
 const empty="_",alph=[...new Set(gen.flat())], slots=[[[]]], ids=new Map([[empty,0]]), edges=[];
 for(let i=0;i<slots.length;i++){
  edges.push(new Map());
  for(const s of alph){
   const q=slots[i].flatMap(w=>w.length?[w]:gen).filter(w=>w[0]===s).map(w=>w.slice(1));
   if(!q.length)continue;
   const key=name(q.map(w=>w.join(",")||empty));
   if(!ids.has(key)){ids.set(key,slots.length);slots.push(q.filter((x,v)=>q.findIndex(y=>x.join(",")===y.join(","))===v));}
   edges[i].set(s,ids.get(key));
  }
 }
 const end=slots.map(ss=>ss.some(q=>!q.length)), unit=edges.map(()=>[]);
 for(let i=0;i<edges.length;i++)for(const [s,t] of edges[i]){
  let src=i;for(let j=0;j<s.length;j++){
   const dst=j===s.length-1?t:unit.length;
   if(j<s.length-1){unit.push([]);end.push(false);}
   unit[src].push([dst,Number(s[j])-1]);src=dst;
  }
 }
 return {edges,end,unit};
}
let exact=0,geom=0,restarts=0,states=0,records=0,inversions=0; 
for(const [k,P,N] of [[2,["11","22","1212","1122","121","1221","12"],8],[2,["1122","122","12"],9],[3,["121","123123","2313","112233","231","122"],8],[3,["1212","2323","3131"],8],[2,[],9]]){
 const full=Array.from({length:k},(_,i)=>String(i+1)).concat(P),M=Math.max(...full.map(x=>x.length));
 const a=aut(full.map(x=>normalize(x,k)),k), {unit,edges,end}=a;
 states+=unit.length;
 const follow=(x,s)=>{for(const c of s){x=edges[x]?.get(c);if(x===undefined)return x;}return x;},w="1".repeat(2*M),d=follow(0,w);
 assert(end[d],"accepting reset");
 for(let i=0;i<edges.length;i++){const y=follow(i,w);assert(y===undefined||y===d,"partial reset");restarts++;}
 for(let j=1;j<=k;j++){assert(follow(d,String(j)+w)===d,"contrast cycle");restarts++;}
 const seen=Array.from({length:N+1},()=>new Map());
 function raw(r,n){
  const words=r.flatMap(p=>normalize(p,k)), csv=words.join(",");
  if(!seen[n].has(csv))seen[n].set(csv,words);
  for(const p of full)if(n+p.length<=N){r.push(p);raw(r,n+p.length);r.pop();}
 }
 raw([],0);
 const mk=()=>Array.from({length:k},()=>0n);
 const total=Array.from({length:N+1},()=>Array(unit.length).fill(0n));
 for(let i=0;i<unit.length;i++)total[0][i]=end[i]?1n:0n;
 for(let n=1;n<=N;n++)for(let i=0;i<unit.length;i++)for(const [v] of unit[i])total[n][i]+=total[n-1][v];
 for(let n=0;n<=N;n++){
  const counts=Array.from({length:n+1},mk), pairs=Array.from({length:n+1},()=>Array.from({length:k},mk));
  for(const r of seen[n].values()){
   records++;
   const v=r.join(""),pi=picture(r,k),pref=mk(),fullpref=mk();
   for(const c of v)fullpref[Number(c)-1]++;
   let across=0;
   for(let h=0;h<n;h++)for(let l=h+1;l<n;l++)if(pi[h]>pi[l]&&v[pi[h]]!==v[pi[l]])across++;
   let cdfCross=0n;
   for(let i=0;i<n;i++){
    const j=Number(v[i])-1;
    for(let l=j+1;l<k;l++)cdfCross+=pref[l];
    const pos=fullpref.slice(0,j).reduce((a,b)=>a+b,0n)+pref[j];
    assert(Math.abs(pi.indexOf(i)-Number(pos))<=M,"rank profile error");geom++;
    pref[j]++;
    for(let x=0;x<k;x++){counts[i+1][x]+=pref[x];for(let y=0;y<k;y++)pairs[i+1][x][y]+=pref[x]*pref[y];}
   }
   assert(cdfCross===BigInt(across),"exact CDF cross inversion identity");inversions++;
  }
  let dp=Array(unit.length).fill(null);dp[0]={c:1n,m:mk(),Q:Array.from({length:k},mk)};
  for(let l=0;l<=n;l++){
   let c=0n, m=mk(),Q=Array.from({length:k},mk);
   for(let h=0;h<dp.length;h++)if(dp[h]){
    const g=dp[h],w=total[n-l][h];
    c+=g.c*w;for(let x=0;x<k;x++){m[x]+=g.m[x]*w;for(let y=0;y<k;y++)Q[x][y]+=g.Q[x][y]*w;}
   }
   assert(c===BigInt(seen[n].size),"exact prefix weighting");exact++;
   for(let x=0;x<k;x++){assert(m[x]===counts[l][x],"prefix reward first moment");exact++;
    for(let y=0;y<k;y++){assert(Q[x][y]===pairs[l][x][y],"prefix reward second moment");exact++;}}
   if(l===n)break;
   let next=Array(unit.length).fill(null);
   for(let i=0;i<dp.length;i++)if(dp[i])for(const [h,j] of unit[i]){
    const src=dp[i],dst=(next[h]??={c:0n,m:mk(),Q:Array.from({length:k},mk)});
    dst.c+=src.c;
    for(let x=0;x<k;x++){
     dst.m[x]+=src.m[x]+(x===j?src.c:0n);
     for(let y=0;y<k;y++)dst.Q[x][y]+=src.Q[x][y]+(x===j?src.m[y]:0n)+(y===j?src.m[x]:0n)+((x===j&&y===j)?src.c:0n);
    }
   }
   dp=next;
  }
 }
}
console.log({states,restarts,records,geom,exact,inversions});