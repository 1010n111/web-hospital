const fs = require('fs');
const content = fs.readFileSync('hospital.sql', 'utf8');
const lines = content.split('\n');

// Check 1: No localhost source header
const hasLocalhostHeader = lines.slice(0, 5).some(l => l.includes('localhost'));
if (hasLocalhostHeader) {
  console.error('FAIL: localhost header found');
  process.exit(1);
}

// Check 2: No hardcoded 123456 password
if (content.includes("'123456'")) {
  console.error('FAIL: hardcoded password found');
  process.exit(1);
}

// Check 3: sys_config init password is placeholder
const sysConfigMatch = content.match(/INSERT INTO `sys_config` VALUES \(2, '用户管理-账号初始密码', 'sys\.user\.initPassword', '([^']+)'/);
if (!sysConfigMatch || sysConfigMatch[1] !== 'YOUR_INIT_PASSWORD') {
  console.error('FAIL: sys_config init password not sanitized');
  process.exit(1);
}

// Check 4: Table and insert counts
const tableCount = (content.match(/^CREATE TABLE/gm) || []).length;
const insertCount = (content.match(/^INSERT INTO/gm) || []).length;
if (tableCount !== 34 || insertCount !== 389) {
  console.error(`FAIL: expected 34 tables and 389 inserts, got ${tableCount} tables and ${insertCount} inserts`);
  process.exit(1);
}

console.log('SQL verification passed');
console.log(`Tables: ${tableCount}, Inserts: ${insertCount}`);
console.log('No localhost header, no hardcoded password, sys_config sanitized');
