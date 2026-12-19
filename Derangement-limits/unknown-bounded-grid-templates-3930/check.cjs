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
function dfa(gen,MAX){
  const empty="_",alphabet=[...new Set(gen.flat())], states=new Map([[empty,[[]]]]);
  const dp=Array.from({length:MAX+1},()=>new Map());
  dp[0].set(empty,1);
  const ans=[];
  for(let n=0;n<=MAX;n++){
    let count=0;
    for(const [st,num] of dp[n]){
      const seqs=states.get(st);
      if(seqs.some(x=>!x.length))count+=num;
      for(const s of alphabet)if(n+s.length<=MAX){
        const next=seqs.flatMap(unfinished=>unfinished.length?[unfinished]:gen).filter(w=>w[0]===s).map(w=>w.slice(1));
        if(!next.length)continue;
        const key=name(next.map(x=>x.join(",")||empty));
        if(!states.has(key))states.set(key,next.filter((x,i)=>next.findIndex(y=>y.join(",")===x.join(","))===i));
        const tgt=dp[n+s.length];
        tgt.set(key,(tgt.get(key)||0)+num);
      }
    }
    ans.push(count);
  }
  return ans;
}
let raw=0,normal=0,good=0,distinct=0,automaton=0,insertions=0;
for(const [k,P,MAX] of [[2,["11","22","1212","1122","121","1221","12"],13],[2,["1122","122","12"],13],[3,["121","123123","2313","112233","231","122"],10],[3,["1212","2323","3131"],10],[2,[],12]]){
  const full=Array.from({length:k},(_,i)=>String(i+1)).concat(P), M=Math.max(...full.map(x=>x.length));
  const weights=dfa(full.map(x=>normalize(x,k)),MAX);
  let seen=Array.from({length:MAX+1},()=>new Map()), seenOut=Array.from({length:MAX+1},()=>new Set()), goodOut=Array.from({length:MAX+1},()=>new Map());
  function visit(rec,n){
    const v=rec.flatMap(p=>normalize(p,k)), key=v.join(",");
    const pi=picture(rec,k), out=pi.join(",");
    assert(picture(v,k).join(",")===out,"normalization preserves picture");
    if(!seen[n].has(key))seen[n].set(key,rec.slice());
    seenOut[n].add(out);
    raw++;
    const g=extract(pi,k,M);
    if(g){assert(g.join(",")===key,"exact unknown decode");goodOut[n].set(out,key);good++;}
    for(const p of full)if(n+p.length<=MAX){rec.push(p);visit(rec,n+p.length);rec.pop();}
  }
  visit([],0);
  for(let n=0;n<=MAX;n++){
    assert(seen[n].size===weights[n],"weighted automaton deduplicates");
    assert(goodOut[n].size<=seenOut[n].size&&seenOut[n].size<=seen[n].size,"sandwich");
    normal+=seen[n].size;distinct+=seenOut[n].size;automaton++;
    if(n<MAX)for(let j=1;j<=k;j++){
      const marked=String(j), destinations=new Set();
      for(const [key,original] of seen[n])if(!key.split(",").includes(marked)){
        for(let t=1;t<=original.length;t++){
          const x=original.slice(0,t).concat(marked,original.slice(t)).flatMap(p=>normalize(p,k)).join(",");
          assert(!destinations.has(x),"certified boundary insertion injective");
          assert(seen[n+1].has(x),"insertion stays in language");
          destinations.add(x);insertions++;
        }
      }
    }
  }
}
console.log({raw,normal,good,distinct,automaton,insertions});