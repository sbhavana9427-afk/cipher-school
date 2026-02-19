const fs = require('fs');
const path = require('path');

// Create a simple SVG icon
const svgIcon = `<svg width="256" height="256" viewBox="0 0 256 256" xmlns="http://www.w3.org/2000/svg">
  <rect width="256" height="256" fill="#4A90E2" rx="32"/>
  <text x="128" y="140" font-size="120" font-weight="bold" fill="white" text-anchor="middle" font-family="Arial">CS</text>
  <circle cx="128" cy="128" r="125" fill="none" stroke="white" stroke-width="3"/>
</svg>`;

const iconPath = path.join(__dirname, 'icon.svg');
fs.writeFileSync(iconPath, svgIcon);
console.log('Icon created at:', iconPath);

// For Windows, you'll need to convert this SVG to ICO format
// You can use an online converter like https://convertio.co/svg-ico/ or use a tool like ImageMagick
// Or install a npm package: npm install --save-dev @jimp/jimp
