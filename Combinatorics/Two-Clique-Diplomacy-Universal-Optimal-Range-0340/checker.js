// Exact finite supplement for the two-clique Diplomacy theorem.
"use strict";
const assert=(condition,msg)=>{if(!condition)throw Error(msg);};
const blocks={
  "6": [
    9,
    10,
    13,
    14,
    20,
    23
  ],
  "10": [
    5,
    10,
    41,
    42,
    56,
    71,
    80,
    82,
    89,
    90
  ],
  "12": [
    3,
    7,
    10,
    30,
    32,
    34,
    42,
    72,
    73,
    83,
    86,
    94
  ],
  "14": [
    7,
    32,
    36,
    72,
    102,
    113,
    115,
    117,
    126,
    133,
    145,
    164,
    167,
    173
  ],
  "15": [
    7,
    22,
    31,
    36,
    50,
    52,
    77,
    82,
    89,
    92,
    99,
    146,
    194,
    198,
    202
  ],
  "18": [
    4,
    17,
    29,
    38,
    52,
    94,
    132,
    160,
    166,
    177,
    192,
    213,
    224,
    232,
    246,
    263,
    281,
    283
  ],
  "21": [
    54,
    69,
    91,
    96,
    106,
    155,
    171,
    180,
    183,
    201,
    203,
    222,
    242,
    251,
    253,
    275,
    311,
    347,
    357,
    390,
    414
  ],
  "24": [
    25,
    38,
    67,
    74,
    80,
    133,
    134,
    148,
    167,
    249,
    274,
    275,
    279,
    283,
    295,
    305,
    355,
    366,
    372,
    393,
    404,
    407,
    429,
    452
  ]
};
function prime(n){if(n<2)return false; for(let d=2;d*d<=n;d++)if(n%d===0)return false; return true;}
function primePower(n){for(let p=2;p<=n;p++)if(prime(p)){let a=p;while(a<n)a*=p;if(a===n)return true;}return false;}
function checkBlock(k,s){const v=k*k-k+1;assert(s.length===k&&new Set(s).size===k&&s.every(x=>Number.isInteger(x)&&x>=0&&x<v),"bad block");const c=Array(v).fill(0);for(const x of s)for(const y of s)if(x!==y)c[(x-y+v)%v]++;assert(c[0]===0&&c.every(x=>x<=2)&&c.reduce((a,b)=>a+b,0)===k*(k-1),"bad differences");return [0,1,2].map(j=>c.slice(1).filter(x=>x===j).length);}
const category={factor:[],Singer:[],explicit:[]};
for(let k=3;k<100;k++){
 const v=k*k-k+1;let p=3;while(p*p<2*v+1||!prime(p))p++;
 const N=(p*p-1)/2,delta=Math.floor(2*v/(p-1))-1,A=BigInt(p*v),B=BigInt(k*N);
 if(delta>=k&&(delta-k)**2>=p&&A>B&&BigInt(k*k)*(A-B)**2n>=BigInt(p)*A*B){category.factor.push(k);}
 else if(primePower(k)){category.Singer.push(k);}
 else {assert(blocks[k],"uncovered k="+k);const count=checkBlock(k,blocks[k]);category.explicit.push(k);console.log("explicit",k,v,count.join(" "));}
}
assert(category.factor.length+category.Singer.length+category.explicit.length===97,"bad coverage");
console.log("factor",category.factor.join(","));
console.log("Singer",category.Singer.join(","));
console.log("explicit",category.explicit.join(","));
console.log("PASS",97,"finite parameters");
console.log("q=6 crosscheck",checkBlock(7,[1,6,15,16,22,33,34]).join(" "));
