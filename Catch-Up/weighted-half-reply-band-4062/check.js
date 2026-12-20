// Exact safe-integer finite arithmetic replay, no test of game outcomes.

const ceil=(a,b)=>Math.trunc((a+b-1)/b), floor=(a,b)=>Math.trunc(a/b);
const chk=(x,msg)=>{if(!x)throw Error(msg)};
let tests=0, coverage=[0,0,0,0,0];
for(const b of [...Array.from({length:386},(_,i)=>1601+i),2000,2017,2500,3200,6000,10000,16384,24007,50000,65535,100000]){
  const lo=ceil(15*b,16)+100;
  if(lo>=b)continue;
  for(const x of new Set([lo,Math.floor((lo+b-1)/2),b-1])){
    let l=floor(5*b,22);
    // 440 times the upper bound (M) from the note.
    const M=85*b*b+1130*b+484;
    chk(44*(11*l*l+69*l)+110*(b-2*l)*b+440*b<=M,'M upper');
    for(let s=0;s<=b;s++){
      const t=x+s,H16=11*b+40,K16=Math.min(H16,16*(b-s));
      const J0=floor(16*(t-1)-K16,16),J1=floor(t-1,2),J=Math.min(J0,J1);
      const I=Math.max(0,Math.ceil(5*(s-7)/11));
      const L=Math.max(2,t-2*x+3),m=Math.ceil(t/3)-1;
      if(t<=2*x-3){
        if(4*s<b){chk(5*(t-2)>22*s+58,'close pair');coverage[0]++;}
        else{
          chk(J>=s+1,'nonempty pair band');
          const twiceP=J*(J+1)-s*(s+1);
          if(J0<=J1){chk(5*twiceP>11*s*s+69*s,'uncapped pair mass');coverage[1]++;}
          else if(16*s<=7*b){chk(22*(twiceP)>(24*s+140)*(b-s),'capped pair mass');coverage[2]++;}
          else{chk(32*s>H16&&2*s+3*(J-s)+1+2*I>2*b,'capped pair hits');coverage[3]++;}
        }
      }else{
        const q=Math.min(floor(s,2),x-1);
        chk(2*floor(H16,16)+3<=t-q&&L<=m,'protected interval endpoint');
        chk(220*(m*(m+1)-L*(L-1)-2*b)>M,'weighted triple');
        coverage[4]++;
      }
      tests++;
    }
  }
}
console.log(JSON.stringify({tests,coverage}));