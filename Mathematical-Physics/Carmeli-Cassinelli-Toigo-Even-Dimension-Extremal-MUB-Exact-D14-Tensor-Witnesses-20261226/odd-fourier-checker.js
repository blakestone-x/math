// Dependency-free Node or V8 exact integer replay; no approximate eigenvalues.
// Gaussian determinant interpolation, unlike the initial Hessenberg calculation.
const rows=`00000000000000
00022032213210
00111303232022
00133321120132
00302123001222
01232231032010
01310223323101
02002111233302
02031202311133
02120022002331
02201320210320
02323013121013
03210101023223
03223200201201`;
const E=rows.split("\n").map(r=>[...r].map(Number));
if(E.length!==14||E.some(r=>r.length!==14||r.some(a=>a<0||a>3)))throw Error("bad exponent matrix");
let pairs=0;
for(let x=0;x<14;x++)for(let z=0;z<x;z++){let h=[0,0,0,0];for(let y=0;y<14;y++)h[(E[x][y]-E[z][y]+4)%4]++;if(h[0]!==h[2]||h[1]!==h[3])throw Error("not Hadamard");pairs++}
const p=1009;for(let q=2;q*q<=p;q++)if(p%q===0)throw Error("not prime");
function run(E,p,im){
const n=196, d=14;
const mod=x=>((x%p)+p)%p;
const inv=new Int32Array(p);inv[1]=1;for(let i=2;i<p;i++)inv[i]=mod(-Math.floor(p/i)*inv[p%i]); 
if(mod(im*im)!==p-1)throw Error('i');
const roots=[1,im,p-1,p-im],U=Array.from({length:n},(_,i)=>Int32Array.from({length:n},(_,j)=>roots[(E[j/d|0][i%d]-E[j/d|0][j%d]+E[i/d|0][j%d]-E[i/d|0][i%d]+8)%4]*inv[d]%p));
if(U.some(r=>r.reduce((s,x)=>s+x,0)%p!==1))throw Error('row');
function det(x){let M=U.map(r=>r.slice());for(let i=0;i<n;i++)M[i][i]=(M[i][i]+x)%p;let v=1;
for(let j=0;j<n;j++){let k=j;while(k<n&&M[k][j]===0)k++;if(k===n)return 0;
if(k!==j){let tmp=M[k];M[k]=M[j];M[j]=tmp;v=(p-v)%p}
const row=M[j],a=row[j];v=v*a%p;const h=inv[a];for(let i=j+1;i<n;i++){let b=M[i],c=b[j]*h%p;if(c===0)continue;b[j]=0;for(let l=j+1;l<n;l++)b[l]=(b[l]+(p-c)*row[l])%p}}
return v}
const vals=Array.from({length:n+1},(_,i)=>det(i));
let dif=vals.slice(), poly=new Int32Array(n+1), base=[1],fd=1;
for(let k=0;k<=n;k++){let coef=dif[0]*inv[fd]%p;for(let i=0;i<base.length;i++)poly[i]=(poly[i]+coef*base[i])%p;
for(let i=0;i<dif.length-1;i++)dif[i]=mod(dif[i+1]-dif[i]);dif.pop();
if(k<n){let next=Array(base.length+1).fill(0);for(let i=0;i<base.length;i++){next[i]=mod(next[i]-k*base[i]);next[i+1]=(next[i+1]+base[i])%p}base=next;fd=fd*(k+1)%p}}
if(poly[n]!==1)throw Error('not monic');
for(let x of [257,333,658]){let a=0;for(let i=n;i>=0;i--)a=(a*x+poly[i])%p;if(a!==det(x))throw Error('evaluation mismatch')}
function trim(a){while(a.length&&a.at(-1)===0)a.pop();return a}
function rem(a,b){a=trim(a.slice());let bi=inv[b.at(-1)];for(let i=a.length-1;i>=b.length-1;i--){let c=a[i]*bi%p;if(c)for(let j=0;j<b.length;j++)a[i-b.length+1+j]=mod(a[i-b.length+1+j]-c*b[j])}return trim(a)}
function gcd(a,b){while(b.length){let c=rem(a,b);a=b;b=c}return a}
let orders=[];for(let l=1;l<=n*n;l+=2){let phi=l,u=l;for(let q=3;q*q<=u;q+=2)if(u%q===0){phi=phi/q*(q-1);while(u%q===0)u/=q}if(u>1)phi=phi/u*(u-1);if(phi<=n)orders.push(l)}
const f=Array.from(poly), bad=[];
for(let l of orders){let q=Array(l+1).fill(0);q[0]=p-1;q[l]=1;const g=gcd(f,q);if(g.length!==1)bad.push([l,g.length-1])}
return {p,im,n,candidateCount:orders.length,maxOrder:orders.at(-1),orders,bad,fp:vals.slice(0,3),validationPoints:[257,333,658],poly:f}
}
const result=run(E,p,469);
if(pairs!==91||result.candidateCount!==127||result.maxOrder!==357||result.bad.length!==0||String(result.fp)!=="1008,625,284")throw Error("certificate failure");
console.log(JSON.stringify(result));
