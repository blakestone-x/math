function run2309Exact(mode,sgn,maxDepth=16,sector=8){
 const ten=true, stopAfter=Number.MAX_SAFE_INTEGER,levelSchedule=[8,10,10,11,11],enablePopulation=true;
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
 const count=[0,0,0,0,0,0], ext=Array(5).fill(0), fails=Array(5).fill(0), openByRank={}, sample=[];
 let total=0,stop=false,maxSeen=0,origSeven=0,stillSeven=0;
 const ri=Array(8).fill(0),rmiss=Array(8).fill(0),rsp=Array(8).fill(0),mjTry=Array(5).fill(0),mjFail=Array(5).fill(0),mjSurv=Array(5).fill(0),rsingle=Array(8).fill(0),rgraph=Array(8).fill(0),rd=[0,0,0],sevenSample=[];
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
   let toUnit=1;
   while(toUnit<=maxLow&&(M[j][1]<<BigInt(2*toUnit))<Q)toUnit++;
   if(D[j]+toUnit>maxLow)return 3;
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
      if(!thirdPair(A,dd,[...V].map(i=>[B[i][0],B[i][3]]),nReserve))return false;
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
    if (((forceD&39)&((forceD&39)-1)) || ((forceD&80)&((forceD&80)-1)))return;
    let x=cut(P[0],[-2n*Q,2n*Q]),y=cut(P[1],[-2n*Q,2n*Q]), ms=global, dm=forceD, upMin=dd[1], elig=!forceD;if(!x||!y)return;
    P=[x,y];
    for(let j=0;j<A.length;j++){
      let bit=1<<j;if(skip&bit)continue;
      let r=norm(psub(P,A[j]));if(r[1]<minsq||r[0]>dd[1])return;upMin=mn(upMin,r[1]);if(r[0]>Q||j===3&&r[0]>=Q)elig=false;
      if(r[0]>Q){dm|=bit;const aa=dm&39,bb=dm&80;if((aa&(aa-1))||(bb&(bb-1)))return;}
      if(!(forced&bit)&&known.some(q=>meet(q,r)))continue;
      ms=cut(ms,r);if(!ms)return;
    }
    if(!rank.some(([_,v])=>meet(v,ms)))return;
    dispatch[mode]++;cnt++;
    for(let i=0;i<B.length;i++){
      const pp=B[i][0],ix=hull(P[0],pp[0]),iy=hull(P[1],pp[1]),dx=ix[1]-ix[0],dy=iy[1]-iy[0];
      if(dx*dx+dy*dy<minsq*Q){B[i]=[[ix,iy],hull(ms,B[i][1]),mx(upMin,B[i][2]),elig||B[i][3]];return;}
    }
    B.push([P,ms,upMin,elig]);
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
  const e0=psub(A[1],A[0]),f0=psub(A[2],A[0]),
        ne=norm(e0),nf=norm(f0),det=sub(mul(e0[0],f0[1]),mul(e0[1],f0[0]));
  if(det[0]<=0n&&det[1]>=0n){
   if(det[0]||det[1])nReserve++;
  }else{
   const d0=mul(two,det),x=sdiv(sub(mul(ne,f0[1]),mul(nf,e0[1])),d0),
         y=sdiv(sub(mul(e0[0],nf),mul(f0[0],ne)),d0);
   test(padd(A[0],[x,y]),7,0,2);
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
 function thirdPair(A,dd,rows,reserve){
   if(reserve)return true;
   const good=rows.filter(x=>x[1]).map(x=>x[0]), n=good.length;
   const cr=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0]));
   const opposite=(a,b)=>(a[0]<0n&&b[1]>0n)||(b[0]<0n&&a[1]>0n);
   const chords=[[A[0],A[1]],[A[4],A[6]],[A[1],A[5]],[A[2],A[5]]];
   const hull=[A[0],A[6],A[2],A[1],A[4],A[5]];
   const gap=good.map(P=>{
    let mask=3;
    for(let j=0;j<6&&mask;j++)for(let i=0;i<j&&mask;i++){
     const a=cr(psub(hull[j],hull[i]),psub(P,hull[i]));
     if((i<=1&&1<j)?a[0]>=0n:a[1]<=0n)mask&=~1;
     if((i<=4&&4<j)?a[0]>=0n:a[1]<=0n)mask&=~2;
    }
    return mask;
   });
   const sides=good.map(P=>chords.map(([C,E])=>cr(psub(E,C),psub(P,C))));
   for(let i=0;i<n;i++)for(let j=0;j<i;j++){
    if(!(((gap[i]&1)&&(gap[j]&2))||((gap[i]&2)&&(gap[j]&1))))continue;
    if(!chords.every((_,k)=>opposite(sides[i][k],sides[j][k])))continue;
    const P=good[i],Q=good[j],v=psub(Q,P);
    if(!meet(norm(v),dd))continue;
    if(chords.every(([C,E])=>opposite(cr(v,psub(C,P)),cr(v,psub(E,P)))))return true;
   }
   return false;
 }
 function jointCapacity(B,reserve,charts,m,A,dd){
  function sweep(boxes,j,want){
   const E=[];
   for(let i=0;i<boxes.length;i++){
    E.push([boxes[i][0][j][0],1,i],[boxes[i][0][j][1],-1,i]);
   }
   E.sort((a,b)=>a[0]===b[0]?b[1]-a[1]:a[0]<b[0]?-1:1);
   const current=new Set();
   for(let i=0;i<E.length;){
    const x=E[i][0];let n=i;
    while(n<E.length&&E[n][0]===x)n++;
    for(let k=i;k<n;k++)if(E[k][1]===1)current.add(E[k][2]);
    if(current.size>=want && (j+1===m?thirdPair(A,dd,[...current].map(i=>boxes[i][1]),reserve):sweep([...current].map(i=>boxes[i]),j+1,want)))return true;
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
    let qs=null, elig=false;
    for(const [req0, minUpper,allowD] of group[1]){
      if(minUpper<minN)continue;
      const req=contractMissing(U,req0);
      if(req){qs=qs?qs.map((z,j)=>hull(z,req[j])):req; if(allowD)elig=true;}
    }
    if(qs)boxes.push([qs,[group[0],elig]]);
   }
   if(boxes.length>=want&&sweep(boxes,0,want)){mjSurv[m]++;return true;}
  }
  return false;
 }
 function newPopulation(A,k,dd,d,M,domain=lowN){
  const low=[domain,Q];
  const m=8-k.length;if(m>4||k[0][0]<=0n||d<schedule[m])return true;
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
  const nAnch=m?mn(7,2*m+1):2,N=(1<<nAnch)-1,known=[...tight,one,dd],target=14;
  const charts=m>=2?rankProfiles(tight,M,m,domain):[];
  if(m>=2){mjTry[m]++; if(!charts.length){mjFail[m]++;return false;}}
  const minN=m>=2?charts.reduce((v,z)=>mn(v,z[2]),Q):domain;
  ++ext[m];
  let boxes=[],reserve=0;
  const fits=(final=false)=>m>=2?(final&&jointCapacity(boxes,reserve,charts,m,A,dd)):(final&&boxes.length+reserve>=target&&thirdPair(A,dd,boxes,reserve));
  function test(P,omitted,eq,skip=0,forceD=0,eq2=0,g1=0n,g2=0n){
   if(fits())return;
   let x=cut(P[0],[-2n*Q,2n*Q]),y=cut(P[1],[-2n*Q,2n*Q]);if(!x||!y)return;
   P=[x,y];let req=[],group=[mx(low[0],g1),low[1]],group2=[mx(low[0],g2),low[1]], dm=forceD,rMin=dd[1],elig=!forceD;
   if(((dm&39)&((dm&39)-1))||((dm&80)&((dm&80)-1)))return;
   for(let j=0;j<A.length;j++){
    const bit=1<<j;if(skip&bit)continue;
    let r=norm(psub(P,A[j]));
    if(r[1]<minN || r[0]>dd[1])return;rMin=mn(rMin,r[1]);if(r[0]>Q||j===3&&r[0]>=Q)elig=false;
    if(r[0]>Q){dm|=bit;const aa=dm&39,bb=dm&80;if((aa&(aa-1))||(bb&(bb-1)))return;}
    if(!(omitted&bit)&&known.some(q=>meet(q,r)))continue;
    if(!m)return;
    r=cut(r,low);if(!r)return;
    if(eq&bit){group=cut(group,r);if(!group)return;}else if(eq2&bit){group2=cut(group2,r);if(!group2)return;}else req.push(r);
   }
   if(eq)req.push(group); if(eq2)req.push(group2);
   req.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);
   let cnt=0,last=0n;for(const r of req)if(!cnt||last<r[0]){last=r[1];if(++cnt>m)return;}
   for(let j=0;j<boxes.length;j++){
    const old=boxes[j][0];
    const xx=hull(old[0],P[0]),yy=hull(old[1],P[1]),dx=xx[1]-xx[0],dy=yy[1]-yy[0];
    if((dx*dx+dy*dy)<minN*Q){
     if(m>=2)boxes[j]=[[xx,yy],[...boxes[j][1],[req,rMin,elig]]];
     else boxes[j]=[[xx,yy],elig||boxes[j][1]];
     return;
    }
   }
   boxes.push(m>=2?[P,[[req,rMin,elig]]]:[P,elig]);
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
    const wide=[-2n*Q,2n*Q];
    function solveBisectors(a,b,c,e){
     const v=psub(A[b],A[a]), w=psub(A[e],A[c]),
       r=dot(v,pmul(padd(A[a],A[b]),half)), t=dot(w,pmul(padd(A[c],A[e]),half));
     const det=sub(mul(v[0],w[1]),mul(v[1],w[0]));
     const nX=sub(mul(r,w[1]),mul(v[1],t)),nY=sub(mul(v[0],t),mul(r,w[0]));
     if(det[0]===0n&&det[1]===0n)return null;
     const nonzero=v=>v[0]>0n||v[1]<0n;
     if(nonzero(det)&&mx(det[0],-det[1])>=Q/1048576n){
      const x=cut(sdiv(nX,det),wide), y=cut(sdiv(nY,det),wide);
      return x&&y?[x,y]:null;
     }
     const lim=mul(det,wide);
     if(!meet(nX,lim)||!meet(nY,lim))return null;
     let x=wide,y=wide;
     for(let i=0;i<2;i++)for(const [u,z] of [[v,r],[w,t]]){
      if(nonzero(u[0])){x=cut(x,sdiv(sub(z,mul(u[1],y)),u[0]));if(!x)return null;}
      if(nonzero(u[1])){y=cut(y,sdiv(sub(z,mul(u[0],x)),u[1]));if(!y)return null;}
     }
     return [x,y];
    }
    for(let a=0;a<nAnch;a++)for(let b=a+1;b<nAnch;b++)for(let c=b+1;c<nAnch;c++){
     const P=solveBisectors(a,b,a,c);
     if(P){const rr=mx(norm(psub(A[b],A[a]))[0],mx(norm(psub(A[c],A[a]))[0],norm(psub(A[c],A[b]))[0]));
      test(P,N,(1<<a)|(1<<b)|(1<<c),0,0,0,mul(qtr,[rr,rr])[0]);}
    }
    if(m===4)for(let i=0;i<pairs.length;i++)for(let j=0;j<i;j++){
      const [a,b,t]=pairs[i], [c,e,u]=pairs[j], g=(1<<a)|(1<<b), h=(1<<c)|(1<<e);
      if(g&h)continue;
      const P=solveBisectors(a,b,c,e);
      if(P)test(P,N,g,0,0,h,mul(qtr,t)[0],mul(qtr,u)[0]);
    }
  }
  if(fits(true))return true;
  if(m>=2)mjFail[m]++;
  ++fails[m];return false;
 }
 function test(box,d){
  const [x,y,t0]=box, xy0=mul(x,y),xy=cut(xy0,[0n,(Q+2n)/3n]),tt=sq(t0),base=add(one,tt),qplus=cut(div(sub(one,tt),base),[0n,Q]),sv=div(mul(two,t0),base);
  if(!qplus||!xy)return [1,0];
  const q0=sgn>0?qplus:neg(qplus), l=rt(add(sq(qplus),xy));
  const z=cut(sgn>0?add(qplus,l):div(xy,add(l,qplus)),[SIDE,Q]);if(!z)return [1,0];
  const DD=add(one,xy), D=rt(DD), f=F(x),g=F(y),h=F(sub(x,y)),a=mul(half,add(x,y));
  const W=[neg(mul(half,x)),z0],N=[mul(half,x),z0],R=[mul(half,y),h],SS=[neg(mul(half,y)),h];
  const four=[4n*Q,4n*Q];
  const hmf=div(mul(y,sub(mul(two,x),y)),mul(four,add(h,f)));
  const hmg=div(mul(x,sub(mul(two,y),x)),mul(four,add(h,g)));
  const X=[z0,mode?hmg:f];
  const k=div(z,mul(two,DD)),zd=div(z,D),s=div(F(zd),D),ee=[sub(mul(a,k),mul(h,s)),add(mul(h,k),mul(a,s))];
  const uv=pmul(ee,z),Z=padd(W,uv);

  const vv=psub(pmul(ee,q0),pmul(rot(ee),sv));
  const vx=cut(vv[0],[(x[0]>>1n),Q]), vy=cut(vv[1],[0n,mn(h[1],f[1])]);
  if(!vx||!vy)return [1,0];
  const vv2=[vx,vy],V=padd(W,vv2);
  const M=[sq(x),sq(y),sq(z),
     mode?add(mul(qtr,sq(x)),sq(hmg)):add(mul(qtr,sq(y)),sq(hmf)),
     norm(psub(X,Z)),norm(psub(X,V)),
     sub(add(sq(x),sq(z)),mul(two,mul(x,uv[0]))),
     sub(sub(add(one,sq(z)),mul(sub(x,y),uv[0])),mul(two,mul(h,uv[1]))),
     norm(psub(V,N)),norm(psub(V,SS)),norm(psub(V,R))];


  const vN=sub(add(one,sq(x)),mul(two,mul(x,vx)));
  const vS=sub(two,mul(two,dot(vv2,psub(SS,W))));
  const vR=sub(add(one,DD),mul(two,dot(vv2,psub(R,W))));
  const vX=sub(add(one,mode?M[3]:one),mul(two,dot(vv2,psub(X,W))));
  const tightTurn=(t,b)=>div(sub(mul(qtr,sq(t)),sq(vx)),add(b,vy));
  const vhy=tightTurn(sub(x,y),h),vfy=tightTurn(x,f);
  const stable=[
     [8,vN],[9,add(sq(sub(vx,mul(half,sub(x,y)))),sq(vhy))],
     [10,add(sq(sub(vx,a)),sq(vhy))],
     [5,mode?vX:add(sq(sub(vx,mul(half,x))),sq(vfy))]
  ];
  for(const [j,r] of [...stable,[9,vS],[10,vR],[5,vX]]){const p=cut(M[j],r);if(!p)return [1,0];M[j]=p;}
  const res=[M[0],M[1],M[2],M[3],mode?M[4]:sub(sq(z),mul(two,dot(uv,psub(X,W)))),
      mode?sub(M[3],mul(two,dot(vv2,psub(X,W)))):M[5],M[6],
      sub(sub(sq(z),mul(sub(x,y),uv[0])),mul(two,mul(h,uv[1]))),
      sub(sq(x),mul(two,mul(x,vx))),M[9],M[10]];
  const baseRank=[0,0,0,0,mode?0:1,mode?1:0,0,1,1,0,0];
  if(mode===0){
    const gap=(mul(y,z)[0]/36n);
    const a0=cut(M[7],[0n,M[4][1]-gap]),b0=cut(M[4],[M[7][0]+gap, Q]);
    if(!a0||!b0)return [1,0]; M[7]=a0;M[4]=b0;
  }else{
    const gap=(2n*sq(x)[0]/3n+mul(x,z)[0]/36n);
    const a0=cut(M[4],[0n,M[6][1]-gap]),b0=cut(M[6],[M[4][0]+gap,Q]);
    if(!a0||!b0)return [1,0]; M[4]=a0;M[6]=b0;
  }
  const convex=[W,N,V,R,SS,Z], cr=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0]));
  for(let i=0;i<6;i++) {
    const a=convex[i], b=convex[(i+1)%6];
    for(let k=2;k<6;k++)if(cr(psub(b,a),psub(convex[(i+k)%6],a))[1]<=0n)return [1,0];
  }
  const mFloor=mx(lowN,sq(sub(rt(sub(DD,qtr)),rt([3n*Q/4n,3n*Q/4n])))[0]);
  for(let j=0;j<M.length;j++){const cut0=cut(M[j],[mFloor,Q]);if(!cut0)return [1,0];M[j]=cut0;}
  if(sgn<0&&d>=7){
   const allBefore=(A,B,m=0)=>{
      const hi=A.reduce((v,i)=>mx(v,M[i][1]),0n);
      const lo=B.reduce((v,i)=>mn(v,M[i][0]),Q);
      return (hi<<BigInt(2*m))<lo;
   };
   if(mode===0&&allBefore([0,2,3,10],[1,5,6])&&allBefore([1,5,6],[9])&&allBefore([9],[7],3))return [3,0];
   if(mode===1&&allBefore([3,10],[0])&&allBefore([0],[7],1)&&allBefore([7],[1,2,4,9],2)&&allBefore([1,2,4,9],[5,6,8]))return [3,0];
   if(mode===1&&x[1]<2n*y[0]){
     const B=[[2,3],[0,4],[6],[1,10],[8,9],[5],[7]];
     if(B.slice(1).every((b,j)=>allBefore(B[j],b))&&B.slice(1).some((b,j)=>allBefore(B[j],b,1)))return [3,0];
   }
  }
  const o=indexSort(M),q=filter(M,o);if(q)return [q,0];
  if(d>=7){
    let edges=[];
    for(let i=0;i<M.length;i++)for(let j=0;j<M.length;j++)if(i!==j){
       const delta=baseRank[i]===baseRank[j]?sub(res[j],res[i]):sub(M[j],M[i]);
       if(delta[0]>0n||(mode===0&&i===7&&j===4)||(mode===1&&i===4&&j===6)){
        let k=1;
        while(k<=8&&(M[i][1]<<BigInt(2*k))<M[j][0])k++;
        edges.push([i,j,k]);
       }
    }
    let rank=Array(M.length).fill(0);
    for(let round=0;round<8;round++){
     let changed=false;
     for(const [i,j,k] of edges)if(rank[j]<rank[i]+k){rank[j]=rank[i]+k;changed=true;if(rank[j]>=8)return [3,0];}
     if(!changed)break;
    }
    for(let i=0;i<M.length;i++){
     let k=1;
     while(k<=8&&(M[i][1]<<BigInt(2*k))<Q)k++;
     if(rank[i]+k>8)return [3,0];
    }
  }
  const K=greedy(M,o),A=[W,R,V,X,SS,Z,N];
  if(enablePopulation&&d>=8){
   const survive=ten?(K.length===7&&d>=8?globalOne(A,K,DD,d,M,mFloor):newPopulation(A,K,DD,d,M,mFloor)):oldPopulation(A,K,DD,d);
   if(!survive)return [4,K.length];
  }
  return [0,K.length];
 }
 const a=[Q/2n,Q/2n],control=[test([a,a,one],0),test([a,a,one],20)];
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
 run([[SIDE,Q],[SIDE,Q],[sgn>0?Q/2n:Q/4n,Q]],0);
 return {ten,maxDepth,stop,total,maxSeen,count,openByRank,ext,fails,control,sample,origSeven,stillSeven,sevenSample,ri,rmiss,rsp,rsingle,rgraph,rd,mjTry,mjFail,mjSurv};
}
module.exports = run2309Exact;
