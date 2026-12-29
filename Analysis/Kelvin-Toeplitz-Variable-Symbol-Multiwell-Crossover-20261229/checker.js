// Exact finite-field checks for Lagrange notch filters and finite-band direct-sum characteristic polynomials.
// Run: node checker.js
const p=65537,mod=x=>((x%p)+p)%p;
function pow(a,n){let y=1;for(;n;n>>=1,a=mod(a*a))if(n&1)y=mod(y*a);return y}
const inv=x=>pow(mod(x),p-2);
function conv(a,b){let c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c}
let seed=17;function rnd(){seed=mod(seed*137+83);return seed}
let checks=0,recon=0,diff=0;
for(let P=1;P<=12;P++)for(let t=0;t<30;t++){
 let zs=[];while(zs.length<P){let z=rnd();if(z&&!zs.includes(z))zs.push(z)}
 let D=zs.reduce((a,z)=>conv(a,[1,mod(-z)]),[1]),sum=Array(P).fill(0),ds=[];
 for(let i=0;i<P;i++){let d=zs.filter((_,j)=>j!==i).reduce((a,z)=>conv(a,[1,mod(-z)]),[1]);let di=d.reduce((a,x,j)=>mod(a+x*pow(inv(zs[i]),j)),0);let norm=d.map(x=>mod(x*inv(di)));ds.push([d,di,norm]);for(let j=0;j<P;j++)sum[j]=mod(sum[j]+norm[j]);}
 for(let j=0;j<P;j++){if(sum[j]!==+(j===0))throw Error("interpolation");checks++}
 let v=Array(19).fill(0).map(()=>rnd()),Dv=conv(D,v);
 let aa=ds.map(([d,di],i)=>conv(d,v).map((x,k)=>mod(x*inv(di)*pow(inv(zs[i]),k))));
 for(let k=0;k<v.length+P-1;k++){let u=aa.reduce((a,x,i)=>mod(a+(x[k]||0)*pow(zs[i],k)),0);if(u!==(v[k]||0))throw Error("reconstruct");recon++;}
 for(let i=0;i<P;i++)for(let k=0;k<Dv.length;k++){let u=mod((aa[i][k]||0)-(aa[i][k-1]||0));if(u!==mod(Dv[k]*inv(ds[i][1])*pow(inv(zs[i]),k)))throw Error("difference");diff++;}
}
function det(a){let n=a.length,v=1;for(let i=0;i<n;i++){let j=i;while(j<n&&!a[j][i])j++;if(j===n)return 0;if(j!==i){[a[i],a[j]]=[a[j],a[i]];v=mod(-v)}let z=a[i][i];v=mod(v*z);let zi=inv(z);for(let j=i+1;j<n;j++){let f=mod(a[j][i]*zi);if(f)for(let k=i;k<n;k++)a[j][k]=mod(a[j][k]-f*a[i][k]);}}return v}
function continuant(l,x){let a=1,b=x;for(let j=1;j<l;j++)[a,b]=[b,mod(x*b-a)];return l?b:a}
let bands=0;
for(let N=1;N<=32;N++)for(let P=1;P<=Math.min(N+1,8);P++)for(let t=0;t<5;t++){
 let z=rnd()||1,b=rnd(),x=rnd(),h=inv(N+1);let d=mod(x-2-b*h*h),zi=inv(z);
 let A=Array.from({length:N},(_,j)=>Array.from({length:N},(_,k)=>mod(j===k?d:j-k===P?z:j-k===-P?zi:0)));
 let y=1;for(let r=0;r<P;r++){let l=r<N?1+Math.floor((N-1-r)/P):0;y=mod(y*continuant(l,d));}
 if(det(A)!==y)throw Error("band characteristic product");bands++;
}
console.log({checks,recon,diff,bands});
