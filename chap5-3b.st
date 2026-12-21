| sketch R S A B C A1 B1 C1 A2 B2 C2 a b c a1 b1 c1 a2 b2 c2 d e f r1 r2 r s1 s2 s p p1 p2  lineOfPapposBlock |

sketch _ DrGeoSketch new.
R _ sketch point:3@4.
R cross.R name:'R'.

lineOfPapposBlock _ [ :array1 :array2 |
	|
	pap1 pap2 
	pt3pt1 pt4pt1 pt5pt1
	pt3pt2 pt4pt2 pt5pt2
	pt4pt1pt5pt2
	pt5pt1pt4pt2
	pt3pt1pt5pt2
	pt5pt1pt3pt2
	|
	pt3pt1 _ array1 at:1.
	pt4pt1 _ array1 at:2.
	pt5pt1 _ array1 at:3.
	pt3pt2 _ array2 at:1.
	pt4pt2 _ array2 at:2.
	pt5pt2 _ array2 at:3.
	
	pt4pt1pt5pt2 _ sketch line:pt4pt1 to:pt5pt2.
pt5pt1pt4pt2 _ sketch line:pt5pt1 to:pt4pt2.
pt3pt1pt5pt2 _ sketch line:pt3pt1 to:pt5pt2.
pt5pt1pt3pt2 _ sketch line:pt5pt1 to:pt3pt2.
pap1 _ sketch intersectionOf:pt4pt1pt5pt2 and:pt5pt1pt4pt2.
pt4pt1pt5pt2 hide.
pt5pt1pt4pt2 hide.
pt3pt1pt5pt2 hide.
pt5pt1pt3pt2 hide.
pap1 hide.
pap2 _ sketch intersectionOf:pt3pt1pt5pt2 and:pt5pt1pt3pt2.
pap2 hide.
sketch line:pap1 to:pap2.
	].

r1 _ sketch point:(-4@-2).
r1 cross.
r2 _ sketch point:(4.8@-1).
r2 cross.
r _ sketch line:r1 to:r2.
r name:'r'.
s1 _ sketch point:(-4@3).
s1 cross.
s2 _ sketch point:(4@1.5).
s2 cross.
s _ sketch line:s2 to:s1.
s name:'s'.
S _ sketch intersectionOf:r and:s.
S name:'S'.
a1 _ sketch point:(3@3).
a1 cross.
b1 _ sketch point:(4@3).
b1 cross.
c1 _ sketch point:(2@3).
c1 cross.
a2 _ sketch point:(0@-2).
a2 cross.
b2 _ sketch point:(1@-2).
b2 cross.
c2 _ sketch point:(-3.75@-3).
c2 cross.
a _ sketch line:a1 to:a2.
a name:'a'.
b _ sketch line:b1 to:b2.
b name:'b'.
c _ sketch line:c1 to:c2.
c name:'c'.
A _ sketch intersectionOf:a and:r.
A name:'A'.
B _ sketch intersectionOf:b and:r.
B name:'B'.
C _ sketch intersectionOf:c and:r.
C name:'C'.

a1 _ sketch point:(-2@2).
a1 cross.
b1 _ sketch point:(-1@2).
b1 cross.
c1 _ sketch point:(-3@2).
c1 cross.
a2 _ sketch point:(-3@-3).
a2 cross.
b2 _ sketch point:(-2@-3).
b2 cross.
c2 _ sketch point:(-3@-3).
c2 cross.
d _ sketch line:a1 to:a2.
e _ sketch line:b1 to:b2.
f _ sketch line:c1 to:c2.
d color:(Color green).
e color:(Color green).
f color:(Color green).
A1 _ sketch intersectionOf:d and:r.
A1 name:'A1'.
B1 _ sketch intersectionOf:e and:r.
B1 name:'B1'.
C1 _ sketch intersectionOf:f and:r.
C1 name:'C1'.
A1 color:(Color green).
B1 color:(Color green).
C1 color:(Color green).

d _ sketch line:A1 to:R.
e _ sketch line:B1 to:R.
f _ sketch line:C1 to:R.

A2 _ sketch intersectionOf:d and:s.
A2 name:'A2'.
B2 _ sketch intersectionOf:e and:s.
B2 name:'B2'.
C2 _ sketch intersectionOf:f and:s.
C2 name:'C2'.

a color:(Color red).
b color:(Color red).
c color:(Color red).
r color:(Color red).
s color:(Color red).

p _ lineOfPapposBlock value:{ A. B. C } value:{ A2.B2.C2 }.
p color:(Color blue).
p name:'p'.
-3 to: 3 by:0.25 do: [ :i |
	| x X X1 X2 X2R A2X AX2 |
X _ sketch point:(i@-3).
X cross.
x _ sketch line:X to:R.
X _ sketch intersectionOf:r and:x.
A2X _ sketch line:A2 to:X.
A2X hide.
X2 _ sketch intersectionOf:p and:A2X.
X2 hide.
AX2 _ sketch line:A to:X2.
AX2 hide.
X1 _ sketch intersectionOf:s and:AX2.
X2R _ sketch line:X1 to:R.
X2R hide.
X2 _ sketch intersectionOf:r and:X2R.
X2 color:(Color green).
].
