// 율린 공간활용 3D 프린팅 · E2 현관문 자석 키 트레이
// 철문 안쪽에 자석으로 붙입니다. 위 고리 3개는 45° 기울어 서포트 없이 출력됩니다.
// 자석: 지름 12 × 3mm 네오디뮴 4개, 출력 후 뒷면 홈에 접착.

/* [크기] */
width = 140;
tray_d = 52;
tray_h = 36;
plate_h = 110;
hooks = 3;

/* [자석] */
mag_d = 12;
mag_t = 3;

/* [Hidden] */
$fn = 48;
pt = 4;
w = 2.4;

module rbox(x, y, z, r) { hull() for (i = [r, x - r], j = [r, y - r]) translate([i, j, 0]) cylinder(r = r, h = z); }

difference() {
  union() {
    rbox(width, pt, plate_h, 1.5);
    difference() {
      rbox(width, tray_d, tray_h, 6);
      translate([w, pt - 0.01, w]) rbox(width - 2 * w, tray_d - pt - w, tray_h, 4);
      translate([width / 2, tray_d + 1, tray_h]) rotate([90, 0, 0]) scale([1.8, 1, 1]) cylinder(r = 10, h = 10);
    }
    for (i = [1 : hooks]) {
      x = width * i / (hooks + 1);
      hull() {
        translate([x, pt - 1, plate_h - 46]) sphere(d = 7);
        translate([x, pt + 13, plate_h - 46 + 14]) sphere(d = 7);
      }
    }
  }
  for (x = [24, width - 24], z = [22, plate_h - 22])
    translate([x, -0.01, z]) rotate([-90, 0, 0]) {
      cylinder(d = mag_d + 0.4, h = mag_t + 0.2);
      rotate([0, 0, -135]) cube([(mag_d + 0.4) / 2, (mag_d + 0.4) / 2, mag_t + 0.2]);
    }
}
