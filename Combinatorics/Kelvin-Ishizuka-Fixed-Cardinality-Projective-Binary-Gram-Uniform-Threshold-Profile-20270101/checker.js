// Exact small-dimensional abstract binary symmetric-sum diagnostics.
const pop=x=>{let n=0;while(x){x&=x-1;n++}return n};
function mk(d){
 const D=d*(d+1)/2, B=1<<D, n=1<<d;
 let outer=Array(n).fill(0);
 for(let v=0;v<n;v++){let k=0;for(let i=0;i<d;i++)for(let j=i;j<d;j++,k++)if((v>>i&1)&&(v>>j&1))outer[v]|=1<<k;}
 function rank(s){let a=Array(d).fill(0),k=0;for(let i=0;i<d;i++)for(let j=i;j<d;j++,k++)if(s>>k&1){a[i]|=1<<j;a[j]|=1<<i;}let r=0;for(let j=0;j<d;j++){let i=r;while(i<d&&!(a[i]>>j&1))i++;if(i===d)continue;[a[i],a[r]]=[a[r],a[i]];for(let q=r+1;q<d;q++)if(a[q]>>j&1)a[q]^=a[r];r++;}return r;}
 let good=Array.from({length:B},(_,s)=>rank(s)===d);
 return {d,D,B,n,outer,rank,good};
}
let subsets=0,symMatrices=0,iidStates=0,dualityChecks=0,subsetComplementChecks=0,biasChecks=0;
let subsetCounts=[], tables=[];
for(let d=0;d<=5;d++){
 let {D,B,n,outer,rank,good}=mk(d);symMatrices+=B;
 let count=BigInt(good.filter(Boolean).length);
 let den=1n, num=1n; for(let j=1;j<=Math.ceil(d/2);j++){let p=1n<<BigInt(2*j-1);den*=p;num*=p-1n;}
 if(count*den!==BigInt(B)*num)throw Error('symmetric');
 for(let s=0;s<B;s++){
  let bias=0;for(let v=0;v<n;v++)bias+=pop(outer[v]&s)%2?-1:1;
  let polar=s,k=0;for(let i=0;i<d;i++)for(let j=i;j<d;j++,k++)if(i===j)polar&=~(1<<k);
  let h=rank(polar)/2;if(!Number.isInteger(h)|| (bias!==0&&Math.abs(bias)!==2**(d-h)))throw Error('bias rank');biasChecks++;
 }
 if(d>=3&&d<=4){
  let N=n-1, U=1<<N, gram=Array(U).fill(0), counts=Array(N+1).fill(0);subsets+=U;
  for(let s=1;s<U;s++){let b=s&-s;gram[s]=gram[s^b]^outer[1+Math.log2(b)];}
  for(let s=0;s<U;s++){if(gram[s]!==gram[(U-1)^s])throw Error('complement');subsetComplementChecks++;if(good[gram[s]])counts[pop(s)]++;}
  for(let t=0;t<d;t++)if(counts[t]||counts[N-t])throw Error('rank support');
  subsetCounts.push({d,counts});
 }
 if(d<=4){
  let a=Array(B).fill(0n);a[0]=1n;let row=[];
  for(let t=0;t<=8;t++){
   let v=0n;for(let s=0;s<B;s++)if(good[s])v+=a[s];row.push(v);if(t<8){
     let b=Array(B).fill(0n);for(let s=0;s<B;s++)for(let x=0;x<n;x++)b[s^outer[x]]+=a[s];a=b;iidStates+=B*n;
   }
  }tables[d]=row;
 }
}
function full(d,t){let a=1n;for(let i=0;i<d;i++)a*=(1n<<BigInt(t))-(1n<<BigInt(i));return a;}
for(let t=0;t<=8;t++)for(let d=0;d<=4;d++){let r=t-d;if(r<0||r>4)continue;if(tables[d][t]*full(r,t)!==tables[r][t]*full(d,t))throw Error('duality');dualityChecks++;}
console.log(JSON.stringify({symMatrices,biasChecks,subsets,subsetComplementChecks,iidStates,dualityChecks,subsetCounts}));