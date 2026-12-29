// Exact local-cut classification diagnostic; Node.js, no dependencies.
// All binary words length 1..12, left tail 0, right tail 0 or 1, m=1..8.
"use strict";
let tests=0,cases={};
for(let m=1;m<=8;m++){
  let M=m*(m+1)/2,b=Math.min(M,2*m),pass=0,odd=0,even=0;
  for(let len=1;len<=12;len++){
    for(let bits=0;bits<(1<<len);bits++)
      for(let end=0;end<2;end++){
        const f=x=>x<0?0:x>=len?end:((bits>>x)&1);
        let cross=0;
        for(let j=1;j<=m;j++)
          for(let x=-m;x<len;x++)cross+=f(x)!==f(x+j);
        let sw=0;
        for(let x=-1;x<len;x++)sw+=f(x)!==f(x+1);
        tests++;
        if(!sw||cross>b)continue;
        pass++;
        if(end){
          if(b!==M||sw!==1||cross!==M)throw Error("bad odd");
          odd++;
        }else{
          let s=0;
          for(let x=0;x<len;x++)s+=f(x);
          if(b!==2*m||s!==1||cross!==2*m)throw Error("bad even");
          even++;
        }
      }
  }
  cases[m]={pass,odd,even};
}
console.log({tests,cases});
