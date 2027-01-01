// Exhaustive subspace-spectrum diagnostics for near-extremal residual codes.
const fields=[[2,1,[0],6],[3,1,[0],5],[2,2,[1,1],5],[5,1,[0],4],[7,1,[0],4],[2,3,[1,1,0],4],[3,2,[1,0],4]];
const mod=(x,p)=>(x%p+p)%p;
const assert=(x,m)=>{if(!x)throw Error(m)};
function field(p,d,f){
 const q=p**d,dg=x=>Array.from({length:d},(_,i)=>Math.floor(x/p**i)%p);
 const pk=a=>a.reduce((s,v,i)=>s+mod(v,p)*p**i,0);
 const add=(x,y)=>pk(dg(x).map((z,i)=>z+dg(y)[i]));
 const mul=(x,y)=>{const X=dg(x),Y=dg(y),v=Array(2*d-1).fill(0);for(let i=0;i<d;i++)for(let j=0;j<d;j++)v[i+j]=mod(v[i+j]+X[i]*Y[j],p);for(let i=2*d-2;i>=d;i--){let z=v[i];for(let j=0;j<d;j++)v[i-d+j]=mod(v[i-d+j]-z*f[j],p)}return pk(v.slice(0,d))};
 return {q,A:Array.from({length:q},(_,x)=>Array.from({length:q},(_,y)=>add(x,y))),M:Array.from({length:q},(_,x)=>Array.from({length:q},(_,y)=>mul(x,y)))}
}
function audit(p,d,f,L){
 const {q,A,M}=field(p,d,f);let nBases=0,nCases=0,nWeights=0;
 for(let l=2;l<=L;l++){
  const N=2**(l+1)-3,basis=j=>Array.from({length:l},(_,i)=>+(i===j));
  const cases=[];
  for(let j=0;j<l;j++){ // j=0..l-2 cross, j=l-1 weighted basis.
    const cross=j!==l-1, cols=[];
    for(let a=0;a<l;a++){
      let w=a===l-1?2**l-1:2**(a+1);
      if(cross&&a===j)w--;
      cols.push([basis(a),w]);
    }
    if(cross){const v=basis(j);v[l-1]=1;cols.push([v,1]);}
    assert(cols.reduce((s,v)=>s+v[1],0)===N,"length");
    const cover=Array.from({length:l+1},()=>new Set([0]));
    cases.push({cross,j,cols,cover});nCases++;
  }
  for(let t=1;t<=l;t++){
    // All row-reduced echelon representatives for t-dimensional subspaces.
    function pivots(pv,from){
      if(pv.length<t){for(let c=from;c<=l-(t-pv.length);c++)pivots([...pv,c],c+1);return;}
      const R=Array.from({length:t},(_,i)=>basis(pv[i]));
      const free=[];
      for(let i=0;i<t;i++)for(let c=pv[i]+1;c<l;c++)if(!pv.includes(c))free.push([i,c]);
      function enumerate(k){
        if(k<free.length){const[i,c]=free[k];for(let x=0;x<q;x++){R[i][c]=x;enumerate(k+1)}return;}
        nBases++;
        for(const {cols,cover} of cases){
          let w=0;
          for(const[v,m]of cols){
            let nonzero=false;
            for(const u of R){
              let z=0;for(let i=0;i<l;i++)z=A[z][M[u[i]][v[i]]];
              if(z!==0){nonzero=true;break;}
            }
            if(nonzero)w+=m;
          }
          assert(w>=t&&w<=N,"support bounds");
          for(let x=w-t;x<=w;x++)cover[t].add(x);
          nWeights++;
        }
      }
      enumerate(0);
    }
    pivots([],0);
  }
  for(const {cross,j,cover} of cases){
    for(let r=1;r<=l;r++){
      const vals=new Set([0]);for(let t=1;t<=r;t++)for(const x of cover[t])vals.add(x);
      const expected=!cross||r>=2||(q>=3&&j===l-2);
      assert((vals.size===N+1)===expected,"classification q="+q+" l="+l+" r="+r+" j="+j);
    }
  }
 }
 return {q,maxResidualRank:L,constructionCases:nCases,subspaceBases:nBases,weightComputations:nWeights}
}
const out=fields.map(x=>audit(...x));console.log(JSON.stringify(out,null,2));