"use strict";
// 2598: exact dyadic interval replay. The active proof path always uses ten=true.
// The nine-slot path is retained for comparison with the public 2302 verifier.
function run2302(ten=false,maxDepth=20,stopAfter=Number.MAX_SAFE_INTEGER,levelSchedule=null,enablePopulation=true,sector=8,onlyControls=false){
 const Q=1n<<34n, lowN=ten?Q/65536n:Q/16384n,SIDE=ten?Q/256n:Q/128n;
 const floor=x=>x>>34n,ceil=x=>-((-x)>>34n),mx=(a,b)=>a>b?a:b,mn=(a,b)=>a<b?a:b;
 const z0=[0n,0n], one=[Q,Q], two=[2n*Q,2n*Q], qtr=[Q/4n,Q/4n], half=[Q/2n,Q/2n], low=[lowN,Q];
 const add=(x,y)=>[x[0]+y[0],x[1]+y[1]],sub=(x,y)=>[x[0]-y[1],x[1]-y[0]],neg=x=>[-x[1],-x[0]];
 const mul=(x,y)=>{let a=x[0]*y[0],b=x[0]*y[1],c=x[1]*y[0],d=x[1]*y[1];return[floor(mn(mn(a,b),mn(c,d))),ceil(mx(mx(a,b),mx(c,d)))];};
 const sq=x=>{let r=x[0]>0n?x[0]:x[1]<0n?-x[1]:0n,s=mx(x[1],-x[0]);return[floor(r*r),ceil(s*s)];};
 const inv=x=>{if(x[0]<=0n)throw Error('reciprocal');return[(Q*Q)/x[1],1n+(Q*Q)/x[0]];};
 const div=(x,y)=>mul(x,inv(y)),sdiv=(x,y)=>y[0]>0n?div(x,y):div(neg(x),neg(y));
 const root=x=>{if(x<=0n)return 0n;let n=x*Q,a=BigInt(Math.floor(Math.sqrt(Number(n))));while(a*a>n)a--;while((a+1n)*(a+1n)<=n)a++;return a;};
 const rt=x=>[root(x[0]),root(x[1])+1n],F=x=>rt(sub(one,mul(qtr,sq(x))));
 const plt=(a,b)=>a[1]<b[0], meet=(a,b)=>!plt(a,b)&&!plt(b,a);
 const cut=(a,b)=>{let l=mx(a[0],b[0]),h=mn(a[1],b[1]);return l<=h?[l,h]:null;};
 const padd=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],psub=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],pmul=(p,c)=>[mul(p[0],c),mul(p[1],c)];
 const rot=p=>[neg(p[1]),p[0]],norm=p=>add(sq(p[0]),sq(p[1])),dot=(a,b)=>add(mul(a[0],b[0]),mul(a[1],b[1]));
 const clamp=v=>mn(2n*Q,mx(-2n*Q,v)),cap=p=>p.map(x=>[clamp(x[0]),clamp(x[1])]);
 const hull=(a,b)=>[mn(a[0],b[0]),mx(a[1],b[1])];
 const maxLow=ten?8:7, required=ten?14:12, schedule=levelSchedule||[8,10,12,14];
 const count=[0,0,0,0,0,0], ext=Array(4).fill(0), fails=Array(4).fill(0), openByRank={}, sample=[];
 let total=0,stop=false,maxSeen=0,origSeven=0,stillSeven=0;
 const ri=Array(8).fill(0),rmiss=Array(8).fill(0),rsp=Array(8).fill(0),mjTry=Array(4).fill(0),mjFail=Array(4).fill(0),mjSurv=Array(4).fill(0),rsingle=Array(8).fill(0),rgraph=Array(8).fill(0),rd=[0,0,0],sevenSample=[];
 const indexSort=M=>M.map((_,i)=>i).sort((a,b)=>M[a][1]===M[b][1]?a-b:M[a][1]<M[b][1]?-1:1);
 const greedy=(M,ord)=>{let k=[];for(const i of ord)if(!k.length||plt(k.at(-1),M[i]))k.push(M[i]);return k;};
 function filter(M,ord){
  if(M.some(x=>x[1]<lowN||x[0]>Q))return 1;
  if(greedy(M,ord).length>maxLow)return 2;
  let D=Array(M.length).fill(0);
  for(const j of ord){
   for(const i of ord){
    if(i===j)break;
    if(!plt(M[i],M[j]))continue;
    let gap=1;
    if(M[i][1]>=0n)while(gap<maxLow&&(M[i][1]<<BigInt(2*gap))<M[j][0])gap++;
    D[j]=Math.max(D[j],D[i]+gap);
    if(D[j]>=maxLow)return 3;
   }
  }
  return 0;
 }
 function oldPopulation(A,k,dd,d){
  if(k.length<6||k[0][0]<=0n)return true;
  const known=[...k,one,dd],m=7-k.length;
  if(m&&d<10)return true;
  ++ext[m];
  if(!m){
   let B=psub(A[1],A[0]),D2=norm(B),D=rt(D2);
   if(D[0]<Q/256n)return true;
   let e=pmul(B,inv(D)),je=rot(e),n=0;
   for(const r of known)for(const t of known){
    let h=div(add(sub(r,t),D2),mul(two,D)),delta=sub(r,sq(h));
    if(delta[1]<0n)continue;
    let f=padd(A[0],pmul(e,h)),g=pmul(je,rt(delta));
    for(const u of [psub(f,g),padd(f,g)]){
     let W=cap(u),sure=A.slice(2).every(P=>known.some(q=>meet(q,norm(psub(W,P)))));
     if(sure&&++n>=12)return true;
    }
   }
   ++fails[m];return false;
  }
  let boxes=[],n=1;
  for(let i=0;i<3;i++){
   const u=i,v=(i+1)%3,w=(i+2)%3,P=A[u],Q0=A[v],R=A[w],delta=psub(Q0,P),t=norm(delta),d=rt(t);
   if(d[0]<Q/256n)return true;
   const e=pmul(delta,inv(d)),je=rot(e);
   function test(W,mask){
    W=cap(W);let missing=low;
    for(const j of [u,v,w,3,4,5,6]){
     let r=norm(psub(W,A[j]));
     if(!(mask&(1<<j))&&known.some(x=>meet(r,x)))continue;
     missing=cut(missing,r);if(!missing)return;
    }
    if(n>=12)return;
    for(let j=0;j<boxes.length;j++){
     const bx=hull(boxes[j][0],W[0]),by=hull(boxes[j][1],W[1]),dx=bx[1]-bx[0],dy=by[1]-by[0];
     if(add(sq([0n,dx]),sq([0n,dy]))[1]<lowN){boxes[j]=[bx,by];return;}
    }
    boxes.push(W);++n;
   }
   function line(foot,arg,mask){
    if(arg[1]<0n)return;let y=pmul(je,rt(arg));test(psub(foot,y),mask);test(padd(foot,y),mask);
   }
   for(const a of known){
    let x=dot(psub(R,pmul(padd(P,Q0),half)),e);
    line(psub(R,pmul(e,x)),sub(a,sq(x)),(1<<u)|(1<<v));
    for(const b of known){
     let h=div(add(t,sub(a,b)),mul(two,d));
     line(padd(P,pmul(e,h)),sub(a,sq(h)),i?1<<w:0);
    }
   }
  }
  if(n>=12)return true;++fails[m];return false;
 }
 function rankedOne(k,M,minsq,d){
   const profile=[];
   for(let p=0;p<8;p++){
    ri[p]++;
    let rr=[...k.slice(0,p),[minsq,Q],...k.slice(p),one], bad=false;
    for(let pass=0;pass<2;pass++){
     for(let i=1;i<9;i++){
      rr[i]=cut(rr[i],[rr[i-1][0],(rr[i-1][1]<<2n)]);
      if(!rr[i]){bad=true;break;}
     }
     if(bad)break;
     for(let i=7;i>=0;i--){
      rr[i]=cut(rr[i],[(rr[i+1][0]>>2n),rr[i+1][1]]);
      if(!rr[i]){bad=true;break;}
     }
     if(bad)break;
    }
    if(bad){rmiss[p]++;continue;}
    let missing=rr[p];const known=rr.filter((_,j)=>j!==p);
    for(const low0 of M){
     if(!known.some(q=>meet(low0,q))){
      missing=cut(missing,low0);if(!missing)break;
     }
    }
    if(missing)profile.push([p,missing, p===0?missing[0]:rr[0][0]]);
    else rmiss[p]++;
   }
   return profile;
  }
 function globalOne(A,k,dd,d,M,minsq=lowN){
  const rank=rankedOne(k,M,minsq,d);
  if(!rank.length)return false;
  const known=[...k,one,dd],B=[];
  let nReserve=0,cnt=0,npeak=0,dispatch=[0,0,0],lastChecked=0;
  const target=14,global=[rank.reduce((a,z)=>mn(a,z[2]),Q),Q],covers=[];
  minsq=global[0];
  function capOK(final=false){
    if(!final)return false;
    if(B.length+nReserve<target)return false;
    if(final || cnt-lastChecked>=8)lastChecked=cnt;

    let passed=false;
    const n=B.length, dd2=Array.from({length:n},()=>Array(n));
    const maxcolors=(V,v,minN)=>{
      const classes=[];
      // A class is pairwise impossible under the same missing interval.
      // One actual realization uses at most one formula from each class.
      for(const i of V){
        const pp=B[i][0];
        let dst=-1;
        for(let t=0;t<classes.length;t++){
          if(classes[t].every(j=>{
            let r=dd2[i][j];
            if(!r){r=norm(psub(pp,B[j][0]));dd2[i][j]=dd2[j][i]=r;}
            if(r[1]<minN||r[0]>dd[1])return true;
            return !meet(r,v)&&!known.some(q=>meet(q,r));
          })){dst=t;break;}
        }
        if(dst>=0)classes[dst].push(i);
        else if(classes.push([i])+nReserve>=target)return true;
      }
      return false;
    };
    for(const [p,v,minN] of rank){
      const E=[];
      for(let i=0;i<n;i++){
        if(B[i][2]<minN)continue;
        const ms=cut(v,B[i][1]);if(ms){E.push([ms[0],1,i],[ms[1],-1,i]);}
      }
      E.sort((a,b)=>a[0]===b[0]?b[1]-a[1]:a[0]<b[0]?-1:1);
      let ma=nReserve,hit=false;
      const active=new Set();
      for(let i=0;i<E.length;){
        const x=E[i][0];let end=i;
        while(end<E.length&&E[end][0]===x)end++;
        for(let j=i;j<end;j++)if(E[j][1]===1)active.add(E[j][2]);
        if(active.size+nReserve>ma)ma=active.size+nReserve;
        if(active.size+nReserve>=target && maxcolors(active,[x,x],minN)){hit=true;break;}
        for(let j=i;j<end;j++)if(E[j][1]===-1)active.delete(E[j][2]);
        if(end<E.length&&active.size+nReserve>=target&&maxcolors(active,[x,E[end][0]],minN)){hit=true;break;}
        i=end;
      }
      if(ma>npeak)npeak=ma;
      if(ma>=target)rsingle[p]++;
      if(hit){rsp[p]++;passed=true;}else if(ma>=target)rgraph[p]++;
    }
    return passed;
  }
  function test(P,forced,skip,mode,forceD=0){
    if (((forceD&44)&((forceD&44)-1)) || ((forceD&80)&((forceD&80)-1)))return;
    let x=cut(P[0],[-2n*Q,2n*Q]),y=cut(P[1],[-2n*Q,2n*Q]), ms=global, dm=forceD, upMin=dd[1];if(!x||!y)return;
    P=[x,y];
    for(let j=0;j<A.length;j++){
      let bit=1<<j;if(skip&bit)continue;
      let r=norm(psub(P,A[j]));if(r[1]<minsq||r[0]>dd[1])return;upMin=mn(upMin,r[1]);
      if(r[0]>Q){dm|=bit;const aa=dm&44,bb=dm&80;if((aa&(aa-1))||(bb&(bb-1)))return;}
      if(!(forced&bit)&&known.some(q=>meet(q,r)))continue;
      ms=cut(ms,r);if(!ms)return;
    }
    if(!rank.some(([_,v])=>meet(v,ms)))return;
    dispatch[mode]++;cnt++;
    for(let i=0;i<B.length;i++){
      const pp=B[i][0],ix=hull(P[0],pp[0]),iy=hull(P[1],pp[1]),dx=ix[1]-ix[0],dy=iy[1]-iy[0];
      if(dx*dx+dy*dy<minsq*Q){B[i]=[[ix,iy],hull(ms,B[i][1]),mx(upMin,B[i][2])];return;}
    }
    B.push([P,ms,upMin]);
  }
  for(let j=0;j<3;j++){
    const a=j,b=(j+1)%3,c=(j+2)%3,P=A[a],R=A[b],S=A[c],V=psub(R,P),d2=norm(V),d0=rt(d2);
    if(d0[0]<Q/1024n){rd[0]++;return true;}
    const e=pmul(V,inv(d0)),je=rot(e),id=inv(mul(two,d0)),ab=(1<<a)|(1<<b),cb=1<<c;
    const onBis=rank.some(([_,v])=>(v[1]<<2n)>=d2[0]);
    const hh=dot(psub(pmul(padd(P,R),half),S),e),foot0=padd(S,pmul(e,hh)),sqh=sq(hh);
    for(const x of known){
       if(onBis){
        const r0=sub(x,sqh);
        if(r0[1]>=0n){
          const off=pmul(je,rt(r0));
          test(psub(foot0,off),ab,cb,1,x===dd?cb:0); test(padd(foot0,off),ab,cb,1,x===dd?cb:0);
          if(capOK())return true;
        }
       }
       for(const y of known){
        const h=mul(add(d2,sub(x,y)),id),arg=sub(x,sq(h));if(arg[1]<0n)continue;
        const off=pmul(je,rt(arg)),foot=padd(P,pmul(e,h)),dm=(x===dd?1<<a:0)|(y===dd?1<<b:0);
        // Match first pair always; other pairs require that X,Y were not both known.
        const force=j?cb:0;
        test(psub(foot,off),force,ab,0,dm);test(padd(foot,off),force,ab,0,dm);
        if(capOK())return true;
       }
    }
  }
  const X=A[0],Y=A[1],Z=A[2],w=Z[0];
  // Z_x<0 analytically in this chart; deference ensures no zero division.
  if(w[1]>=0n){nReserve++;}
  else {
   const ym=mul(half,add(X[1],Y[1]));
   const ang=sub(add(sq(w),sq(sub(Z[1],ym))),sq(sub(X[1],ym)));
   const px=sdiv(ang,mul(two,w));
   test([px,ym],7,0,2);
  }
  if(capOK(true))return true;
  if(B.length+nReserve>=target)rd[1]++;else rd[2]++;
  return false;
 }


 function rankProfiles(k,M,m,lower){
  const ans=[];
  function rec(I,p){
   if(I.length===m){
    let j=0;
    const rr=Array.from({length:8},(_,q)=>I.includes(q)?[lower,Q]:k[j++].slice());
    rr.push(one);
    for(let pass=0;pass<3;pass++){
     for(let t=1;t<9;t++){
       rr[t]=cut(rr[t],[rr[t-1][0],(rr[t-1][1]<<2n)]);
       if(!rr[t])return;
     }
     for(let t=7;t>=0;t--){
       rr[t]=cut(rr[t],[(rr[t+1][0]>>2n),rr[t+1][1]]);
       if(!rr[t])return;
     }
    }
    const known=rr.filter((_,i)=>!I.includes(i)), U=I.map(i=>rr[i]);
    const R=M.filter(r=>!known.some(a=>meet(r,a)));
    const Q0=contractMissing(U,R);
    if(Q0)ans.push([I.slice(),Q0,rr[0][0]]);
    return;
   }
   for(let j=p;j<=8-(m-I.length);j++)rec([...I,j],j+1);
  }
  rec([],0);
  return ans;
 }
 function contractMissing(U,R){
   U=U.map(u=>u.slice()); let change=true;
   while(change){
    change=false;
    for(let j=0;j<R.length;j++){
      const r=R[j], I=[];
      for(let i=0;i<U.length;i++)if(meet(U[i],r))I.push(i);
      if(!I.length)return null;
      if(I.length===1){
        const i=I[0], v=cut(U[i],r);
        if(v[0]!==U[i][0]||v[1]!==U[i][1]){U[i]=v;change=true;}
      }
    }
    for(let i=1;i<U.length;i++){
      if(U[i][0]<U[i-1][0]){U[i]=[U[i-1][0],U[i][1]];change=true;}
      if(U[i-1][1]>U[i][1]){U[i-1]=[U[i-1][0],U[i][1]];change=true;}
      if(U[i][0]>U[i][1]||U[i-1][0]>U[i-1][1])return null;
    }
   }
   if(R.length){
    const minH=R.reduce((v,a)=>mn(v,a[1]),Q),maxL=R.reduce((v,a)=>mx(v,a[0]),0n);
    U[0]=cut(U[0],[0n,minH]); U[U.length-1]=cut(U.at(-1),[maxL,Q]);
    if(!U[0]||!U.at(-1))return null;
    for(let i=0;i<R.length;i++){
     if(R[i][1]<U.at(-1)[0]&&U.length===2)U[0]=cut(U[0],R[i]);
     if(!U[0])return null;
     if(R[i][0]>U[0][1]&&U.length===2)U[1]=cut(U[1],R[i]);
     if(!U.at(-1))return null;
    }
   }
   return U;
 }
 function jointCapacity(B,reserve,charts,m){
  function sweep(boxes,j,want){
   const E=[];
   for(let i=0;i<boxes.length;i++){
    E.push([boxes[i][j][0],1,i],[boxes[i][j][1],-1,i]);
   }
   E.sort((a,b)=>a[0]===b[0]?b[1]-a[1]:a[0]<b[0]?-1:1);
   const current=new Set();
   for(let i=0;i<E.length;){
    const x=E[i][0];let n=i;
    while(n<E.length&&E[n][0]===x)n++;
    for(let k=i;k<n;k++)if(E[k][1]===1)current.add(E[k][2]);
    if(current.size>=want && (j+1===m || sweep([...current].map(i=>boxes[i]),j+1,want)))return true;
    for(let k=i;k<n;k++)if(E[k][1]===-1)current.delete(E[k][2]);
    i=n;
   }
   return false;
  }
  const want=14-reserve;
  if(want<=0)return true;
  if(B.length<want)return false;
  for(const [rank,U,minN] of charts){
   const boxes=[];
   for(const group of B){
    let qs=null;
    for(const [req0, minUpper] of group[1]){
      if(minUpper<minN)continue;
      const req=contractMissing(U,req0);
      if(req)qs=qs?qs.map((z,j)=>hull(z,req[j])):req;
    }
    if(qs)boxes.push(qs);
   }
   if(boxes.length>=want&&sweep(boxes,0,want)){mjSurv[m]++;return true;}
  }
  return false;
 }
 function newPopulation(A,k,dd,d,M,rankOnly=false){
  const m=8-k.length;if(m>3||k[0][0]<=0n||d<schedule[m])return true;
  const tight=k.map((v,j)=>cut(v,[Q>>BigInt(2*(8-j)),Q]));
  if(tight.some(v=>!v)){++fails[m];return false;}
  for(let i=k.length-2;i>=0;i--)for(let j=i+1;j<k.length;j++){
   const old=tight[i], exp=2**(2*(j-i+m));
   const lo=mx(old[0],(tight[j][0]>>BigInt(2*(j-i+m))));if(lo>old[1]){++fails[m];return false;}
   tight[i]=[lo,old[1]];
  }
  for(let j=1;j<k.length;j++)for(let i=0;i<j;i++){
   const old=tight[j], exp=2**(2*(j-i+m));
   const hi=mn(old[1],(tight[i][1]<<BigInt(2*(j-i+m))));if(hi<old[0]){++fails[m];return false;}
   tight[j]=[old[0],hi];
  }
  if(rankOnly)return tight;
  const nAnch=m?2*m+1:2,N=(1<<nAnch)-1,known=[...tight,one,dd],target=14;
  const charts=m>=2?rankProfiles(tight,M,m,lowN):[];
  if(m>=2){mjTry[m]++; if(!charts.length){mjFail[m]++;return false;}}
  const minN=m>=2?charts.reduce((v,z)=>mn(v,z[2]),Q):lowN;
  ++ext[m];
  let boxes=[],reserve=0;
  const fits=(final=false)=>m>=2?(final&&jointCapacity(boxes,reserve,charts,m)):boxes.length+reserve>=target;
  function test(P,omitted,eq,skip=0,forceD=0){
   if(fits())return;
   let x=cut(P[0],[-2n*Q,2n*Q]),y=cut(P[1],[-2n*Q,2n*Q]);if(!x||!y)return;
   P=[x,y];let req=[],group=low, dm=forceD,rMin=dd[1];
   if(((dm&44)&((dm&44)-1))||((dm&80)&((dm&80)-1)))return;
   for(let j=0;j<A.length;j++){
    const bit=1<<j;if(skip&bit)continue;
    let r=norm(psub(P,A[j]));
    if(r[1]<minN || r[0]>dd[1])return;rMin=mn(rMin,r[1]);
    if(r[0]>Q){dm|=bit;const aa=dm&44,bb=dm&80;if((aa&(aa-1))||(bb&(bb-1)))return;}
    if(!(omitted&bit)&&known.some(q=>meet(q,r)))continue;
    if(!m)return;
    r=cut(r,low);if(!r)return;
    if(eq&bit){group=cut(group,r);if(!group)return;}else req.push(r);
   }
   if(eq)req.push(group);
   req.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);
   let cnt=0,last=0n;for(const r of req)if(!cnt||last<r[0]){last=r[1];if(++cnt>m)return;}
   for(let j=0;j<boxes.length;j++){
    const old=m>=2?boxes[j][0]:boxes[j];
    const xx=hull(old[0],P[0]),yy=hull(old[1],P[1]),dx=xx[1]-xx[0],dy=yy[1]-yy[0];
    if((dx*dx+dy*dy)<minN*Q){
     if(m>=2)boxes[j]=[[xx,yy],[...boxes[j][1],[req,rMin]]];
     else boxes[j]=[xx,yy];
     return;
    }
   }
   boxes.push(m>=2?[P,[[req,rMin]]]:P);
  }
  const pairs=[];
  for(let a=0;a<nAnch;a++)for(let b=a+1;b<nAnch;b++){
   const e0=psub(A[b],A[a]), t=cut(norm(e0),[minN,4n*Q]);if(!t)return false;const d0=rt(t);if(d0[0]<Q/1024n)return true;
   const e=pmul(e0,inv(d0));pairs.push([a,b,t,inv(mul(two,d0)),e,rot(e)]);
  }
  for(const [a,b,t,id,e,je] of pairs){
   for(const r of known)for(const s of known){
    const h=mul(add(t,sub(r,s)),id),v=sub(r,sq(h));if(v[1]<0n)continue;
    const foot=padd(A[a],pmul(e,h)),z=pmul(je,rt(v));
    const mask=(1<<a)|(1<<b), dm=(r===dd?1<<a:0)|(s===dd?1<<b:0);
    test(psub(foot,z),0,0,mask,dm);test(padd(foot,z),0,0,mask,dm);
    if(fits())return true;
   }
  }
  if(m){
   for(const [a,b,t,id,e,je] of pairs)for(let v=0;v<nAnch;v++){
    if(v===a||v===b)continue;
    const vbit=1<<v,eq=(1<<a)|(1<<b),h=dot(psub(pmul(padd(A[a],A[b]),half),A[v]),e);
    const foot=padd(A[v],pmul(e,h));
    for(const r of known){
     const x=sub(r,sq(h));if(x[1]<0n)continue;const z=pmul(je,rt(x));
     test(psub(foot,z),N^vbit,eq,vbit);test(padd(foot,z),N^vbit,eq,vbit);
     if(fits())return true;
    }
   }
   for(let a=0;a<nAnch;a++)for(let b=a+1;b<nAnch;b++)for(let c=b+1;c<nAnch;c++){
    const v=psub(A[b],A[a]),w=psub(A[c],A[a]), vv=norm(v),ww=norm(w);
    const det=sub(mul(v[0],w[1]),mul(v[1],w[0]));
    if(det[0]<=0n&&det[1]>=0n||mx(det[0],-det[1])<Q/1048576n){
     if(det[0]||det[1])reserve++;
    }else {
     const z=mul(two,det);
     const ux=sdiv(sub(mul(vv,w[1]),mul(ww,v[1])),z),uy=sdiv(sub(mul(v[0],ww),mul(w[0],vv)),z);
     test(padd(A[a],[ux,uy]),N,(1<<a)|(1<<b)|(1<<c));
    }
    if(fits())return true;
   }
  }
  if(fits(true))return true;
  if(m>=2)mjFail[m]++;
  ++fails[m];return false;
 }
 function test(box,d){
  const [x,y,z]=box,DD=add(one,mul(x,y)), D=rt(DD), f=F(x),g=F(y),h=F(sub(x,y)),a=mul(half,add(x,y));
  const W=[neg(mul(half,x)),z0],N=[mul(half,x),z0],R=[mul(half,y),h],SS=[neg(mul(half,y)),h];
  const X=[z0,f],Y=[z0,sub(h,g)];
  const k=div(sq(z),mul(two,DD)),zd=div(z,D),s=mul(zd,F(zd)),u=sub(mul(a,k),mul(h,s)),v=add(mul(h,k),mul(a,s)),Z=padd(W,[u,v]);
  const M=[sq(x),sq(y),sq(sub(add(f,g),h)),
     add(mul(qtr,sq(x)),sq(sub(h,g))),add(mul(qtr,sq(y)),sq(sub(h,f))),sq(z),
     sub(add(sq(x),sq(z)),mul(two,mul(x,u))),
     sub(sub(add(one,sq(z)),mul(sub(x,y),u)),mul(two,mul(h,v))),
     sub(sub(add(one,sq(z)),mul(x,u)),mul(two,mul(f,v))),
     norm(psub(Z,Y))];
  for(const j of [6,7])if(meet(M[j],one))M[j]=M[0];
  const o=indexSort(M),q=filter(M,o);if(q)return [q,0];
  const K=greedy(M,o),A=[X,Y,Z,W,N,R,SS];
  if(enablePopulation&&d>=8){
   const sel=ten&&K.length===7&&d>=8;
   const survive=sel?globalOne(A,K,DD,d,M):ten?newPopulation(A,K,DD,d,M):oldPopulation(A,K,DD,d);
   if(sel)++origSeven;
   if(!survive)return [sel?5:4,K.length];
   if(sel&&d===maxDepth){stillSeven++;if(sevenSample.length<12)sevenSample.push(box.map(x=>x.map(y=>Number(y)/Number(Q))));}
  }
  return [0,K.length];
 }
 if(onlyControls){
 const rankPass=[0,0,0,0], rankExpected=[0,0,0,0], oldFail=[0,0,0,0];
 function pow(a,n){let v=1n;for(let i=0;i<n;i++)v*=a;return v;}
 for(const [num,den] of [[1n,4n],[100n,399n]]){
  const actual=Array.from({length:8},(_,r)=>[pow(num,8-r),pow(den,8-r)]);
  const encl=actual.map(([a,b])=>[a*Q/b,(a*Q+b-1n)/b]);
  const has=(I,[a,b])=>I[0]*b<=a*Q && a*Q<=I[1]*b;
  for(let mask=0;mask<256;mask++){
   const kept=[],miss=[];
   for(let j=0;j<8;j++)((mask>>j)&1?miss:kept).push(j);
   const m=miss.length;if(m>3)continue;
   const k=kept.map(i=>encl[i]);++rankExpected[m];
   if(kept.some((r,j)=>actual[r][0]*Q<actual[r][1]*(Q>>BigInt(2*(k.length-j)))))oldFail[m]++;
   const tight=newPopulation(null,k,one,20,k,true);
   if(!tight||!kept.every((r,j)=>has(tight[j],actual[r])))throw Error('valid known rank clipped '+mask);
   if(m===1){
    const pos=rankedOne(k,k,lowN,20).find(([i])=>i===miss[0]);
    if(!pos||!has(pos[1],actual[miss[0]]))throw Error('valid singleton rank clipped '+mask);
   }
   if(m>=2){
    const profile=rankProfiles(tight,k,m,lowN).find(([I])=>I.every((v,j)=>v===miss[j]));
    if(!profile||!miss.every((r,j)=>has(profile[1][j],actual[r])))throw Error('valid multirank placement clipped '+mask);
   }
   ++rankPass[m];
  }
 }
 if(oldFail[2]===0||oldFail[3]===0)throw Error('regression not exercised');

 const exact=q=>[BigInt(q)*Q,BigInt(q)*Q];
 const ratio=(a,b)=>[(BigInt(a)*Q)/BigInt(b),(BigInt(a)*Q+BigInt(b)-1n)/BigInt(b)];
 const D0=rt(exact(19)),c0=rt(exact(3));
 const E0=(a,b)=>[div(exact(2*a+b),mul(two,D0)),div(mul(exact(b),c0),mul(two,D0))];
 const Ap=[[1,-2],[-1,2],[-1,0],[0,0],[1,0],[0,1],[0,-1]].map(a=>E0(...a));
 const lows=[1,3,4,7,9,12,13,16].map(a=>ratio(a,19)),dd0=ratio(21,19);
 const good=[0,0,0,0], all=[0,0,0,0], falseNegative=[];
 for(let i=0;i<256;i++){
  const m=i.toString(2).split('1').length-1;if(m>3)continue;
  const ks=lows.filter((_,j)=>!(i&(1<<j)));
  const pass=m===1?globalOne(Ap,ks,dd0,20,ks):newPopulation(Ap,ks,dd0,20,ks);
  ++all[m];if(pass)++good[m];else falseNegative.push(i);
 }
 if(falseNegative.length)throw Error('positive control falsely rejected: '+JSON.stringify({good,all,falseNegative}));

 return {rankPass,rankExpected,oldFail,positiveGood:good,positiveAll:all};
 }
 const a=[Q/2n,Q/2n],control=[test([a,a,a],0),test([a,a,a],20)];
 // Only the actual traversal contributes counters.
 ext.fill(0);fails.fill(0);
 function run(B,d){
  if(stop)return;
  ++total;maxSeen=Math.max(d,maxSeen);
  const [x,k]=test(B,d);
  if(x||d===maxDepth){
   count[x]++;if(!x){openByRank[k]=(openByRank[k]||0)+1;
   if(sample.length<16)sample.push(B.map(r=>r.map(v=>Number(v)/Number(Q))));
   if(count[0]>=stopAfter)stop=true;}return;
  }
  const mid=B.map(x=>(x[0]+x[1])/2n);
  for(let j=0;j<8;j++)if(d!==0||sector>=8||j===sector)run(B.map((x,k)=>((j>>k)&1)?[mid[k],x[1]]:[x[0],mid[k]]),d+1);
 }
 run([[SIDE,Q],[SIDE,Q],[SIDE,Q]],0);
 return {ten,maxDepth,stop,total,maxSeen,count,openByRank,ext,fails,control,sample,origSeven,stillSeven,sevenSample,ri,rmiss,rsp,rsingle,rgraph,rd,mjTry,mjFail,mjSurv};
}
function replaySector(s){
 if(!Number.isInteger(s)||s<0||s>7)throw Error("sector must be 0 through 7");
 const r=run2302(true,16,Number.MAX_SAFE_INTEGER,[8,10,9,11],true,s);
 if(r.stop||r.count[0]!==0)throw Error("open leaves: "+JSON.stringify(r));
 if(JSON.stringify(r.control)!=="[[0,7],[5,7]]")throw Error("measured negative control");
 console.log([s,r.total,r.maxSeen,...r.count].join(" "));
 return r.total;
}
function controls(){
 const r=run2302(true,16,Number.MAX_SAFE_INTEGER,[8,10,9,11],true,8,true);
 if(JSON.stringify(r.rankPass)!=="[2,16,56,112]"||JSON.stringify(r.oldFail)!=="[0,14,54,110]"||
    JSON.stringify(r.positiveGood)!=="[1,8,28,56]")throw Error("regression controls: "+JSON.stringify(r));
 console.log("rank placement controls:",...r.rankPass);
 console.log("unsafe former bound failures in controls:",...r.oldFail);
 console.log("actual lattice population controls:",...r.positiveGood);
}
const mode=process.argv[2];
if(mode==="controls")controls();
else if(mode!==undefined)replaySector(Number(mode));
else{
 controls();
 console.log("sector visits deepest open bounds chain gap population shared-one");
 let sum=0;
 for(let s=0;s<8;s++)sum+=replaySector(s);
 console.log("sector visits sum",sum,"unique root counted once",sum-7);
}
