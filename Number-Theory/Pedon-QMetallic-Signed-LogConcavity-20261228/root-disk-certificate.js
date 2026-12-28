// Reproducible finite Rouché disk certificate for Pedon q-metallic numbers n=2,...,99.
// Run: node this-file.js. Floating arithmetic proposes centers; all accepted root-count
// and separation inequalities are exact BigInt integer comparisons. Any failure throws.
// See proof manuscript for the exact Taylor bound and large-n analytic argument.
function roots(n,phase=.321,rr=1){let N=2*n+2, s=n%2?-1:1;
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], sub=(a,b)=>[a[0]-b[0],a[1]-b[1]], mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]],div=(a,b)=>{let d=b[0]*b[0]+b[1]*b[1];return [(a[0]*b[0]+a[1]*b[1])/d,(a[1]*b[0]-a[0]*b[1])/d]},abs=(a)=>Math.hypot(...a),scale=(a,k)=>[a[0]*k,a[1]*k];
function evalf(z){let p=[1,0];for(let k=0;k<2*n;k++)p=mul(p,z);let z2=mul(z,z), A=add(add(z2,z),[1,0]),B=add(sub(z2,z),[1,0]);let f=add(scale(mul(p,A),s),B);let fp=add(scale(add(scale(mul(div(p,z),A),2*n),mul(p,add(scale(z,2),[1,0]))),s),sub(scale(z,2),[1,0]));return [f,fp];}
let zs=Array.from({length:N},(_,j)=>{let a=2*Math.PI*(j+phase)/N;return [rr*Math.cos(a),rr*Math.sin(a)]});
for(let it=0;it<500;it++){let md=0;let nz=[];for(let j=0;j<N;j++){let z=zs[j], [f,fp]=evalf(z), D=div(f,fp), sum=[0,0];for(let l=0;l<N;l++)if(l!==j)sum=add(sum,div([1,0],sub(z,zs[l])));let d=div(D,sub([1,0],mul(D,sum)));nz[j]=sub(z,d);md=Math.max(md,abs(d));} zs=nz;if(md<1e-13)break;}
return zs.map(z=>({z,abs:abs(z),res:abs(evalf(z)[0])})).sort((a,b)=>a.abs-b.abs);}

function certificate(n, roots){
 const D=10n**12n, rad=100n; // radius r=rad/D=1e-10
 const N=2*n+2,s=n%2?-1n:1n;
 const centers=roots.map(x=>[BigInt(Math.round(x.z[0]*Number(D))),BigInt(Math.round(x.z[1]*Number(D)))]);
 const mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]], norm2=(a)=>a[0]**2n+a[1]**2n;
 const pow=(a,k)=>a**BigInt(k);
 const coeff=k=> (k===0||k===2)?1n:k===1?-1n:(k>=N-2&&k<=N)?s:0n;
 for(let j=0;j<N;j++){
  let c=centers[j], pp=[1n,0n], f=[0n,0n], fp=[0n,0n];
  for(let k=0;k<=N;k++){
   let a=coeff(k); if(a){let d=pow(D,N-k); f[0]+=a*pp[0]*d;f[1]+=a*pp[1]*d;}
   if(k<N){let a1=coeff(k+1)*BigInt(k+1);if(a1){let d=pow(D,N-1-k);fp[0]+=a1*pp[0]*d;fp[1]+=a1*pp[1]*d;}}
   pp=mul(pp,c);
  }
  // F numerator D^N; F' numerator D^(N-1). Requirement 4|F|<r|F'| i.e. 16|f|²<rad²|fp|².
  if(16n*norm2(f)>=rad**2n*norm2(fp)) return {n,j,why:"res"};
  // global local radius R=J/1000, chosen with enough margin, verify by squared exact comparison.
  let J=BigInt(Math.ceil(1000*roots[j].abs)+1); let L=1000n;
  if((J*D-L*rad)**2n<=L**2n*norm2(c))return {n,j,why:"R"};
  let M=0n;for(let k=2;k<=N;k++){let a=coeff(k);if(a)M+=BigInt(k*(k-1))*pow(J,k-2)*pow(L,N-k);}
  // M actual numerator /L^(N-2), demand r M < |F'|/2:
  // 2 rad M D^(N-2) < |fp| L^(N-2)
  if((2n*rad*M*pow(D,N-2))**2n>=norm2(fp)*pow(L,2*(N-2)))return {n,j,why:"derivative"};
  for(let i=0;i<j;i++)if(norm2([c[0]-centers[i][0],c[1]-centers[i][1]])<=4n*rad**2n)return {n,j,i,why:"overlap"};
 }
 let a=centers[0],b=centers[1];if(a[0]!==b[0]||a[1]!==-b[1]||a[0]**2n<=rad**2n||a[1]**2n<=rad**2n)return {n,why:"not conjugate"};
 // smallest pair separated in modulus: all centers have norm<2, so |other|²−|first|²>8 r suffices for |other|−|first|>2r.
 if(norm2(a)>=(D-rad)**2n)return {n,why:"inner"};
 for(let j=2;j<N;j++){let c=centers[j];if(norm2(c)>=4n*D**2n||norm2(c)-norm2(a)<=8n*rad*D)return {n,j,why:"modsep"};}
 return {n,ok:true,first:roots[0].abs,second:roots[2].abs};
}

const seeds=[[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.321,1],[0.712,1.03]];let success=[];for(let n=2;n<100;n++){let result=certificate(n,roots(n,...seeds[n-2]));if(!result.ok)throw new Error(JSON.stringify(result));success.push(result);}globalThis.checked=success;
console.log("PASS: "+checked.length+" exact complete root-disk certifications.");
console.log("n=19 illustrative floating center moduli (not certificate inputs):",checked.find(x=>x.n===19));
