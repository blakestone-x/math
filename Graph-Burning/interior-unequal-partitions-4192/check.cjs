'use strict';
const assert = require('node:assert/strict');
const gcd=(x,y)=>{x=x<0n?-x:x;y=y<0n?-y:y;while(y)[x,y]=[y,x%y];return x;};
const F=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);assert(b!==0n);if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return [a/g,b/g];};
const zero=F(0), one=F(1);
const add=(x,y)=>F(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]);
const div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);
const neg=x=>[-x[0],x[1]];
const sub=(x,y)=>add(x,neg(y));
const less=(x,y)=>x[0]*y[1]<y[0]*x[1];
const sum=x=>x.reduce((a,b)=>a+b,0);
const permutations=x=>x.length===0?[[]]:x.flatMap(a=>permutations(x.filter(b=>b!==a)).map(p=>[a,...p]));

function nullvec(A, k) {
  const m=A.length;let r=0;const piv=[];
  for(let c=0;c<k&&r<m;c++){
    const p=A.findIndex((z,i)=>i>=r&&z[c][0]!==0n);if(p<0)continue;
    [A[r],A[p]]=[A[p],A[r]];
    const scale=A[r][c];A[r]=A[r].map(x=>div(x,scale));
    for(let i=0;i<m;i++)if(i!==r&&A[i][c][0]!==0n){
      const fac=A[i][c];A[i]=A[i].map((x,j)=>sub(x,mul(fac,A[r][j])));
    }
    piv.push(c);r++;
  }
  const free=Array.from({length:k},(_,c)=>c).find(c=>!piv.includes(c));
  assert.notEqual(free,undefined);const z=Array(k).fill(zero);z[free]=one;
  piv.forEach((c,i)=>z[c]=neg(A[i][free]));return z;
}

function greedy(a,q,p){
  const s=Array(q.length).fill(0), colors=[];let r=0;
  for(const c of p){for(let j=0;j<q[c];j++){s[c]+=a[r++];colors.push(c);}}
  return {s,colors};
}
function mix(x,t) {
  if(t.length===2){
    const w=F(t[0]-x[0].s[0],x[1].s[0]-x[0].s[0]);
    assert(!less(w,zero)&&!less(one,w));
    return [[x[0],sub(one,w)],[x[1],w]];
  }
  const cross=(a,b)=>BigInt(a[0])*BigInt(b[1])-BigInt(a[1])*BigInt(b[0]);
  const diff=(a,b)=>[a[0]-b[0],a[1]-b[1]];
  for(let i=0;i<x.length;i++)for(let j=i+1;j<x.length;j++)for(let k=j+1;k<x.length;k++){
    const p=x[i].s, u=diff(x[j].s,p),v=diff(x[k].s,p),w=diff(t,p);
    const D=cross(u,v);if(D===0n)continue;
    const b=F(cross(w,v),D),c=F(cross(u,w),D),a=sub(sub(one,b),c);
    if([a,b,c].every(z=>!less(z,zero)))return [[x[i],a],[x[j],b],[x[k],c]];
  }
  throw Error('target not in greedy sum hull');
}
function verify(a,X,q,s){
  const d=q.length;const count=Array(d).fill(zero),weight=Array(d).fill(zero);
  X.forEach((row,i)=>{
    assert.deepEqual(row.reduce(add,zero),one);
    row.forEach((x,c)=>{assert(!less(x,zero));count[c]=add(count[c],x);weight[c]=add(weight[c],mul(x,F(a[i])));});
  });
  assert.deepEqual(count,q.map(x=>F(x)));
  assert.deepEqual(weight,s.map(x=>F(x)));
}
function run(n,d,holes){
  const A=Array.from({length:n},(_,j)=>j+1).filter(a=>!holes.includes(a));
  const m=A.length, q=Array.from({length:d},(_,i)=>Math.floor(m/d)+11*(i-1));
  q[d-1]+=m-sum(q);
  const s=q.map((c,i)=>Math.floor(c*sum(A)/m)+271*(i+1));s[d-1]+=sum(A)-sum(s);
  assert.equal(new Set(s).size,d);
  const B=8*(d-1),J=Math.floor(Math.log2(n/2)),K=2**J,R=4*(d-1)*(B+J);
  assert(4*(R+holes.length)<n);
  const margins=(a,q,s,slack)=>{
    for(let mask=1;mask<(1<<d)-1;mask++){
      const Q=sum(q.filter((x,c)=>(mask>>c)&1)),S=sum(s.filter((x,c)=>(mask>>c)&1));
      assert(S>=sum(a.slice(0,Q))+slack);
    }
  };
  margins(A,q,s,R*n);
  const used=new Set(holes), reserve=[], Q=q.slice(),S=s.slice();
  for(let i=0;i<d-1;i++)for(const sign of [1,-1])
    for(const gap of [...Array.from({length:J},(_,i)=>2**i),...Array(B).fill(K)]){
      let a=1;
      while(used.has(a)||used.has(a+gap))a++;
      const b=a+gap;assert(b<=n);used.add(a);used.add(b);
      const x=sign===1?a:b, y=sign===1?b:a;
      reserve.push({i,sign,gap,x,y});
      Q[i]--;Q[d-1]--;S[i]-=x;S[d-1]-=y;
    }
  assert.equal(reserve.length*2,R);assert(Q.every(x=>x>=0));
  const a=A.filter(a=>!used.has(a));margins(a,Q,S,0);
  const vertices=permutations([...Q.keys()]).map(p=>greedy(a,Q,p)), parts=mix(vertices,S);
  const X=a.map((_,i)=>{
    const row=Array(d).fill(zero);
    for(const [p,z] of parts)row[p.colors[i]]=add(row[p.colors[i]],z);
    return row;
  });
  verify(a,X,Q,S);
  let pivots=0;
  for(;;){
    const L=[];
    for(let i=0;i<a.length&&L.length<2*d-1;i++){
      const pos=X[i].map((x,c)=>[x,c]).filter(([x])=>x[0]>0n).map(([,c])=>c);
      for(let j=1;j<pos.length&&L.length<2*d-1;j++)L.push({i,c:pos[j],b:pos[0]});
    }
    const k=L.length;if(k<2*d-1)break;
    const A=Array.from({length:2*(d-1)},(_,r)=>L.map(({i,c,b})=>{
      const p=r%(d-1);return F(((c===p?1:0)-(b===p?1:0))*(r<d-1?1:a[i]));
    }));
    const z=nullvec(A,k), delta=new Map();
    for(let j=0;j<k;j++){
      const {i,c,b}=L[j];
      for(const [col,f] of [[c,z[j]],[b,neg(z[j])]]){
        const id=i*d+col;delta.set(id,add(delta.get(id)||zero,f));
      }
    }
    let step;
    for(const [id,z] of delta) if(z[0]<0n){
      const cap=div(X[Math.floor(id/d)][id%d],neg(z));if(!step||less(cap,step))step=cap;
    }
    assert(step&&step[0]>0n);
    for(const [id,z] of delta){
      const i=Math.floor(id/d),c=id%d;X[i][c]=add(X[i][c],mul(step,z));
      assert(!less(X[i][c],zero));
    }
    pivots++;
  }
  assert(pivots>0);verify(a,X,Q,S);
  const groups=Array.from({length:d},()=>[]), fractional=[];
  X.forEach((row,i)=>{
    const c=row.findIndex(x=>x[0]===x[1]);
    if(c===-1)fractional.push(a[i]);else groups[c].push(a[i]);
  });
  assert(fractional.length<=2*d-2);
  for(let c=0;c<d;c++)while(groups[c].length<Q[c]){
    assert(fractional.length);groups[c].push(fractional.pop());
  }
  assert.equal(fractional.length,0);
  let swaps=0;
  for(let i=0;i<d-1;i++){
    let error=S[i]-sum(groups[i]);assert(Math.abs(error)<=(2*d-2)*n);
    const sign=error>=0?1:-1;
    let diff=Math.abs(error);
    for(const p of reserve.filter(p=>p.i===i).reverse()){
      const flip=p.sign===sign&&diff>=p.gap;
      if(flip){diff-=p.gap;swaps++;}
      groups[i].push(flip?p.y:p.x);
      groups[d-1].push(flip?p.x:p.y);
    }
    assert.equal(diff,0);
  }
  assert.deepEqual(groups.map(g=>g.length),q);
  assert.deepEqual(groups.map(sum),s);
  assert.deepEqual(groups.flat().sort((a,b)=>a-b),A);
  return {n,d,holes:holes.length,pivots,swaps};
}
const results=[run(768,2,[2,7,382]),run(2304,3,[3,6,9,462,1171]),run(2475,3,[11,2474])];
assert(results.filter(r=>r.swaps>0).length>=2);
console.log(JSON.stringify(results));

let thresholdChecks=0, indexPools=0;
for(let n=1;n<=10;n++) for(let mask=0;mask<(1<<n);mask++){
  const w=[...Array(n)].map((_,i)=>i+1);
  const z=w.filter(i=>(mask>>(i-1))&1);
  const A=w.filter(i=>!((mask>>(i-1))&1));
  for(let q=0;q<=A.length;q++){
    let found=0;
    for(let r=0;r<=z.length;r++){
      const u=q+r;
      if((r===0?0:z[r-1])<=u&&u<(r===z.length?n+1:z[r])){
        assert.equal(u*(u+1)/2-sum(z.slice(0,r)),sum(A.slice(0,q)));
        found++; thresholdChecks++;
      }
    }
    assert(found>0);
  }
  indexPools++;
}
console.log({thresholdChecks,indexPools});
