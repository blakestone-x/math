function run(log){
 const countBits=x=>{let v=0;for(;x;x&=x-1)v++;return v;};
 function ideal(L,K){
   const m=L*K,u=1<<L,N=1<<m,allowed=x=>{for(let j=0;j<K;j++)if((x>>(j*L)&(u-1))===1)return false;return true;};
   // Use bit 0 for the later singleton in this arbitrary bit convention.
   let A=0,up=0,dn=0,ls=0;
   for(let x=0;x<N;x++)if(allowed(x)){
     A++;ls+=countBits(x);
     for(let i=0;i<m;i++)if(!allowed(x^(1<<i))){if(x>>i&1)dn++;else up++;}
   }
   const s=K*(u-1)**(K-1);
   if(A!==(u-1)**K||up!==s||dn!==(L-1)*s||up-dn!==m*A-2*ls)throw Error("cube discrepancy");
   log("cube "+[L,K,A,up,dn,m*A-2*ls].join(" "));
 }
 function decode(L,K,mode){
   const H=L*K,t=16*H,n=4*t*t,w=2*t,B=[1,3,0,2],V=[],loc=[],want=[];
   let hi=0,cursor=0;
   for(let b=0;b<4;b++)for(let c=0;c<w;c++){
     for(let r=1;r<=w;r++){
       const v=B[b]*n+w*r-c;
       if(mode===0||((r+3*c+2*b)%7)!==0){V.push(v);loc.push(-1);want.push({b,c,r,v});}
     }
     if(b!==0||c>=K*(L-1))continue;
     const g=Math.floor(c/(L-1)), j=c%(L-1),x=4*n+1+g*L;
     for(const value of j===0?[x,x+L-1]:[x+j]){
       // Chosen high pattern gives both singleton swaps, and selects some intermediate labels.
       const take=(g+mode)%2===0?(value===x||j>0):(value===x+L-1||j>0);
       if(take){V.push(value);loc.push(hi);hi++;}
     }
     cursor++;
   }
   const sorted=[...V].sort((a,b)=>a-b),rank=new Map(sorted.map((v,k)=>[v,k+1]));
   const got=[],removed=[];
   for(let i=0;i<V.length;i++){
     const tagged=i<Math.floor(n/8)&&rank.get(V[i])>V.length-H;
     if(tagged!==(loc[i]>=0))throw Error("bad high tag");
     (tagged?removed:got).push(V[i]);
   }
   for(let i=0;i<got.length;i++)if(got[i]!==want[i].v)throw Error("low mask changed");
   for(let b=0;b<4;b++){
     const W=want.filter(x=>x.b===b);
     const gotCol=new Map();
     let c=0;
     for(const [i,x] of W.entries()){
       if(i>0&&x.v<W[i-1].v)c++;
       gotCol.set(x.v,c);
     }
     let r=1;
     const idx=new Map(W.map((x,i)=>[x.v,i]));
     const byVal=[...W].sort((x,y)=>x.v-y.v);
     for(const [i,x] of byVal.entries()){
       if(i>0&&idx.get(x.v)>idx.get(byVal[i-1].v))r++;
       if(r!==x.r||gotCol.get(x.v)!==x.c)throw Error("row column mismatch");
     }
     if(r!==w||c!==w-1)throw Error("grid extent mismatch");
   }
   log("grid "+[L,K,mode,t,cursor,got.length,removed.length].join(" "));
 }
 for(const [L,K] of [[2,1],[2,3],[3,2],[4,2],[5,2]])ideal(L,K);
 for(const [L,K] of [[2,1],[3,2],[4,1]])for(const mode of [0,1])decode(L,K,mode);
}
run(console.log);
