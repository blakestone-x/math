function verify(d,reflection){
 const {p,K,m,E,den,x}=d, h=Math.floor(m/(4*K)), a=K*(h+1), r=(m+1)/2, Z=BigInt(m)*BigInt(den), cap=BigInt(E)*BigInt(den);
 const V=[{type:0,phase:0},{type:1,phase:1}], edges=[[0,1]];
 function add(parent,type,phase){const i=V.length;V.push({type,phase});edges.push([parent,i]);return i;}
 for(let k=0;k<p;k++){const ids=[0];for(let j=1;j<=a;j++)ids.push(add(ids.at(-1),j+1,j%2));for(let t=1;t<=h;t++)add(ids[t*K],a+1+t,1);}
 for(let z=0;z<p*h;z++)add(1,a+h+2,0);
 if(edges.length!==E||x.length!==(a+h+3)*(r-1))throw Error('size');
 const F=(u,j)=>j<0?0n:j>=r-1?Z:BigInt(x[V[u].type*(r-1)+j]);
 const L=Array(m).fill(0n), C=Array(m+1).fill(0n);let min=Z;
 function sign(v){if(v<0n)throw Error('NEG');if(v<min)min=v;return v;}
 for(let i=0;i<V.length;i++)for(let j=0;j<r;j++)C[2*j+V[i].phase]+=sign(F(i,j)-F(i,j-1));
 for(const uv of edges){
   const [u,v]=V[uv[0]].phase?uv.slice().reverse():uv;
   let sum=0n;
   for(let i=0;i<m;i++){
      const j=i>>1,z=sign(i%2?F(v,j)-F(u,j):F(u,j)-F(v,j-1));L[i]+=z;sum+=z;
   }
   if(sum!==Z)throw Error('edge norm');
 }
 let sl=2n*cap;
 for(let i=0;i<m;i++)if(reflection?L[i]+L[m-1-i]!==2n*cap:L[i]!==cap)throw Error('edge load');
 for(let i=0;i<=m;i++){const occ=reflection?2n*cap-C[i]-C[m-i]:cap-C[i];if(occ<0n)throw Error('occupancy');if(occ<sl)sl=occ;}
 return [p,K,m,E,min.toString(),sl.toString(),den,reflection];
}
const data=JSON.parse(require('node:fs').readFileSync(process.argv[2],'utf8')); for(const d of data) console.log(...verify(d,d.reflection));
