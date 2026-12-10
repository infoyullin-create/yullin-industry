// 율린 공간활용 3D 프린팅 · B2 칫솔·면도기 벽걸이
// 칫솔 목을 홈에 끼우면 머리가 걸립니다. 등판을 바닥에 눕혀 출력, 서포트 없음. PETG 권장.
// 부착: 등판 뒤 욕실용 양면테이프 또는 나사 2개.

/* [크기] */
width = 130;
plate_h = 60;
shelf_d = 45;
// 칫솔 홈 개수
slots = 4;
// 칫솔 홈 폭 (mm)
slot_w = 8;
// 면도기·치약용 넓은 홈 폭 (0 = 없음)
wide_w = 16;

/* [Hidden] */
$fn = 40;
t = 3;
sh = 4;
depth = 26;
n = slots + (wide_w > 0 ? 1 : 0);

module rbox(x, y, z, r) { hull() for (i = [r, x - r], j = [r, y - r]) translate([i, j, 0]) cylinder(r = r, h = z); }

difference() {
  union() {
    rbox(width, plate_h, t, 4);
    translate([0, plate_h - sh, 0]) rbox(width, sh, shelf_d, 1.2);
    for (x = [0, width / 2 - 1.2, width - 2.4])
      translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(2.4)
        polygon([[plate_h - sh, t], [plate_h - sh, shelf_d * 0.6], [plate_h - sh - shelf_d * 0.6, t]]);
  }
  for (i = [0 : n - 1]) {
    w = (i == n - 1 && wide_w > 0) ? wide_w : slot_w;
    x = width * (i + 0.5) / n;
    translate([x - w / 2, plate_h - sh - 1, shelf_d - depth + w / 2]) cube([w, sh + 2, depth]);
    translate([x, plate_h - sh - 1, shelf_d - depth + w / 2]) rotate([-90, 0, 0]) cylinder(d = w, h = sh + 2);
  }
  for (x = [18, width - 18])
    translate([x, plate_h / 2 - 8, -1]) { cylinder(d = 4.2, h = 10); translate([0, 0, t - 1.6 + 1]) cylinder(d1 = 4.2, d2 = 8, h = 1.61); }
}
