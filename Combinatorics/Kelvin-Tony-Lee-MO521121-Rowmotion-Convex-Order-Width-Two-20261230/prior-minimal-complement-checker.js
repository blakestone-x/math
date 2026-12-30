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
 return {A:A.length,U,marg,F};
}
const out={fixtures:0,starts:0,k2:0,width2:0,strict:0};
for(let n=4;n<=44;n++)for(let a=2;a<=n/2;a++){
 if(a>2&&n>14)continue;let b=n-a,R=fixture(a,b,false),T=fixture(a,b,true);
 out.fixtures++;out.starts+=R.A+T.A;if(R.A!==T.A||R.marg.some((v,i)=>v!==T.marg[i])||R.U.some((v,i)=>v>T.U[i]))throw Error('marginal/up');
 let ks=a===2?Array.from({length:n},(_,i)=>i+1):[...new Set([2,n-2])];
 for(let k of ks){let d=R.F[k].map((v,i)=>v-T.F[k][i]),q=[],s=0,t=0;for(let i=0;i<d.length;i++){s+=d[i];t+=s;q.push(t);}if(s||t||q.some(v=>v<0))throw Error('quotient');
 if(k===2||k===n-2){if(!q.some(v=>v>0))throw Error('strict');out.k2++;}
 if(a===2){let expected=k>=2&&k<=n-2?2*k-3:-1;if(q.some((v,i)=>v!==(i===expected?1:0)))throw Error('width2');out.width2++;}
 out.strict+=q.filter(v=>v>0).length;
 }
}console.log(JSON.stringify(out));