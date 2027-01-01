// Exact diagnostic for the compensated-anchor MWS construction.
// Run with: node diagnostic.js
const fields = [
  [2,1,[0],8], [3,1,[0],6], [5,1,[0],4], [7,1,[0],4],
  [2,2,[1,1],5], [2,3,[1,1,0],4], [3,2,[1,0],4],
  [2,4,[1,1,0,0],3], [11,1,[0],3],
];
const mod=(x,p)=>(x%p+p)%p;
const assert=(x,msg)=>{ if(!x) throw Error(msg); };
function run(p,d,f,K,refined) {
  const q=p**d, B=refined?q-1:q*(q-1)/2;
  const dgt=x=>Array.from({length:d},(_,i)=>Math.floor(x/p**i)%p);
  const pack=a=>a.reduce((s,x,i)=>s+mod(x,p)*p**i,0);
  const add0=(x,y)=>pack(dgt(x).map((z,i)=>z+dgt(y)[i]));
  const mul0=(x,y)=>{
    const X=dgt(x),Y=dgt(y),v=Array(2*d-1).fill(0);
    for(let i=0;i<d;i++)for(let j=0;j<d;j++)v[i+j]=mod(v[i+j]+X[i]*Y[j],p);
    for(let i=2*d-2;i>=d;i--){const z=v[i];for(let j=0;j<d;j++)v[i-d+j]=mod(v[i-d+j]-z*f[j],p);}
    return pack(v.slice(0,d));
  };
  const A=Array.from({length:q},(_,x)=>Array.from({length:q},(_,y)=>add0(x,y)));
  const M=Array.from({length:q},(_,x)=>Array.from({length:q},(_,y)=>mul0(x,y)));
  for(let a=1;a<q;a++) assert(M[a].includes(1),"not a field");
  let low=[], C0=0;
  if(refined){
    low=Array.from({length:q-1},(_,i)=>i+1).filter(x=>q%2===0||x!==3);
    if(q%2===0)low.push(q+q/2);else low.push(q+1,q+2);
    low.sort((a,b)=>b-a);
    C0=low.reduce((s,x)=>s+x,0)/q;
    assert(low.length===q&&Number.isInteger(C0)&&C0<=B&&low.every(x=>x%q!==0)
           &&new Set(low.map(x=>x%(2*q))).size===q,"invalid low digits");
  }
  const C=j=>refined&&j===0?C0:B*q**j;
  const b=(j,a)=>{
    const dg=a===0?q-1:a-1;
    return refined?(j===0?low[a]:2*q**j*dg):q**(j+1)*dg;
  };
  const basis=(k,j)=>Array.from({length:k},(_,i)=>+(i===j));
  const key=v=>v.join(",");
  let cols=new Map([["1",B]]), n=B, checks=0;
  for(let k=1;k<=K;k++){
    if(k>1){
      const T=Array.from({length:k-1},(_,j)=>C(j)).reduce((a,b)=>a+b,0);
      const m=n-T,nxt=new Map();
      const addC=(v,c)=>{assert(c>=0,"negative multiplicity");if(c)nxt.set(key(v),(nxt.get(key(v))||0)+c);};
      for(const [vk,c0] of cols){
        const v=vk.split(",").map(Number),j=v.findIndex(x=>x!==0);
        const isBasis=v.reduce((s,x)=>s+(x!==0),0)===1;
        const c=c0-(isBasis?C(j):0);
        for(let a=0;a<q;a++)addC([...v,a],c);
      }
      for(let j=0;j<k-1;j++)for(let a=0;a<q;a++)addC([...basis(k-1,j),a],b(j,a));
      const r=mod((refined?0:1)-(q-1)*m,q), L=B*q**(k-1)+r;
      addC(basis(k,k-1),L); n=q*n+L;cols=nxt;
    }
    for(let j=0;j<k;j++)assert((cols.get(key(basis(k,j)))||0)>=B*q**j,"basis reserve");
    const cc=[...cols].map(([v,c])=>[v.split(",").map(Number),c]);
    assert(cc.reduce((s,[v,c])=>s+c,0)===n,"length");
    const ws=new Set();
    for(let t=1;t<q**k;t++){
      const u=Array.from({length:k},(_,i)=>Math.floor(t/q**i)%q);
      if(u.find(x=>x!==0)!==1)continue;
      let w=0;
      for(const [v,c] of cc){
        let x=0;
        for(let j=0;j<k;j++)x=A[x][M[u[j]][v[j]]];
        if(x!==0)w+=c;
      }
      assert(w>0&&!ws.has(w),"weight collision q="+q+" k="+k);
      if(k>1){
        if(refined) assert((w%q===0)===(u[k-1]===0),"refined residue");
        else assert(w%q===(u[k-1]===0?0:1),"simple residue");
      }
      ws.add(w);checks++;
    }
    assert(ws.size===(q**k-1)/(q-1),"projective count");
    assert(n<=(B*k+1)*q**(k-1)-1,"length bound");
  }
  return {q,k:K,n,projectiveColumns:cols.size,
          finalWeights:(q**K-1)/(q-1),totalProjectiveMessagesChecked:checks};
}
const simple=[], refined=[];
for(const [p,d,f,K] of fields){
  const q=p**d;
  if(q!==11)simple.push(run(p,d,f,K,false));
  if(q>=4)refined.push(run(p,d,f,K,true));
}
const result={simple,refined,counts:[simple,refined].map(rows=>rows.reduce((s,x)=>s+x.totalProjectiveMessagesChecked,0))};
console.log(JSON.stringify(result,null,2));