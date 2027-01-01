(()=>{
// Exact reference implementation for the diameter <=5 orientation threshold DP.
// Diagnostic: every single/double-root star-of-stars representation through n=11,
// plus deterministic random larger patterns. Brute all edge orientations independently.
function input(parts) {
  const h=parts.length, branches=[],edges=[],n0=h;
  let n=n0;
  if(h===2)edges.push([0,1]);
  for(let i=0;i<h;i++)for(const d of parts[i]){
    const v=n++, ls=[];
    edges.push([i,v]);
    for(let j=1;j<d;j++){ls.push(n);edges.push([v,n++]);}
    branches.push({i,d,v,ls});
  }
  return {h,n,edges,branches,counts:parts.map(a=>a.length)};
}
function solve(G){
  const {h,n,branches,counts}=G,D=Math.max(1,...branches.map(b=>b.d),...counts.map(c=>c+(h===2?1:0))),L=branches.reduce((s,b)=>s+b.d-1,0);
  const groups=Array.from({length:D+1},()=>[]);
  branches.forEach((b,j)=>groups[b.d].push({...b,j}));
  let best=-Infinity, bestTrace=null;
  // e_i is signed contribution of the central edge; h=1 dummy second root.
  for(const e1 of h===2?[-1,1]:[0]){
    const e2=h===2?-e1:0;
    for(let w1=e1-counts[0];w1<=e1+counts[0];w1+=2)
    for(let w2=e2-(counts[1]||0);w2<=e2+(counts[1]||0);w2+=2){
      // [P,M,U+,U-,V+,V-,s1,s2,L+]
      let dp=new Map([["0,0,0,0,0,0,0,0,0",{s:[0,0,0,0,0,0,0,0,0],v:0,trace:[]}]]);
      function put(map,s,v,trace){
        const key=s.join(",");
        const old=map.get(key);
        if(!old||old.v<v)map.set(key,{s,v,trace});
      }
      for(let d=D;d>=1;d--){
        for(const b of groups[d]){
          const next=new Map();
          for(const item of dp.values()){
            const opts=d===1?[[1,-1],[1,1]]:[[-1,-1],[-1,1],[1,-1],[1,1]];
            for(const [sig,tau] of opts){
              const s=item.s.slice(),z=sig*(d-1)+tau;
              s[6+b.i]-=tau;
              if(d>1&&sig===-1)s[8]+=d-1;
              if(Math.abs(z)===d)s[z>0?0:1]++;
              else if(d>=3)s[z>0?4:5]++;
              put(next,s,item.v,item.trace.concat([[b.j,sig,tau]]));
            }
          }
          dp=next;
        }
        const next=new Map();
        for(const item of dp.values()){
          const s=item.s.slice();
          let p=s[0]+Number(w1>=d)+Number(h===2&&w2>=d);
          let m=s[1]+Number(w1<=-d)+Number(h===2&&w2<=-d);
          if(d===1){p+=s[8];m+=L-s[8];}
          const v=item.v+n*(p+m)-p*p-m*m;
          if(d===1){
            if(s[6]!==w1-e1||s[7]!==w2-e2)continue;
            if(v>best){best=v;bestTrace={e1,e2,w1,w2,trace:item.trace};}
          }else{
            s[0]+=s[2];s[1]+=s[3];s[2]=s[4];s[3]=s[5];s[4]=0;s[5]=0;
            put(next,s,v,item.trace);
          }
        }
        dp=next;
      }
    }
  }
  if(best===-Infinity)throw Error("infeasible");
  const z=Array(n).fill(0);
  z[0]=bestTrace.e1;
  if(h===2)z[1]=bestTrace.e2;
  for(const [j,sig,tau] of bestTrace.trace){
    const b=branches[j];z[b.i]-=tau;z[b.v]=sig*(b.d-1)+tau;
    for(const l of b.ls)z[l]=-sig;
  }
  const order=Array.from({length:n},(_,i)=>i).sort((a,b)=>z[a]-z[b]||a-b);
  const pos=[];order.forEach((v,i)=>pos[v]=i);
  const value=G.edges.reduce((acc,[u,v])=>acc+Math.abs(pos[u]-pos[v]),0);
  if(value*2!==best)throw Error("trace score "+JSON.stringify({G,best,value,bestTrace,z}));
  return value;
}
function brute(G){
  let max=-1;
  const {n,edges}=G;
  for(let a=0;a<2**edges.length;a++){
    let z=Array(n).fill(0);
    edges.forEach(([u,v],k)=>{const s=(a>>k)&1?1:-1;z[u]+=s;z[v]-=s;});
    z.sort((a,b)=>a-b);
    let s=0;for(let i=0;i<n;i++)s+=i*z[i];
    max=Math.max(max,s);
  }
  return max;
}
function* parts(n,min=1){
  if(!n){yield [];return;}
  for(let j=min;j<=n;j++)for(const q of parts(n-j,j))yield [j,...q];
}
let checked=0, oriented=0;
for(let n=1;n<=11;n++){
  for(const p of parts(n-1)){const G=input([p]),a=solve(G),b=brute(G);if(a!==b)throw Error(JSON.stringify({p,a,b}));checked++;oriented+=2**G.edges.length;}
  if(n>=2)for(let k=0;k<=n-2;k++)for(const p of parts(k))for(const q of parts(n-2-k)){
    const G=input([p,q]),a=solve(G),b=brute(G);if(a!==b)throw Error(JSON.stringify({p,q,a,b}));checked++;oriented+=2**G.edges.length;
  }
}
let seed=81231;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let randomchecked=0;
for(let test=0;test<40;test++){
  const h=1+rand(2), n=12+rand(4), p=Array.from({length:h},()=>[]);let left=n-h;
  while(left){let s=1+rand(Math.min(6,left));p[rand(h)].push(s);left-=s;}
  const G=input(p),a=solve(G),b=brute(G);if(a!==b)throw Error(JSON.stringify({p,a,b}));
  randomchecked++;oriented+=2**G.edges.length;
}
return {checked,randomchecked,oriented,result:"PASS",maxN:15};

})()