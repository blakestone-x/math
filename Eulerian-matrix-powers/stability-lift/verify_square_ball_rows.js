'use strict';
// Usage: node verify_square_ball_rows.js 1251 1264 1408
//        node verify_square_ball_rows.js --check
// Every table coefficient and every counted sign is certified by integer
// dyadic enclosures. Unresolved sample signs NEVER imply root counts.

function bits(x){let y=x<0n?-x:x;if(!y)return 0;let s=y.toString(16);return 4*(s.length-1)+(32-Math.clz32(parseInt(s.charAt(0),16)))}
function down(x,k){return x>>BigInt(k)}
function up(x,k){return -((-x)>>BigInt(k))}
function norm(a,p){let k=Math.max(bits(a.l),bits(a.h))-p;if(k<=0)return a;return {l:down(a.l,k),h:up(a.h,k),e:a.e+k}}
const ZERO={l:0n,h:0n,e:0}, ONE={l:1n,h:1n,e:0};
function plus(a,b,p){if(!a.l&&!a.h)return b;if(!b.l&&!b.h)return a;let E=Math.max(a.e,b.e);return norm({l:down(a.l,E-a.e)+down(b.l,E-b.e),h:up(a.h,E-a.e)+up(b.h,E-b.e),e:E},p)}
function sub(a,b,p){return plus(a,{l:-b.h,h:-b.l,e:b.e},p)}
function scale(a,m,e){return {l:a.l*m,h:a.h*m,e:a.e+e}}
function mulpos(a,b,p){return norm({l:a.l*b.l,h:a.h*b.h,e:a.e+b.e},p)}
function rows(n,P){let A=[[{...ONE,b:1}]];for(let s=1;s<=n;s++){let prev=A[s-1],v=[ZERO];for(let j=1;j<=s;j++){let u=scale(prev[j-1],BigInt(s-j+1),0),w=j<s?scale(prev[j],BigInt(j),0):ZERO;let z=plus(u,w,P);v[j]={...z,b:z.e+bits(z.h)}}A.push(v)}return A}
function square(A,n,P){let E=Array(n).fill(0);for(let k=1;k<=n;k++){let u=A[n][k],v=A[k];for(let j=1;j<=k;j++){let e=u.b+v[j].b-P;if(e>E[j-1])E[j-1]=e}}let lo=Array(n).fill(0n),hi=Array(n).fill(0n),skip=Array(n).fill(0);
 for(let k=1;k<=n;k++){let u=A[n][k],row=A[k];for(let j=1;j<=k;j++){let v=row[j],e=E[j-1];if(u.b+v.b<=e){skip[j-1]++;continue;}let s=e-u.e-v.e;lo[j-1]+=down(u.l*v.l,s);hi[j-1]+=up(u.h*v.h,s)}}
 let out=lo.map((l,i)=>norm({l,h:hi[i]+BigInt(skip[i]),e:E[i]},P));out.skippedProducts=skip.reduce((x,y)=>x+y,0);return out}
function cmp(x,e,y,f){if(e>=f){x<<=BigInt(e-f)}else{y<<=BigInt(f-e)}return x>y?1:x<y?-1:0}
function markLC(a){for(let j=0;j<a.length;j++){if(a[j].l<=0n)return false;if(j>0&&j+1<a.length){let [b,c,d]=[a[j-1],a[j],a[j+1]];if(cmp(c.l*c.l,2*c.e,b.h*d.h,b.e+d.e)<0)return false;}}return true}
function mode(a,m,e,L,R){let n=a.length;while(L+1<n&&cmp(a[L+1].l*m,a[L+1].e+e,a[L].h,a[L].e)>=0)L++;R=Math.max(L,R);while(R+1<n&&cmp(a[R+1].h*m,a[R+1].e+e,a[R].l,a[R].e)>=0)R++;return [L,R]}
function bpow(m,e,j,p){let a=ONE,b=norm({l:m,h:m,e},p);while(j){if(j&1)a=mulpos(a,b,p);j>>=1;if(j)b=mulpos(b,b,p)}return a}
function fastSub(a,b,m,e,p){let x=b.e+e,q=Math.max(a.e,x);return norm({l:down(a.l,q-a.e)-up(b.h*m,q-x),h:up(a.h,q-a.e)-down(b.l*m,q-x),e:q},p)}
function evaluate(a,l,r,m,e,p){let y=a[r];for(let i=r-1;i>=l;i--)y=fastSub(a[i],y,m,e,p);return y}
function sgn(a){return a.l>0n?1:a.h<0n?-1:0}
function win(a,l,r,m,e,p){let t=l>0?l-1:l,d=r+1<a.length?r+1:r;
 let y=evaluate(a,l,r,m,e,p);if(l&1)y={l:-y.h,h:-y.l,e:y.e};if(t<l)y=scale(y,m,e);
 let s=sgn(y);if(!s)return 0;
 if(t<l&&((t&1)?-1:1)!==s){
   let z={l:0n,h:a[t].h,e:a[t].e};
   if(s>0)y=sub(y,z,p);else y=plus(y,z,p);
 }
 if(d>r&&((d&1)?-1:1)!==s){
   let z=mulpos({l:0n,h:a[d].h,e:a[d].e},bpow(m,e,d-t,p),p);
   if(s>0)y=sub(y,z,p);else y=plus(y,z,p);
 }
 return sgn(y)===s?s:0;
}
function lg(a){let b=bits(a.l),e=Math.max(0,b-52);return e+a.e+Math.log2(Number(a.l>>BigInt(e)))}
function point(m,e){if(!Number.isSafeInteger(m)||m<=0||!Number.isSafeInteger(e))throw Error('bad dyadic point');while((m&1)===0){m>>=1;e++}let k=32-Math.clz32(m);return {m,e,E:e+k,D:m/2**k,key:m+':'+e}}
function compare(a,b){return a.E-b.E||a.D-b.D}
function sparse(A,P,refmax=4,onSign=null){
 let n=A.length,deg=n-1;if(deg===0)return {roots:0,tried:0,strict:0,lc:true};let LC=markLC(A),K=new Map(),presets=[];
 if(A.some(a=>a.l<=0n))throw Error('increase coefficient precision before deriving hints');
 let ps=[Math.min(64,P)];while(ps.at(-1)<P)ps.push(Math.min(P,ps.at(-1)*2));
 let C=ps.map(p=>A.map(a=>norm(a,p)));
 let tried=0,strict=0,full=0,steps=0,prec={};
 let last=null,left=0,right=0,prev=1,ns=0;
 function signAt(z){
  if(last&&compare(z,last)<0){left=right=0;prev=1;ns=0;}last=z;ns++;tried++;
  let m=BigInt(z.m),e=z.e;
  if(LC)[left,right]=mode(A,m,e,left,right);
  let rad=ns%16===0?Math.max(1,prev>>1):prev,s=0,i=0;
  if(LC)for(;rad<n;rad*=2){let l=Math.max(0,left-rad),r=Math.min(deg,right+rad);
   if(l===0&&r===deg)break;
   let want=Math.max(64,2*(r-l+1));
   i=ps.findIndex(z=>z>=want);if(i<0)i=ps.length-1;
   for(let b=i;b<ps.length;b++){steps+=r-l+1;s=win(C[b],l,r,m,e,ps[b]);if(s){i=b;break}}
   if(s){prev=rad;break}
  }
  if(!s){full++;for(i=0;i<ps.length;i++){steps+=n;s=sgn(evaluate(C[i],0,deg,m,e,ps[i]));if(s)break}}
  if(s){strict++;prec[ps[i]]=(prec[ps[i]]??0)+1;if(onSign)onSign(m,e,s);}
  return s;
 }
 function add(z){if(!K.has(z.key)){z.s=signAt(z);K.set(z.key,z)}}
 function sorted(){return [...K.values()].filter(x=>x.s).sort(compare)}
 let finish=(deg&1)?-1:1;
 function roots(s){let r=0,v=1;for(let x of s)if(x.s!==v){v=x.s;r++}if(v!==finish)r++;return r}
 for(let j=1;j<deg;j++){let q=(lg(A[j-1])-lg(A[j+1]))/2,e=Math.floor(q)-19,m=Math.round(2**(q-e));presets.push(point(m,e))}
 for(let z of presets.sort(compare))add(z);
 let L=sorted(), first=roots(L),h={first};
 for(let pass=0;pass<=refmax&&roots(L)!==deg;pass++){let c=0,select=pass===0,f=2**Math.max(0,pass-1);
   for(let o=-2*n-8;o<=2*n+8;o++){let target=f*(2+Math.floor(3*n/(1+o*o))),b=0;while(2**b<target)b++;
    for(let m=2**b;m<2**(b+1);m++){let z=point(m,o-b);
     if(select){while(c<L.length&&compare(L[c],z)<0)c++;if((c?L[c-1].s:1)!==(c<L.length?L[c].s:finish))continue;}
     add(z);
    }
   }
   L=sorted();h["pass"+pass]=roots(L);
 }
 return {roots:roots(L),tried,strict,lc:LC,steps,full,prec,h};
}

function refRows(n){let A=[[1n]];for(let r=1;r<=n;r++){let p=A[r-1],q=[0n];for(let j=1;j<=r;j++)q[j]=BigInt(r-j+1)*(p[j-1]??0n)+BigInt(j)*(p[j]??0n);A.push(q)}return A}
function refSquare(A,n){let v=Array(n).fill(0n);for(let k=1;k<=n;k++)for(let j=1;j<=k;j++)v[j-1]+=A[n][k]*A[k][j];return v}
function refSign(a,m,e){let y=a.at(-1);if(e>=0){m<<=BigInt(e);for(let j=a.length-2;j>=0;j--)y=a[j]-m*y;}else for(let j=a.length-2;j>=0;j--)y=(a[j]<<BigInt((-e)*(a.length-1-j)))-m*y;return y>0n?1:y<0n?-1:0}
function encloses(a,v){return cmp(a.l,a.e,v,0)<=0&&cmp(a.h,a.e,v,0)>=0}
function check(){
 const nmax=96,B=refRows(nmax),A=rows(nmax,48);
 let ac=0,qc=0,sig=0;
 for(let n=1;n<=nmax;n++){
  for(let j=1;j<=n;j++){if(!encloses(A[n][j],B[n][j]))throw Error('A coefficient outside');ac++}
  let v=refSquare(B,n),q=square(A,n,48);
  for(let j=0;j<n;j++){if(!encloses(q[j],v[j]))throw Error('square coefficient outside');qc++}
 }
 for(let n of [16,32,48,64,80,96,128]){
  let P=n+40,A=rows(n,P),q=square(A,n,P),v=refSquare(refRows(n),n);
  let z=sparse(q,P,1,(m,e,s)=>{if(s!==refSign(v,m,e))throw Error('bad sign');sig++});
  if(z.roots!==n-1)throw Error('incomplete check '+n);
 }
 return {ac,qc,sig,scope:'coefficients through 96 at P=48; signs at 7 rows through 128'};
}

if(process.argv[2]==='--check'){console.log(JSON.stringify(check()));}
else{
 const low=Number(process.argv[2]),high=Number(process.argv[3]),P=Number(process.argv[4]??(64*Math.ceil((high+128)/64)));
 if(![low,high,P].every(Number.isSafeInteger)||low<1||high<low||high>10000||P<32)throw Error('usage: low high precision, or --check');
 const A=rows(high,P);
 let fail=0;
 for(let n=low;n<=high;n++){
   const q=square(A,n,P);
   if(!encloses(q.at(-1),1n)||q[0].l<=0n)throw Error('wrong quotient normalization');
   const z=sparse(q,P,1);
   if(z.roots!==n-1)fail++;
   console.log(JSON.stringify({n,P,skippedProducts:q.skippedProducts,complete:z.roots===n-1,...z}));
 }
 if(fail)process.exitCode=1;
}
