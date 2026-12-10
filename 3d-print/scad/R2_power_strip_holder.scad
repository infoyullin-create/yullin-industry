// 율린 공간활용 3D 프린팅 · R2 책상 밑 멀티탭 거치대
// 쓰는 멀티탭 단면 크기에 맞춰 출력합니다. 2개를 멀티탭 양쪽 끝에 나사로 고정.

/* [멀티탭] */
// 멀티탭 폭 (mm)
strip_w = 55;
// 멀티탭 높이 (mm)
strip_h = 40;

/* [거치대] */
// 길이 = 출력 높이 (mm)
len = 40;
lip = 15;

/* [Hidden] */
$fn = 40;
t = 3.2;
fl = 20;
clr = 1;

module profile() {
  translate([-fl, -4]) square([fl + t, 4]);
  translate([0, -(strip_h + clr + t)]) square([t, strip_h + clr + t]);
  translate([0, -(strip_h + clr + t)]) square([strip_w + clr + 2 * t, t]);
  translate([strip_w + clr + t, -(strip_h + clr + t)]) square([t, lip + t]);
  polygon([[-7, -4], [0, -4], [0, -11]]);
}

difference() {
  linear_extrude(len) offset(r = 1) offset(delta = -1) offset(r = -2) offset(delta = 2) profile();
  for (z = [10, len - 10])
    translate([-14, 0, z]) {
      rotate([90, 0, 0]) translate([0, 0, -1]) cylinder(d = 4.4, h = 10);
      translate([0, -4.01, 0]) rotate([-90, 0, 0]) cylinder(d1 = 8.6, d2 = 4.4, h = 2.2);
    }
}
