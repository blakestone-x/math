// 2982. Integer-grid arithmetic adapted from 2928 (sources.md).
// In particular sq([0,0]) is literal zero. Node 20+, standard library.
const assert=require("node:assert/strict");
const S=1<<24,U=[S,S], SB=BigInt(S);
const safe=x=>{assert(Number.isSafeInteger(x));return x;};
const dc=(a,b)=>{
 safe(a);safe(b);assert(b>0);let q=Math.floor(a/b);
 for(;;){
  const up=(q+1)*b,low=q*b;
  if(!Number.isSafeInteger(up)||!Number.isSafeInteger(low)){
    const A=BigInt(a),B=BigInt(b);let r=A/B;if(A<0n&&A%B!==0n)r--;return safe(Number(r));
  }
  if(up<=a){q++;continue;}if(low>a){q--;continue;}return q;
 }
};
const uc=(a,b)=>-dc(-a,b);
const pt=x=>[x,x], num=(a,b=1)=>[dc(a*S,b),uc(a*S,b)];
const add=(a,b)=>[safe(a[0]+b[0]),safe(a[1]+b[1])],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const bounds=(p)=>{
 let l=Math.min(...p),h=Math.max(...p);
 return [dc(l,S),uc(h,S)];
};
function Bfloor(p){let q=p/SB; if(p<0n&&p%SB!==0n)q--;return safe(Number(q));}
function mul(a,b){
 let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];
 if(p.every(Number.isSafeInteger))return bounds(p);
 const pp=[BigInt(a[0])*BigInt(b[0]),BigInt(a[0])*BigInt(b[1]),BigInt(a[1])*BigInt(b[0]),BigInt(a[1])*BigInt(b[1])];
 let l=pp[0],r=pp[0];for(const e of pp){if(e<l)l=e;if(e>r)r=e;}
 return [Bfloor(l),-Bfloor(-r)];
}
const times=(a,k,d=1)=>k>=0?[dc(safe(a[0]*k),d),uc(safe(a[1]*k),d)]:neg(times(a,-k,d));
function div(a,b){
 if(b[1]<0)return neg(div(a,neg(b)));
 assert(b[0]>0);
 return mul(a,[dc(S*S,b[1]),uc(S*S,b[0])]);
}
const clip=(a,b)=>[Math.max(a[0],b[0]),Math.min(a[1],b[1])],bad=a=>a[0]>a[1];
function sq(a){
 if(a[1]<0)return sq(neg(a));
 if(a[0]<0)return [0,sq(pt(Math.max(-a[0],a[1])))[1]];
 return mul(a,a);
}
function sqrt1(a){
 if(a<=0)return [0,0];
 const p=a*S;let r=Math.floor(Math.sqrt(p));
 if(Number.isSafeInteger(p)){
  while(r*r>p)r--;
  while((r+1)*(r+1)<=p)r++;
  return [r,r+(r*r!==p)];
 }
 const P=BigInt(a)*SB;
 while(BigInt(r)*BigInt(r)>P)r--;
 while(BigInt(r+1)*BigInt(r+1)<=P)r++;
 return [r,r+(BigInt(r)*BigInt(r)!==P)];
}
function rt(a){assert(a[1]>=0);return [sqrt1(a[0])[0],sqrt1(a[1])[1]];}
const dd=(a,b)=>add(sq(sub(a[0],b[0])),sq(sub(a[1],b[1])));
function rankPlain(M){
 const p=M.slice().sort((a,b)=>a[1]-b[1]);
 let k=0,r=-1;
 for(const z of p)if(z[0]>r){k++;r=z[1];}
 return k;
}

const lohi=(a,b,c,d)=>[num(a,b)[0],num(c,d)[1]];


function profile([D,u,v,h],raw=false){
 const d2=sq(D),sigma=sub(D,U),x2=mul(D,sigma),r=times(x2,1,4);
 if(!raw&&mul(d2,add(U,h))[0]>2*S)return null;
 const m=sub(rt(sub(d2,r)),rt(sub(U,r)));
 const m2=sq(m),s=rt(times(mul(sigma,add(times(D,3),U)),1,4));
 const b=times(D,1,2),off=div(sub(U,m2),times(D,2)),rise=div(mul(m,rt(x2)),times(D,2));
 const P=[[b,pt(0)],[neg(b),pt(0)],[num(1,2),s],[num(-1,2),s],[off,rise],[neg(off),rise]];
 const A=[u,v],B=[sub(u,mul(D,h)),sub(v,mul(D,rt(sub(U,sq(h)))))];
 const cross=(Z,T)=>raw?dd(Z,T):clip(dd(Z,T),[0,S]);
 const a=P.map(T=>cross(A,T)),bet=P.map(T=>cross(B,T));
 if(a.some(bad)||bet.some(bad))return null;
 const [a0,a1,a2,a3,a4,a5]=a,[b0,b1,b2,b3,b4,b5]=bet;
 const small=div(add(sigma,m2),D),V2=sq(times(off,2));
 const E=[a0,a3,b0,b1],F=[a4,b4,b5],K=[a1,b2,b3];
 const tail=[a2],unit=[U],top=[d2],head=[[m2],[small]];
 // Each column is a squared label; a bucket is NOT an equality test.
 const rows=[
   [...head,[x2,a2],F,E,[V2],[a5],[U,...K],top],
   [...head,[x2],tail,F,E,[V2,a5],K,unit,top],
   [...head,[x2],[b5],[a2,a3,b1],[a4,a5,b4],[a0,a1,b0,b3],[V2],[U,b2],top],
   [...head,[x2],tail,F,E,[a5],[V2,...K],unit,top]
 ];
 const list=rows[0].flat();
 return {rows,list,A,B,P,heightOK:B[1][1]<0&&v[0]>s[1]};
}
function hulls(groups){
 return groups.map(G=>[Math.min(...G.map(t=>t[0])),Math.max(...G.map(t=>t[1]))]);
}
function ordered(groups){
 const G=hulls(groups);
 return G.every((a,i)=>!i||a[0]>G[i-1][1]);
}
function search(){
 // Cover the full four-dimensional closed rectangle. Never drop unresolved cells.
 const V=[lohi(21,20,4,3),lohi(-1,2,1,2),[-S,S],lohi(1,8,1,1)],Q=[[V,0]];
 let boxes=0,geometry=0,rank=0,depth=0;
 const forced=[0,0,0,0];
 while(Q.length){
   let [t,d]=Q.pop();depth=Math.max(depth,d);boxes++;
   let q=profile(t);
   if(!q){geometry++;continue;}
   if(rankPlain(q.list)>=11){rank++;continue;}
   if(q.heightOK){
      const k=q.rows.findIndex(ordered);
      if(k>=0){forced[k]++;continue;}
   }
   let widths=t.map(([a,b],i)=>(b-a)*(i?1:4)),i=widths.indexOf(Math.max(...widths)),j=dc(t[i][0]+t[i][1],2);
   assert(d<85&&t[i][1]-t[i][0]>=2,"unresolved box "+JSON.stringify(t));
   let l=t.slice(),r=t.slice();l[i]=[t[i][0],j];r[i]=[j,t[i][1]];Q.push([l,d+1],[r,d+1]);
 }
 assert.equal(boxes,2*(geometry+rank+forced.reduce((a,b)=>a+b,0))-1);
 assert(forced.every(n=>n>0));
 console.log("boxes",boxes,"depth",depth,"geometry",geometry,"rank",rank,"rigid I-II-III-IV",forced.join("/"),"open 0");
}
function rootChart(t,k){
 const t2=sq(t),D=div(U,sub(U,times(t2,4))),R=div(D,times(rt(sub(U,t2)),2));
 const m2=sq(sub(mul(D,rt(sub(U,t2))),rt(sub(U,mul(sq(D),t2)))));
 const T=times(mul(sq(R),add(U,mul(t,sub(num(3),times(t2,4))))),2);
 const lam=div(sub(U,m2),sq(D)),V2=sq(mul(lam,D));
 const f=[
   sub(mul(t,sub(num(3),times(t2,4))),num(1,2)),
   sub(add(m2,mul(lam,T)),V2),
   sub(times(mul(sq(R),add(U,mul(t,add(num(5),mul(t2,sub(times(t2,16),num(20))))))),2),U),
   sub(T,V2)
 ][k];
 const u=k===2?pt(0):mul(D,t),v=mul(R,add(t,k===2?U:sub(U,times(t2,2))));
 return {f,box:[D,u,v,t]};
}
function controls(){
 // Independent fixed rational intervals for scalar roots, in units of 1/10000.
 const windows=[1736,1664,1423,1385];
 for(let k=0;k<4;k++){
   let l=windows[k],L=num(l,10000),H=num(l+1,10000);
   assert(rootChart(L,k).f[1]<0&&rootChart(H,k).f[0]>0);
   const box=rootChart([L[0],H[1]],k).box;
   assert(box[0][0]>num(21,20)[1]&&box[0][1]<num(4,3)[0]&&box[3][0]>S/8);
   const q=profile(box,true),row=q.rows[k];
   assert(q.heightOK&&ordered(row));
   const points=q.P.concat([q.A,q.B]);
   for(let i=0;i<points.length;i++)for(let j=0;j<i;j++)assert(dd(points[i],points[j])[0]>0);
   let G=hulls(row);
   const unitIndex=k===0?7:8;
   assert(G[unitIndex-1][1]<S);
   for(const bucket of row)assert(Math.max(...bucket.map(z=>z[0]))<=Math.min(...bucket.map(z=>z[1])));
   console.log("profile",k+1,"strict bracket",l,l+1,"/10000","lengths",row.length);
 }
 const z=profile([num(108,100),num(135,1000),num(59,100),num(1,4)],true);
 assert(z&&z.list.slice(0,-1).every(e=>e[1]<=S)&&rankPlain(z.list)===18);
 console.log("ordinary witness: 18 lengths");
 const fake=profile([113686,19717,64249,17365].map(a=>num(a,100000)),true);
 assert(fake.heightOK&&ordered(fake.rows[0])&&rankPlain(fake.list)===18);
 assert(fake.list.slice(0,-1).every(e=>e[0]>0&&e[1]<=S));
 console.log("separated I buckets alone do not imply equality: 18 lengths");
}
controls();search();