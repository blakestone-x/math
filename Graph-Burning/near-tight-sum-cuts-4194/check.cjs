'use strict';
const assert=require('node:assert/strict');
const sum=a=>a.reduce((u,v)=>u+v,0);
let state=215227;
function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n;}
function rankBoundary(A,q,D) {
  const base=sum(A.slice(0,q)), out=[];
  // desc is the list of positive offsets in decreasing order.
  function visit(desc,remain,cap) {
    const e=Array(q-desc.length).fill(0).concat(desc.slice().reverse());
    const chosen=e.map((v,j)=>A[j+v]);
    if(sum(chosen)-base===D)out.push(chosen.join(','));
    if(desc.length<q)for(let i=1;i<=Math.min(remain,cap,A.length-q);i++)
      visit([...desc,i],remain-i,i);
  }
  visit([],D,D);
  return out.sort();
}
function subsets(A,q) {
  const out=[];
  function visit(i,cur){if(cur.length===q){out.push(cur);return;}
    for(;i<=A.length-(q-cur.length);i++)visit(i+1,[...cur,A[i]]);}
  visit(0,[]);return out;
}
function runs(A) {
  const r=[];for(const x of A){
    if(r.length&&r.at(-1)[1]+1===x)r.at(-1)[1]=x;
    else r.push([x,x]);
  }return r;
}
function sumsFromRuns(A,q) {
  const R=runs(A),possible=new Set();
  // For replay only: enumerate all run counts and the represented sums.
  // The theorem uses convex integer optimization, not this enumeration.
  function go(j,left,lo,hi){
    if(j===R.length){if(left===0)for(let z=lo;z<=hi;z++)possible.add(z);return;}
    const [a,b]=R[j],L=b-a+1;
    for(let z=0;z<=Math.min(L,left);z++)go(j+1,left-z,
       lo+z*a+z*(z-1)/2,hi+z*b-z*(z-1)/2);
  }
  go(0,q,0,0);return possible;
}
function tightThree(A,q,s) {
  const D=s[0]-sum(A.slice(0,q[0]));
  if(D<0||D>8)return null;
  return rankBoundary(A,q[0],D).some(w=>{
    const X=new Set(w.split(',').filter(Boolean).map(Number));
    return sumsFromRuns(A.filter(x=>!X.has(x)),q[1]).has(s[1]);
  });
}
let pools=0,boundaries=0,binary=0,ternary=0,obstructions=0,maxCross=0;
for(let t=0;t<768;t++){
  const n=3+rnd(11),A=Array.from({length:n},(_,i)=>i+1).filter(()=>rnd(7)!==0);
  if(A.length===0)continue;pools++;
  for(let q=0;q<=A.length;q++){
    const all=subsets(A,q),base=sum(A.slice(0,q)),pre=new Set(A.slice(0,q)),brute=new Set(all.map(sum));
    assert.deepEqual([...sumsFromRuns(A,q)].sort((a,b)=>a-b),[...brute].sort((a,b)=>a-b));binary++;
    for(let D=0;D<=8;D++){
      const actual=rankBoundary(A,q,D),expected=all.filter(S=>sum(S)===base+D).map(S=>S.join(',')).sort();
      assert.deepEqual(actual,expected);boundaries++;
      for(const S of actual){
        const r=S.split(',').filter(Boolean).map(Number).filter(x=>!pre.has(x)).length;
        assert(r*r<=D);maxCross=Math.max(maxCross,r);
      }
    }
  }
  if(A.length<3)continue;
  const k=1+rnd(A.length-2),l=1+rnd(A.length-k-1),q=[k,l,A.length-k-l],T=sum(A);
  const a=sum(A.slice(0,k))+rnd(9),b=sum(A.slice(0,l))+rnd(T+1),s=[a,b,T-a-b];
  const exact=subsets(A,k).filter(S=>sum(S)===a).some(S=>{
    const set=new Set(S);return subsets(A.filter(x=>!set.has(x)),l).some(Z=>sum(Z)===b);
  });
  assert.equal(tightThree(A,q,s),exact);ternary++;
}
for(let M=1;M<=400;M++){
  const A=Array.from({length:M+5},(_,i)=>i+1).filter(x=>x!==M+3);
  const q=[M,2,2],s=[M*(M+1)/2+1,2*M+3,2*M+8];
  for(let mask=1;mask<7;mask++){
    let C=0,T=0;for(let i=0;i<3;i++)if(mask>>i&1){C+=q[i];T+=s[i];}
    assert(T>=sum(A.slice(0,C)));
  }
  assert.equal(tightThree(A,q,s),false);obstructions++;
}
console.log({pools,boundaries,binary,ternary,obstructions,maxCross});
