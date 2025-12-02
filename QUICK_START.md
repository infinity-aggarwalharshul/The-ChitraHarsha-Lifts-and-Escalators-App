# Quick Start Guide

## 🚀 Get Started in 3 Steps

### Step 1: Install Node.js
Download and install Node.js from [nodejs.org](https://nodejs.org/) (version 16 or higher)

### Step 2: Install Dependencies
```bash
npm install
```

### Step 3: Start the Platform
```bash
npm start
```

## 🌐 Access the Platform

Open your browser and go to: **http://localhost:3000**

## 🎯 Test the Innovation Engine

1. Navigate to the "Innovation Analysis" section
2. Fill in your innovation idea:
   - **Title**: "AI-Powered Smart Elevator"
   - **Description**: "Revolutionary elevator system using AI for predictive maintenance"
   - **Category**: "Technology"
3. Click "Analyze Innovation"
4. View your results with novelty scores and recommendations!

## 🔧 Troubleshooting

### Common Issues:

**Port already in use:**
```bash
# Kill process on port 3000
npx kill-port 3000
npm start
```

**Module not found errors:**
```bash
# Clear cache and reinstall
npm cache clean --force
rm -rf node_modules
npm install
```

**Permission errors on Windows:**
```bash
# Run as administrator or use:
npm config set prefix %APPDATA%\npm
```

## 📱 Features Available

✅ **AI Innovation Analysis** - Test your ideas for novelty and impact
✅ **Real-time Results** - Get instant feedback on innovation potential  
✅ **Patent Assessment** - Evaluate patent potential automatically
✅ **Market Analysis** - Understand market viability scores
✅ **Responsive Design** - Works on desktop, tablet, and mobile

## 🛠️ Development Mode

For development with auto-reload:
```bash
npm run dev
```

## 🐳 Docker Deployment

```bash
# Build image
docker build -t chitraharshatech-platform .

# Run container
docker run -p 3000:3000 chitraharshatech-platform
```

## 📞 Support

- **Email**: support@chitraharshatech.com
- **Documentation**: See README.md for complete documentation
- **Issues**: Report bugs via GitHub Issues

---

**Made with ❤️ in India** 🇮🇳