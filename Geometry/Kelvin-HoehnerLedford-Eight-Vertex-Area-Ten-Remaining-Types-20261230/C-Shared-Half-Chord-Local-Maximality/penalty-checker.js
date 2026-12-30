
const O=1,Z=0; const buf=new ArrayBuffer(8),dv=new DataView(buf);
function bitUp(x){if(x===Infinity)return x;if(x===0)return Number.MIN_VALUE;if(!Number.isFinite(x))throw Error("nonfinite");dv.setFloat64(0,x,false);let h=dv.getUint32(0,false),l=dv.getUint32(4,false);if(x>0){if(l===0xffffffff){l=0;h++}else l++}else{if(l===0){l=0xffffffff;h--}else l--}dv.setUint32(0,h,false);dv.setUint32(4,l,false);return dv.getFloat64(0,false)}
function up(x){if(x===Infinity)return x;if(!Number.isFinite(x))throw Error('nonfinite');let y=x+Math.abs(x)*3.552713678800501e-15+Number.MIN_VALUE;return y>x?y:bitUp(x)}
function dn(x){return -up(-x)}
const I=x=>[x,x],one=I(1),two=I(2);
function add(a,b){return[dn(a[0]+b[0]),up(a[1]+b[1])]}
function neg(a){return[-a[1],-a[0]]}
function sub(a,b){return add(a,neg(b))}
function mul(a,b){let c=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return[dn(Math.min(...c)),up(Math.max(...c))]}
function div(a,b){if(b[0]<=0)throw Error("denominator");let c=[a[0]/b[0],a[0]/b[1],a[1]/b[0],a[1]/b[1]];return[dn(Math.min(...c)),up(Math.max(...c))]}
function sq(a){if(a[0]>=0)return[Math.max(0,dn(a[0]*a[0])),up(a[1]*a[1])];if(a[1]<=0)return sq(neg(a));return[0,up(Math.max(a[0]*a[0],a[1]*a[1]))]}
function R(n,d){return div(I(n),I(d))}

function sqrtI(a){let l=Math.max(0,a[0]),h=Math.max(0,a[1]);let lo=Math.sqrt(l),hi=Math.sqrt(h);while(sq(I(lo))[1]>l&&lo>0)lo=dn(lo);while(sq(I(hi))[0]<h)hi=up(hi);return[Math.max(0,lo),hi]}

const vecsub=(a,b)=>a.map((x,i)=>sub(x,b[i])),dot=(a,b)=>a.map((x,i)=>mul(x,b[i])).reduce(add,I(0)),cross=(a,b)=>[sub(mul(a[1],b[2]),mul(a[2],b[1])),sub(mul(a[2],b[0]),mul(a[0],b[2])),sub(mul(a[0],b[1]),mul(a[1],b[0]))],norm=a=>sqrtI(a.map(sq).reduce(add,I(0)));

const F=[[0,1,4],[0,1,7],[0,4,5],[0,5,6],[0,6,7],[1,2,4],[1,2,7],[2,3,4],[2,3,7],[3,4,5],[3,5,6],[3,6,7]],vecadd=(a,b)=>a.map((x,i)=>add(x,b[i])),scale=(a,k)=>a.map(x=>mul(x,k)),zero=[I(0),I(0),I(0)],sum=arr=>arr.reduce(add,I(0));
function matrix(X,RADIUS){let [x,y]=X,xx=sq(x),yy=sq(y),v=div(sub(one,xx),add(one,xx)),s=div(mul(two,x),add(one,xx)),u=div(sub(one,yy),add(one,yy)),r=div(mul(two,y),add(one,yy)),z=I(0);
let P0=[[r,z,neg(u)],[s,z,v],[neg(s),z,v],[neg(r),z,neg(u)],[z,neg(r),u],[z,neg(s),neg(v)],[z,s,neg(v)],[z,r,u]],B=[],P=[],D1=[],D2=[],radius=[-RADIUS,RADIUS],ids=[],Rvec=[];
for(let i=0;i<8;i++){let [a,b,c]=P0[i],q=i<4?[[c,z,neg(a)],[z,one,z]]:[[z,c,neg(b)],[one,z,z]];let w=zero,S=I(1);ids[i]=[];for(let j=0;j<2;j++){ids[i].push(B.length);B.push({i,v:q[j],kind:j});Rvec.push(cross(P0[i],q[j]));w=vecadd(w,scale(q[j],radius));S=sub(S,sq(radius));}
let L=sqrtI(S),il=div(one,L),il3=div(il,S);P[i]=vecadd(scale(P0[i],L),w);
for(let j=0;j<2;j++){let J=ids[i][j];D1[J]=vecadd(q[j],scale(P0[i],neg(mul(radius,il))));D2[J]=[];for(let k=0;k<2;k++){let K=ids[i][k],coeff=add(j===k?il:I(0),mul(j===k?sq(radius):mul(radius,radius),il3));D2[J][K]=scale(P0[i],neg(coeff))}}}
let support=Infinity,H=Array.from({length:16},()=>Array.from({length:16},()=>I(0)));
for(let face of F){let [i,j,k]=face,A=vecsub(P[j],P[i]),D=vecsub(P[k],P[i]),w=cross(A,D),l=norm(w),n=w.map(v=>div(v,l));let oth=P.map((p,k)=>face.includes(k)?null:dot(w,vecsub(p,P[i]))).filter(x=>x!==null);let ss=oth.every(d=>d[0]>0)?Math.min(...oth.map(d=>d[0])):oth.every(d=>d[1]<0)?Math.min(...oth.map(d=>-d[1])):-1;support=Math.min(support,ss);if(ss<=0)throw Error('support '+face);let T=B.map((b,L)=>{let T=i===b.i?D1[L]:zero,U=j===b.i?D1[L]:zero,V=k===b.i?D1[L]:zero;let a=vecsub(U,T),d=vecsub(V,T);return {a,d,w:vecadd(cross(a,D),cross(A,d))}});for(let q=0;q<16;q++)for(let r=0;r<=q;r++){let Tq=T[q],Tr=T[r],acc=D2[q]?.[r]||zero,Pi=B[q].i===i?acc:zero,Pj=B[q].i===j?acc:zero,Pk=B[q].i===k?acc:zero;let w2=vecadd(vecadd(cross(vecsub(Pj,Pi),D),cross(A,vecsub(Pk,Pi))),vecadd(cross(Tq.a,Tr.d),cross(Tr.a,Tq.d)));let v=mul(I(.5),add(div(sub(dot(Tq.w,Tr.w),mul(dot(n,Tq.w),dot(n,Tr.w))),l),dot(n,w2)));H[q][r]=add(H[q][r],v);if(q!==r)H[r][q]=H[q][r]}}
return {H,support,Rvec}}
function LDL(H){let n=H.length,A=H.map(r=>r.map(neg)),D=[];for(let k=0;k<n;k++){let d=A[k][k];if(d[0]<=0)throw Error('not certified pivot '+k+' '+d);D.push(d);for(let i=k+1;i<n;i++)for(let j=k+1;j<=i;j++){A[i][j]=sub(A[i][j],div(mul(A[i][k],A[j][k]),d));A[j][i]=A[i][j]}}return D}
let X=[[R(333008573856,1e12)[0],R(333008573864,1e12)[1]],[R(748665692316,1e12)[0],R(748665692324,1e12)[1]]];function check(radius,k=.25){let {H,support,Rvec}=matrix(X,radius);let J=H.map((row,i)=>row.map((v,j)=>sub(v,mul(I(k),dot(Rvec[i],Rvec[j])))));let D=LDL(J);return {radius,k,dimension:16,faces:F.length,pivots:D,minLower:Math.min(...D.map(x=>x[0])),support}};
console.log(JSON.stringify(check(R(3,10000)[1],.25)));