const dot=(a,b)=>a[0]*b[0]+a[1]*b[1],sub=(a,b)=>a.map((x,i)=>x-b[i]),cross=(a,b)=>a[0]*b[1]-a[1]*b[0],sq=a=>dot(a,a);
const V=[];
for(let i=-2;
i<=2;
i++)for(let j=-2;
j<=2;
j++)V.push([BigInt(i),BigInt(j)]);

function rad2(A,B,C){let ab=sub(B,A),ac=sub(C,A),bc=sub(C,B),det=cross(ab,ac);
if(!det)throw Error('deg');
return [sq(ab)*sq(ac)*sq(bc),4n*det*det]}
let tris=0,pairs=0;
for(let i=0;
i<V.length;
i++)for(let j=i+1;
j<V.length;
j++)for(let k=j+1;
k<V.length;
k++){let A=V[i],B=V[j],C=V[k],ab=sub(B,A),ac=sub(C,A),bc=sub(C,B);
if(dot(ab,ac)<=0n||dot(sub(A,B),bc)<=0n||dot(sub(A,C),sub(B,C))<=0n)continue;
let det=2n*cross(ab,ac);
if(!det)continue;
let O=[sq(ab)*ac[1]-sq(ac)*ab[1]+det*A[0],ab[0]*sq(ac)-ac[0]*sq(ab)+det*A[1]];
if(det<0n){det=-det;
O=O.map(x=>-x)}let D=10n*det;
let scaled=[A,B,C].map(v=>v.map(x=>x*D));
O=O.map(x=>x*10n);
let S2=rad2(...scaled);
for(let a=0;
a<3;
a++){let U=scaled[a],W=scaled[(a+1)%3];
for(let j=1n;
j<=9n;
j++){let Q=U.map((x,l)=>(x*(10n-j)+W[l]*j)/10n);
let r=rad2(O,U,Q),s=rad2(O,Q,W);
if(r[0]*s[1]!==s[0]*r[1])throw Error('radii');
if(4n*r[0]*S2[1]<S2[0]*r[1])throw Error('small');
pairs++}}tris++}console.log({tris,pairs});

