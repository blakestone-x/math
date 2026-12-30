function fixture(a,b,trapezoid){
 const n=a+b,C=[];
 for(let i=1;i<=a;i++)for(let j=trapezoid?i:1;j<=(trapezoid?n-i:b);j++)C.push([i,j]);
 const bit=C.map((_,i)=>1n<<BigInt(i)), ALL=(1n<<BigInt(C.length))-1n;
 const le=(p,q)=>C[p][0]<=C[q][0]&&C[p][1]<=C[q][1];
 const down=C.map((_,q)=>bit.reduce((s,v,p)=>le(p,q)?s|v:s,0n));
 const comp=C.map((_,p)=>bit.reduce((s,v,q)=>le(p,q)||le(q,p)?s|v:s,0n));
 const A=[],I=new Map();
 function gen(c,am,dm,r){I.set(am,A.length);A.push([am,dm,r]);while(c){const z=c&-c;c^=z;const p=idx.get(z);gen(c&~comp[p],am|z,dm|down[p],r+1);}}
 const idx=new Map(bit.map((z,i)=>[z,i]));gen(ALL,0n,0n,0);
 const rho=A.map(([,d])=>{let m=0n,c=ALL^d;while(c){const z=c&-c;c^=z;const p=idx.get(z);if((down[p]^z)&~d)continue;m|=z;}if(!I.has(m))throw Error('missing');return I.get(m);});
 if(new Set(rho).size!==A.length)throw Error('not permutation');
 const U=Array(a+1).fill(0),marg=Array(a+1).fill(0);
 for(let i=0;i<A.length;i++){let x=A[i][2],y=A[rho[i]][2];if(y>x+1)throw Error('jump');if(y===x+1)U[x]++;marg[x]++;}
 const F=Array.from({length:n+1},(_,k)=>Array(k*a+1).fill(0));
 for(let i=0;i<A.length;i++){let s=0,j=i;for(let k=1;k<=n;k++){s+=A[j][2];F[k][s]++;j=rho[j];}if(s!==a*b||j!==i)throw Error('homomesy');}
 const cdf=Array.from({length:a+1},()=>Array(a+1).fill(0));for(let i=0;i<A.length;i++){let x=A[i][2],y=A[rho[i]][2];for(let u=x;u<=a;u++)for(let v=y;v<=a;v++)cdf[u][v]++;}return {A:A.length,U,marg,F,cdf};
}
const out={fixtures:0,starts:0,cells:0,strict:0};
for(let n=4;n<=24;n++)for(let a=2;a<=n/2;a++){if(a>2&&n>14)continue;const R=fixture(a,n-a,false),T=fixture(a,n-a,true);out.fixtures++;out.starts+=R.A+T.A;for(let i=0;i<=a;i++)for(let j=0;j<=a;j++){let d=R.cdf[i][j]-T.cdf[i][j];if(d<0||i<j&&d!==0||i===j&&d!==T.U[i]-R.U[i]||i===1&&j===0&&d!==1)throw Error('cdf');out.cells++;if(d>0)out.strict++;}}console.log(JSON.stringify(out));