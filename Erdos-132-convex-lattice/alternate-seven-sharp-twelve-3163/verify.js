"use strict";
// Exact 52-bit integer-interval certificate for the three alternate selections.
// Every scalar interval [a,b] denotes [a/H,b/H]; only indices and counts are Numbers.
function verify(report) {
  const H=1n<<52n, one=[H,H], zero=[0n,0n], origin=[zero,zero];
  const requireFact=(ok,why)=>{ if (!ok) throw Error(why); };
  const min=(...args)=>args.reduce((a,b)=>a<b?a:b);
  const max=(...args)=>args.reduce((a,b)=>a>b?a:b);
  const inc=(counts,key)=>{counts[key]=(counts[key]||0)+1;};
  const rat=(n,d=1n)=>[(n*H)/d,(n*H+d-1n)/d]; // nonnegative
  const add=([a,b],[c,d])=>[a+c,b+d];
  const sub=([a,b],[c,d])=>[a-d,b-c];
  const neg=([a,b])=>[-b,-a];
  const scale=(k,[a,b])=>[k*a,k*b]; // k a nonnegative integer
  const twice=x=>scale(2n,x);
  const halve=([a,b])=>[a>>1n,-((-b)>>1n)];
  function mul([a,b],[c,d]) {
    const t=[a*c,b*c,a*d,b*d];
    return [min(...t)>>52n,-((-max(...t))>>52n)];
  }
  function sq([a,b]) {
    return [a<=0n && b>=0n ? 0n : min(a*a,b*b)>>52n, -((-max(a*a,b*b))>>52n)];
  }
  function div(x,[a,b]) {
    requireFact(a>0n,"nonpositive denominator");
    return mul(x,[H*H/b,(H*H+a-1n)/a]);
  }
  function isqrt(n) {
    requireFact(n>=0n,"negative radicand");
    if (n<2n) return n;
    let x=1n<<BigInt((n.toString(2).length+1)>>1);
    for (;;) {
      const y=(x+n/x)>>1n;
      if (y>=x) {
        requireFact(x*x<=n && (x+1n)*(x+1n)>n,"sqrt");
        return x;
      }
      x=y;
    }
  }
  const sqrt=([a,b])=>[isqrt(max(0n,a)*H),isqrt(b*H)+1n];
  const overlap=([a,b],[c,d])=>a<=d && c<=b;
  const cmul=([x,y],[u,v])=>[sub(mul(x,u),mul(y,v)),add(mul(y,u),mul(x,v))];
  const dist=([x,y],[u,v])=>add(sq(sub(x,u)),sq(sub(y,v)));
  const resize=([x,y],r)=>[mul(x,r),mul(y,r)];
  const diff=([x,y],[u,v])=>[sub(x,u),sub(y,v)];
  const byUpper=(x,y)=>x[1]<y[1]?-1:x[1]>y[1]?1:0;
  const two=twice(one), four=twice(two);
  const cache=new Map();
  function angle([a,b]) {
    const key=a+":"+b;
    if (cache.has(key)) return cache.get(key);
    const u=H*H+a*a, v=H*H+b*b;
    const out=[[isqrt(H**4n/v),isqrt(H**4n/u)+1n],
               [isqrt(H*H*a*a/u),isqrt(H*H*b*b/v)+1n]];
    cache.set(key,out);
    return out;
  }
  const rows={
    seven:["X Z B","M J","Y","X2 Z2 G","M2 F","Y2 X3 unit"],
    nineA:["X Z","M","Y","B Z2 X2","J M2","Y2","G X3","F unit"],
    nineB:["Z","M","X Y","Z2","B M2","J X2 Y2","G","X3 unit F"]
  };
  function groups(E,row) {
    let edge=4n*E.d[1];
    for (const r of row) {
      const a=r.split(" ").map(k=>E[k]);
      if (a.some(([u])=>u<=edge)) return false;
      edge=max(...a.map(x=>x[1]));
    }
    return true;
  }
  function ranks(values,strict) {
    const names=Object.keys(values), E={}, lo={}, edges=[];
    for (const name of names) {
      const [a,b]=values[name], l=max(0n,a), u=min(values.unit[1],b);
      if (l>u || u<=0n) return "range";
      E[name]=[l,u]; lo[name]=1;
    }
    for (const [x,y] of strict)
      if (E[x][0]>=E[y][1]) return "strict";
    names.sort((x,y)=>byUpper(E[x],E[y]));
    for (const y of names) for (const x of names) {
      let v=E[x][1], w=0;
      if (v>=E[y][0]) break;
      while (v<E[y][0]) {v*=4n; w++;}
      edges.push([x,y,w]);
    }
    for (const [x,y] of strict) edges.push([x,y,1]);
    for (let i=0;i<12;i++) {
      let changed=false;
      for (const [x,y,w] of edges) if (lo[x]+w>lo[y]) {
        lo[y]=lo[x]+w;
        if (lo[y]>10) return "rank";
        changed=true;
      }
      if (!changed) break;
    }
    return null;
  }
  function classify([T,A,K]) {
    const t=angle(T), s=angle(A), phi=cmul(t,s), full=cmul(phi,phi);
    if (!overlap(full[0],[t[1][0],H]) || !overlap(full[1],[0n,H])) return "angle";
    const x=twice(t[1]), y=twice(s[1]), X=sq(x), Y=sq(y);
    const p=twice(phi[0]), k=sq(p), km=sub(k,one);
    const X2=mul(k,X), Y2=mul(k,Y), X3=mul(sq(km),X);
    const ta=mul(T,A);
    const loss=div(scale(8n,mul(ta,sub(one,ta))),mul(add(one,sq(T)),add(one,sq(A))));
    K=[K[0],min(K[1],loss[1],H-X3[0],H-X2[0],H-Y2[0])];
    if (K[0]>K[1]) return "scale";
    const unit=sub(one,K), h=sqrt(sub(unit,sq(t[1]))), delta=div(K,add(t[0],h));
    const d=sq(delta), z=sub(y,twice(mul(delta,phi[1]))), Z=sq(z), Z2=mul(k,Z);
    const yz=mul(y,z), M=add(d,yz), M2=add(d,mul(k,yz));
    const F=sub(one,loss), J=sub(one,mul(loss,km)), select=mul(mul(x,z),p);
    const G=sub(unit,select), B=sub(unit,mul(select,km));
    const E={unit,X,Y,Z,d,X2,Y2,Z2,X3,M,M2,F,J,G,B};
    const strict=["X X2","X2 X3","X2 unit","Z M","M Y","Z2 M2","M2 Y2","Y Y2",
                  "Z Z2","M M2","d M","J F","B G","G F"].map(v=>v.split(" "));
    if (T[1]<A[0]) strict.push(["X","Y"],["X2","Y2"]);
    if (A[1]<T[0]) strict.push(["Y","X"],["Y2","X2"]);
    const reject=ranks(E,strict);
    if (reject) return reject;
    if (100n*p[0]>179n*H && 100n*p[1]<182n*H && groups(E,rows.seven)) return "seven";
    if (100n*p[0]>187n*H && 100n*p[1]<189n*H) {
      if (groups(E,rows.nineA)) return "nineA";
      if (groups(E,rows.nineB)) return "nineB";
    }
    return null;
  }
  function chart() {
    const t=[0n,378n*H/1000n], k=[H/400n,3n*H/10n+1n];
    const stack=[[[t,t,k],0]], cnt={};
    let nodes=0, depth=0;
    while (stack.length) {
      const [box,d]=stack.pop();
      nodes++; depth=Math.max(d,depth);
      const why=classify(box);
      if (why) {inc(cnt,why); continue;}
      const widths=box.map(([a,b])=>b-a), j=widths.indexOf(max(...widths));
      const [a,b]=box[j], m=(a+b)>>1n;
      requireFact(d<60 && m>a && nodes<=200000,"unresolved box");
      for (const side of [[a,m],[m,b]]) {
        const child=box.slice(); child[j]=side; stack.push([child,d+1]);
      }
    }
    requireFact(nodes===2*Object.values(cnt).reduce((u,v)=>u+v,0)-1,"ledger");
    report("chart nodes "+nodes+" depth "+depth+" unresolved 0 "+JSON.stringify(cnt));
  }
  function polygon(n) {
    const f=n===7 ? x=>x**3n-H*x*x-2n*H*H*x+H**3n : x=>x**3n-3n*H*H*x-H**3n;
    const j=n===7 ? 179n : 187n;
    let a=j*H/100n,b=(j+3n)*H/100n;
    requireFact(f(a)<0n && f(b)>0n,"cubic");
    while (b-a>1n) {
      const m=(a+b)>>1n;
      if (f(m)<0n) a=m; else b=m;
    }
    const p=[a,b], c=halve(sub(sq(p),two)), root=[c,sqrt(sub(one,sq(c)))];
    const A=[[one,zero]];
    for (let j=1;j<n;j++) A.push(cmul(A[j-1],root));
    return [p,A];
  }
  // Linear reconstruction from three unit-circle anchors and assigned squares.
  function anchors(P,Q,R) {
    const [u,v]=diff(Q,P), [h,k]=diff(R,P), den=twice(sub(mul(u,k),mul(v,h)));
    const cp=[div(k,den),div(neg(h),den)], cq=[div(neg(v),den),div(u,den)];
    return (r,s,t)=>{
      const [a,b]=resize(cp,sub(r,s)), [c,d]=resize(cq,sub(r,t));
      return [add(a,c),add(b,d)];
    };
  }
  function fresh(labels,observations) {
    let count=0, end=-1n;
    for (const x of observations.slice().sort(byUpper)) {
      if (x[0]>end && labels.every(y=>!overlap(x,y))) {
        end=x[1]; count++;
      }
    }
    return count;
  }
  function seven() {
    const [p,A]=polygon(7), a=sub(four,sq(p)), b=mul(a,sq(p)), c=add(two,p);
    const counts={triple:0,axis:0,inner:0};
    for (let j=1108n;j<1247n;j+=5n) {
      const L=[rat(j,1000n)[0],rat(min(j+5n,1247n),1000n)[1]];
      const d=sq(sub(L,one)), r=sq(L), D=add(d,mul(L,c)), floor=d[0]/4n;
      const old=[d,a,add(d,mul(L,a)),mul(r,a),b,add(d,mul(L,b)),mul(r,b),c,D];
      const outside=v=>v[0]>D[1] || v[1]<floor;
      function inspect(P) {
        const observed=A.map(Q=>dist(P,Q));
        if (observed.some(outside) || fresh(old,observed)>2) return;
        counts.inner++;
        const outer=A.map(Q=>dist(P,resize(Q,L)));
        for (let i=0;i<7;i++) {
          const all=observed.concat([4,5,6].map(k=>outer[(i+k)%7]));
          if (all.some(outside) || fresh(old,all)>2) continue;
          throw Error("unresolved heptagonal extension");
        }
      }
      const solve=anchors(A[0],A[1],A[2]);
      for (const r of old) for (const s of old) for (const t of old) {
        // Labels are array entries; identity here compares indices, not overlaps.
        if (r===s || r===t || s===t) continue;
        const Q=solve(r,s,t);
        if (!overlap(dist(Q,A[0]),r)) continue;
        counts.triple++; inspect(Q);
      }
      for (let i=0;i<4;i++) for (let j=i+1;j<4;j++) {
        const den=twice(sub(A[i][0],A[j][0]));
        for (const g of old) for (const h of old) if (g!==h) {
          const Q=[div(sub(h,g),den),zero];
          if (!overlap(dist(Q,A[i]),g)) continue;
          counts.axis++; inspect(Q);
        }
      }
    }
    report("heptagon 28 bins: no possible extra except the center "+JSON.stringify(counts));
  }
  function nine(kind) {
    const [p,A]=polygon(9), a=sub(four,sq(p)), b=mul(a,sq(p));
    const l=kind==="A" ? halve(sub(sqrt(add(rat(5n),scale(4n,p))),one)) : one;
    const e=kind==="A" ? one : halve(sub(sqrt(add(sq(p),rat(8n))),p));
    const d=sq(sub(l,e)), r=sq(l), z=sq(e), m=mul(l,e);
    const D=add(add(one,r),mul(p,l));
    const regular=A.slice(0,4).concat(A.slice(5,8));
    const core=A.slice(0,4).concat(A.slice(5,8).map(P=>resize(P,l)),A.slice(5,8).map(P=>resize(P,e)));
    const old=[d,mul(a,z),add(d,mul(a,m)),mul(a,r),mul(b,z),add(d,mul(b,m)),mul(b,r),
               add(add(one,z),e),add(add(one,z),mul(p,e)),D];
    for (let i=1;i<old.length;i++) requireFact(old[i-1][1]<old[i][0],"order");
    for (let i=0;i<core.length;i++) for (let j=0;j<i;j++)
      requireFact(old.filter(v=>overlap(v,dist(core[i],core[j]))).length===1,"core check");
    const gap=[old[1][0]/4n,4n*d[1]];
    requireFact(d[1]<gap[0] && gap[0]<=gap[1] && gap[1]<old[1][0],"rank gap");
    const saved=[]; let hits=0;
    function inspect(Q) {
      const obs=core.map(P=>dist(P,Q));
      if (obs.some(v=>v[1]<d[0] || v[0]>D[1]) || fresh(old,obs)>1) return;
      if (obs.some(v=>!overlap(gap,v) && old.every(r=>!overlap(r,v)))) return;
      requireFact(obs.every(v=>!overlap(v,gap)),"gap to core");
      saved.push(Q);
    }
    inspect(origin);
    for (let i=0;i<5;i++) for (let j=i+1;j<5;j++) for (let k=j+1;k<5;k++) {
      const solve=anchors(regular[i],regular[j],regular[k]);
      for (const r of old) for (const s of old) for (const t of old) {
        const Q=solve(r,s,t);
        if (!overlap(dist(Q,regular[i]),r)) continue;
        hits++; inspect(Q);
      }
    }
    // Include a box paired with itself, with independent endpoint differences.
    for (const P of saved) for (const Q of saved)
      requireFact(!overlap(dist(P,Q),gap),"gap between extras");
    report("nonagon "+kind+": gap unrealizable; hits "+hits+" boxes "+saved.length);
  }
  chart();
  seven();
  nine("A");
  nine("B");
}
verify(line=>console.log(line));
