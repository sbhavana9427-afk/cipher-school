const sharp = require('sharp');
const path = require('path');

const svgPath = path.join(__dirname, 'icon.svg');
const icoPath = path.join(__dirname, 'icon.ico');

sharp(svgPath)
  .resize(256, 256)
  .toFile(icoPath, (err, info) => {
    if (err) {
      console.error('Error converting icon:', err);
    } else {
      console.log('Icon converted to ICO:', icoPath);
    }
  });
