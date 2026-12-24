| sketch R S Q1 Q2 Q3 Q4 Q5 Q6 A a B b C c A1 a1 B1 b1 C1 c1 P lineOfPascalBlock pointOfPapposBlock pointOfPapposForPencilsBlock hexagon |

lineOfPascalBlock _ [ :points |
	|
	pt1 pt2 pt3 pt4 pt5 pt6
	K L M q1 q2 s1 s2 r1 r2 
	|
pt1 _ points at:1.
pt2 _ points at:2.
pt3 _ points at:3.
pt4 _ points at:4.
pt5 _ points at:5.
pt6 _ points at:6.

q1 _ sketch line:pt1 to:pt2.
q1 hide.
q2 _ sketch line:pt4 to:pt5.
q2 hide.
K _ sketch intersectionOf:q1 and:q2.
K color:(Color blue).

q1 _ sketch segment:pt1 to:pt2.
q2 _ sketch segment:pt4 to:pt5.
q1 color:(Color green).
q2 color:(Color green).

s1 _ sketch line:pt2 to:pt3.
s1 hide.
s2 _ sketch line:pt5 to:pt6.
s2 hide.
L _ sketch intersectionOf:s1 and:s2.
L color:(Color blue).	

s1 _ sketch segment:pt2 to:pt3.
s2 _ sketch segment:pt5 to:pt6.
s1 color:(Color green).
s2 color:(Color green).

r1 _ sketch line:pt3 to:pt4.
r1 hide.
r2 _ sketch line:pt6 to:pt1.
r2 hide.
M _ sketch intersectionOf:r1 and:r2.
M color:(Color blue).	

r1 _ sketch segment:pt3 to:pt4.
r2 _ sketch segment:pt6 to:pt1.
r1 color:(Color green).
r2 color:(Color green).

(sketch line:K to:L) color:(Color blue).
].

pointOfPapposForPencilsBlock _ [ :array1 :array2 |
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
	
	pt4pt1pt5pt2 _ sketch intersectionOf:pt4pt1 and:pt5pt2.
pt5pt1pt4pt2 _ sketch intersectionOf:pt5pt1 and:pt4pt2.
pt3pt1pt5pt2 _ sketch intersectionOf:pt3pt1 and:pt5pt2.
pt5pt1pt3pt2 _ sketch intersectionOf:pt5pt1 and:pt3pt2.
pap1 _ sketch line:pt4pt1pt5pt2 to:pt5pt1pt4pt2.
pt4pt1pt5pt2 hide.
pt5pt1pt4pt2 hide.
pt3pt1pt5pt2 hide.
pt5pt1pt3pt2 hide.
pap1 hide.
pap2 _ sketch line:pt3pt1pt5pt2 to:pt5pt1pt3pt2.
pap2 hide.
sketch intersectionOf:pap1 and:pap2.
	].

pointOfPapposBlock _ [ :centers :points |
		|
	pt1 pt2 pt3 pt4 pt5
	pt3pt1 pt4pt1 pt5pt1
	pt3pt2 pt4pt2 pt5pt2
	|
	pt1 _ centers at:1.
	pt2 _ centers at:2.
	pt3 _ points at:1.
	pt4 _ points at:2.
	pt5 _ points at:3.
	pt3pt1 _ sketch line:pt3 to:pt1.
	pt3pt1 hide.
	pt4pt1 _ sketch line:pt4 to:pt1.
	pt4pt1 hide.
	pt5pt1 _ sketch line:pt5 to:pt1.
	pt5pt1 hide.
	pt3pt2 _ sketch line:pt3 to:pt2.
	pt3pt2 hide.
	pt4pt2 _ sketch line:pt4 to:pt2.
	pt4pt2 hide.
	pt5pt2 _ sketch line:pt5 to:pt2.
	pt5pt2 hide.
	pointOfPapposForPencilsBlock value:{ pt3pt1. pt4pt1. pt5pt1 } value:{ pt3pt2. pt4pt2. pt5pt2 }
	].

sketch _ DrGeoSketch new.
R _ sketch point:0@4.
R cross.R name:'R'.
S _ sketch point:3.5@4.
S cross.S name:'S'.
A _ sketch point:-3.125@-2.
A cross.A name:'A'.
B _ sketch point:-1.125@-3.
B cross.B name:'B'.
C _ sketch point:1.125@-2.
C cross.C name:'C'.

a _ sketch line:A to:R.
b _ sketch line:B to:R.
c _ sketch line:C to:R.
a1 _ sketch line:A to:S.
b1 _ sketch line:B to:S.
c1 _ sketch line:C to:S.

hexagon _ OrderedCollection new.

P _ pointOfPapposForPencilsBlock value:{ a. b. c } value:{ a1. b1. c1. }.
P name:'P'.

-3.75 to: 3.75 by:0.25 do: [ :i |
	| X x xc1 p |
X _ sketch point:(i@0).
X cross.
x _ sketch line:X to:R.
xc1 _ sketch intersectionOf:x and:c1.
xc1 hide.
p _ sketch line:P to:xc1.
p hide.
X _ sketch intersectionOf:p and:c.
X hide.
p _ sketch line:S to:X.
X _ sketch intersectionOf:x and:p.
].

Q1 _ sketch point:-3.5@1.5.
Q1 cross.Q1 name:'Q1'.
Q2 _ sketch point:0@-3.5.
Q2 cross.Q2 name:'Q2'.
Q3 _ sketch point:-3.5@-3.5.
Q3 cross.Q3 name:'Q3'.
Q4 _ sketch point:3.5@1.5.
Q4 cross.Q4 name:'Q4'.
Q5 _ sketch point:-3.5@2.5.
Q5 cross.Q5 name:'Q5'.
Q6 _ sketch point:2@-3.5.
Q6 cross.Q6 name:'Q6'.

{ Q1.Q2.Q3.Q4.Q5.Q6 } do: [ :X |
		| Y Z x y xc1 yc p q |
x _ sketch line:X to:R.
y _ sketch line:X to:S.
xc1 _ sketch intersectionOf:x and:c1.
xc1 hide.
yc _ sketch intersectionOf:y and:c.
yc hide.
p _ sketch line:P to:xc1.
p hide.
Y _ sketch intersectionOf:p and:c.
Y hide.
p _ sketch line:S to:Y.
Y _ sketch intersectionOf:x and:p.
q _ sketch line:P to:yc.
q hide.
Z _ sketch intersectionOf:q and:c1.
Z hide.
q _ sketch line:R to:Z.
Z _ sketch intersectionOf:y and:q.
hexagon add:Z.
].

lineOfPascalBlock value:hexagon.
