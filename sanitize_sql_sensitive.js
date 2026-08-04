const fs = require('fs');
const path = 'hospital.sql';
const lines = fs.readFileSync(path, 'utf8').split('\n');
const out = [];
let replacedDoctors = 0;
let replacedDepts = 0;
for (const line of lines) {
  if (line.startsWith('INSERT INTO `t_doctor` VALUES')) {
    const parts = line.split(',');
    if (parts.length >= 5) {
      const nameField = parts[4].trim();
      if (nameField.startsWith("'") && nameField.endsWith("'") && nameField.length > 2) {
        const name = nameField.slice(1, -1);
        const placeholder = 'DOCTOR_' + (name.charCodeAt(0) % 1000);
        parts[4] = " '" + placeholder + "'";
        out.push(parts.join(','));
        replacedDoctors++;
        continue;
      }
    }
  }
  if (line.startsWith('INSERT INTO `t_hospital` VALUES')) {
    out.push("INSERT INTO `t_hospital` VALUES (2, '示例医院', '示例医院', 'rcxxk', 2, '/image/pics/logo.png', '', NULL, NULL, NULL, '示例地址', 0.0000000, 0.0000000, '00000000', '示例介绍', 0, 0, 'admin', '2021-06-21 17:21:57', NULL, '2026-03-19 11:07:40');");
    continue;
  }
  if (line.startsWith('INSERT INTO `t_department` VALUES')) {
    // Replace everything between '', '', '', '...' and ', 0, 0, 0, 0 with '示例科室介绍'
    const replaced = line.replace(/( '', '', '', ')([\s\S]*?)(', 0, 0, 0, 0)/, "$1示例科室介绍$3");
    out.push(replaced);
    if (replaced !== line) replacedDepts++;
    continue;
  }
  out.push(line);
}
fs.writeFileSync(path, out.join('\n'), 'utf8');
console.log('Replaced doctors:', replacedDoctors, 'depts:', replacedDepts);
