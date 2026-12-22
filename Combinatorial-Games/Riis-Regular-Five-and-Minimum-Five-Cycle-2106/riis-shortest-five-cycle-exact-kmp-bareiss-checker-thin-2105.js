function exactPairAdvantage(U,V,pn,pd){
pn=BigInt(pn);pd=BigInt(pd);let qn=pd-pn;
function trans(w,i,a){let z=w.slice(0,i)+a;for(let k=Math.min(w.length,z.length);k>=0;k--)if(z.endsWith(w.slice(0,k)))return k}
let n=U.length,m=V.length,d=n*m,ids=[];
for(let i=0;i<n;i++)for(let j=0;j<m;j++)if(i||j)ids.push([i,j]);ids.push([0,0]);let id=Array.from({length:n},()=>Array(m));ids.forEach(([i,j],t)=>id[i][j]=t);
let T1=Array.from({length:n},(_,i)=>[trans(U,i,"0"),trans(U,i,"1")]),T2=Array.from({length:m},(_,j)=>[trans(V,j,"0"),trans(V,j,"1")]),weights=[qn,pn],D=pd*pd;
let A=Array.from({length:d},()=>Array(d+1).fill(0n));
for(let k=0;k<d;k++){let [i,j]=ids[k];A[k][k]=D;for(let a=0;a<2;a++)for(let b=0;b<2;b++){let x=T1[i][a],y=T2[j][b],w=weights[a]*weights[b];if(x===n&&y===m)continue;if(x===n)A[k][d]+=w;else if(y===m)A[k][d]-=w;else A[k][id[x][y]]-=w}}
let prev=1n;
for(let k=0;k<d-1;k++){
 let i=k;while(i<d&&!A[i][k])i++;if(i===d)throw Error("singular");[A[k],A[i]]=[A[i],A[k]];
 let piv=A[k][k];for(let i=k+1;i<d;i++){let a=A[i][k];for(let j=k+1;j<=d;j++){let z=A[i][j]*piv-a*A[k][j];if(z%prev)throw Error("Bareiss not divisible");A[i][j]=z/prev}A[i][k]=0n;}prev=piv;
}
let N=A[d-1][d],Q=A[d-1][d-1];if(Q<0n){Q=-Q;N=-N}
let x=N,y=Q;while(y){let t=x%y;x=y;y=t}if(x<0n)x=-x;N/=x;Q/=x;
let B=10n**18n,fl=(a,b)=>a>=0n?a/b:-((-a+b-1n)/b),L=fl(N*B,Q),H=-fl(-N*B,Q);
return{sign:N>0n?1:N<0n?-1:0,N:N.toString(),Q:Q.toString(),L:L.toString(),H:H.toString(),digits:18}
}
const words=["1011110","10110010","101000010","1000000010","00100000000"];
const pn=381434696404382n,pd=1000000000000000n;
let out=[];
for(let i=0;i<5;i++){let r=exactPairAdvantage(words[i],words[(i+1)%5],pn,pd);if(r.sign!==1)throw Error("strict edge failed");out.push(r)}
console.log(JSON.stringify({words,pn:pn.toString(),pd:pd.toString(),out},null,2));

