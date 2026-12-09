"use strict";
// Four reflected scarce-novelty rows: exact directed phase cover + finite extension.
const F=10n**27n,Z=[0n,0n],I=[F,F],T=[2n*F,2n*F],H=[F/2n,F/2n];
const flo=(n,d)=>{if(d<0n)return flo(-n,-d);return n>=0n?n/d:-((-n+d-1n)/d);},cei=(n,d)=>-flo(-n,d);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const min=x=>x.reduce((a,b)=>a<b?a:b),max=x=>x.reduce((a,b)=>a>b?a:b),valid=x=>x[0]<=0n&&x[1]>=0n;
const meets=(x,y)=>x[0]<=y[1]&&y[0]<=x[1];
const mul=(a,b)=>{let t=a.flatMap(x=>b.map(y=>x*y));return [flo(min(t),F),cei(max(t),F)];};
const dvi=(a,b)=>{if(valid(b))throw Error("zero denominator");return [min(a.flatMap(x=>b.map(y=>flo(x*F,y)))),max(a.flatMap(x=>b.map(y=>cei(x*F,y))))];};
const dvd=(r,n)=>[flo(r[0],n),cei(r[1],n)];
const sq=x=>{let a=mul(x,x);return valid(x)?[0n,a[1]]:a;};
function isqrt(x){if(x<0n)throw Error("sqrt negative");if(x===0n)return 0n;let z=1n<<BigInt(Math.ceil(x.toString(2).length/2));while(true){let y=(z+x/z)/2n;if(y>=z)return z;z=y;}}
function sqrt(r){let lo=isqrt((r[0]>0n?r[0]:0n)*F),hi=isqrt(r[1]*F);if(hi*hi!==r[1]*F)hi++;return [lo,hi];}
const cache=new Map();
function trig(p){
 if(cache.has(p))return cache.get(p);
 const x=[p,p],x2=sq(x);
 let c=I,s=x,tc=I,ts=x,upper;
 for(let k=1n;k<=14n;k++){
   tc=dvd(mul(tc,x2),(2n*k-1n)*(2n*k));ts=dvd(mul(ts,x2),(2n*k)*(2n*k+1n));
   c=k%2n?sub(c,tc):add(c,tc);s=k%2n?sub(s,ts):add(s,ts);
   if(k===13n)upper=[c[0],s[0]];
 }
 const r=[[upper[0],c[1]],[upper[1],s[1]]];cache.set(p,r);return r;
}
function point(x){const p=trig(x[0]),q=trig(x[1]);return [[q[0][0],p[0][1]],[p[1][0],q[1][1]]];}
const cap=22n*F/21n+1n, clip=x=>[x[0],x[1]<cap?x[1]:cap];
const V=(x,y)=>[sub(x[0],y[0]),sub(x[1],y[1])], norm=x=>add(sq(x[0]),sq(x[1]));
const det=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const S=p=>sub(T,mul(T,p[0]));
const profs=[[0,1,4,5],[1,4,3,5],[4,1,3,5],[4,2,3,5]];
// Fixed boxes centered at given rational angles; plus/minus 10^-9.
const cs=[[260624213984n,448798950513n],[232041623598n,402764963587n],[194870985110n,503023109076n],[255787861653n,339090686443n]];
const box=cs.map(z=>z.map(x=>[(x-1000n)*(F/10n**12n),(x+1000n)*(F/10n**12n)]));
function support(a,b,q){
 const c=clip(add(a,b)),d=clip(add(a,add(a,b))), ph=point(dvd(d,2n)), bh=point(dvd(b,2n));
 const x=[sub(H,ph[1]),sub(H,bh[1]),add(H,bh[1]),add(H,ph[1])];
 const K=sub(I,sq(x[3]));if(K[1]<0n)return null;
 const h=sqrt(K), yO=sub(h,ph[0]), yInner=add(yO,bh[0]);
 const y=[h,yInner,yInner,h];
 const vals=x.map((x,i)=>add(sq(x),sq(y[i])));
 const old=[S(point(a)),S(point(b)),S(point(c)),S(point(d)),vals[q.indexOf(4)],I];
 const R=add(sq(H),sq(yO)), C=[[Z,Z],[I,Z],[H,yO],...x.map((v,i)=>[v,y[i]])];
 return {d,ph,bh,x,y,vals,old,R,C};
}
function phase(id){
 const q=profs[id],goal=box[id];
 let todo=[[[0n,35n*F/100n],[0n,105n*F/100n],0]],all=0,closed=0,enclosed=0,deep=0;
 while(todo.length){
   const [a,b,l]=todo.pop(),d=add(add(a,a),b);all++;deep=Math.max(deep,l);
   if(b[1]<=a[0]||d[1]<=F/2n||21n*d[0]>=22n*F){closed++;continue;}
   const M=support(a,b,q);if(!M){closed++;continue;}
   if(!valid(sub(M.vals[0],sub(I,mul(T,M.ph[1]))))){throw Error("dependency error");}
   let fail=false;
   for(let i=0;i<3;i++)if(q[i]!==4){
     // For the near slot use its sharper reflected form, algebraically exact.
     const v=i===0?sub(I,mul(T,M.ph[1])):M.vals[i];
     if(!meets(v,M.old[q[i]])){fail=true;break;}
   }
   if(fail){closed++;continue;}
   if([a,b].every(([l,h],j)=>l>=goal[j][0]&&h<=goal[j][1])){enclosed++;continue;}
   if(l>=82||all>500000)throw Error("unclosed phase ["+[id,a,b,l]+"]");
   if(a[1]-a[0]>b[1]-b[0]){
      let t=(a[0]+a[1])/2n;todo.push([[a[0],t],b,l+1],[[t,a[1]],b,l+1]);
   }else{
      let t=(b[0]+b[1])/2n;todo.push([a,[b[0],t],l+1],[a,[t,b[1]],l+1]);
   }
 }
 console.log("phase",id,"cells/depth/excluded/enclosed",all,deep,closed,enclosed);
}
function ext(id){
 const q=profs[id],M=support(...box[id],q),{old,R,C}=M;
 if(!M)throw Error("invalid fixed neighborhood");
 const TR=[];
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)for(let k=j+1;k<7;k++)TR.push([i,j,k]);
 const refTag=(i,j)=>{
   if(j<i)[i,j]=[j,i];
   if(i===0&&j===1)return 5;
   if(i<2&&j===2)return 6;
   if(i===0)return q[j-3];
   if(i===1)return q[6-j];
   if(i===2)return 5;
   return [[-1,0,2,3],[-1,-1,1,2],[-1,-1,-1,0]][i-3][j-3];
 };
 const dist=(a,b)=>norm(V(a,b));
 let reflMin=[];
 for(let r=0;r<7;r++){
   let K=[];
   for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)if(i!==r&&j!==r)
     K.push(4n*sq(det(V(C[j],C[i]),V(C[r],C[i])))[0]);
   reflMin[r]=min(K);
   if(reflMin[r]<=0n)throw Error("near-reference geometry not separated");
 }
 const mdl=old.map((x,i)=>i).filter(i=>meets(old[i],R));
 const modes=[...mdl,-1]; // -1: R is distinct, although its enclosure may meet one label.
 const explicit=old.concat([R]);
 const shortCap=min(explicit.map(x=>x[0]));
 function isNearRule(ds){
  for(let r=0;r<7;r++){
   const eps=ds[r][1];
   if(eps>=shortCap||eps>=reflMin[r])continue;
   let done=true;
   for(let m of modes){
    const val=m<0?explicit:old,good=[];
    for(let j=0;j<7;j++)if(j!==r&&ds[j][0]>eps){
     let tag=refTag(r,j);if(m>=0&&tag===6)tag=m;
     if(val.some((B,t)=>t!==tag&&meets(ds[j],B)))continue;
     good.push([tag,ds[j]]);
    }
    if(m>=0){
      if(good.some(([j,d],k)=>good.slice(k+1).some(([q,e])=>j!==q&&meets(d,e)))){done=false;break;}
      const counts=Array(6).fill(0);for(let [t] of good)counts[t]++;
      if(good.length-Math.max(...counts)<2){done=false;break;}
    }else if(good.length<2){done=false;break;}
   }
   if(done)return true;
  }
  return false;
 }
 function unknown(ds,above=-1n){
   const es=ds.concat([R]).filter(x=>x[0]>above&&!old.some(B=>meets(x,B)));
   es.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);
   let hi=-1n,out=0;
   for(let E of es)if(E[0]>hi){hi=E[1];out++;}
   return out;
 }
 const N=C.map(norm),stat=[0,0,0,0,0],remain=[];
 for(let tr of TR){
   const [i,j,k]=tr,A=V(C[j],C[i]),B=V(C[k],C[i]);
   const D=mul(T,det(A,B));if(valid(D))throw Error("unsupported collinear geometry");
   const u=sub(N[j],N[i]),v=sub(N[k],N[i]);
   function test(l,m,n){
      stat[0]++;
      // Known incidence rules that identically recover a reference point.
      if(l!==6&&C.some((_,g)=>tr.every((t,s)=>g!==t&&refTag(g,t)===[l,m,n][s]))){stat[1]++;return;}
      const x=l===6?u:add(u,sub(old[l],old[m])),y=l===6?v:add(v,sub(old[l],old[n]));
      const P=[dvi(sub(mul(x,B[1]),mul(y,A[1])),D),dvi(sub(mul(A[0],y),mul(B[0],x)),D)];
      const ds=C.map(Q=>dist(P,Q));
      if(ds.some(v=>v[0]>F)){stat[2]++;return;}
      if(unknown(ds)>2){stat[3]++;return;}
      if(isNearRule(ds)){stat[4]++;return;}
      remain.push([P,ds,tr,[l,m,n]]);
   }
   for(let l=0;l<6;l++)for(let m=0;m<6;m++)for(let n=0;n<6;n++)test(l,m,n);
   test(6,6,6); // circumcenter rule; all RHS distance differences are zero
 }
 if(remain.length){
   const widths=[0,1].map(i=>max(remain.map(r=>r[0][i][1]))-min(remain.map(r=>r[0][i][0])));
   const diam=cei(widths[0]*widths[0]+widths[1]*widths[1],F);
   if(diam>=shortCap||remain.some(r=>unknown(r[1],diam)<2))throw Error("non-closed residual cluster "+id+" "+remain.length+" "+JSON.stringify(remain.map(r=>r.slice(2))));
   console.log("row",id,"cluster diameter squared upward numerator over 10^27:",String(diam));
 }
 console.log("extension",id,"rules/known-alias/diameter/unknown-budget/near-alias/residual",...stat,remain.length);
}
for(let id=0;id<4;id++){phase(id);ext(id);}
