# Deployment Guide

## Prerequisites

- Node.js >= 16.0.0
- npm >= 8.0.0
- Docker (optional)
- MongoDB (production)
- Redis (production)

## Environment Setup

### 1. Clone Repository
```bash
git clone https://github.com/chitraharshatech/enterprise-platform.git
cd enterprise-platform
```

### 2. Install Dependencies
```bash
npm install
```

### 3. Environment Configuration
```bash
cp .env.example .env
# Edit .env with your configuration
```

## Development Deployment

```bash
npm run dev
```

Access at: http://localhost:3000

## Production Deployment

### Option 1: Traditional Server

```bash
# Build application
npm run build

# Start production server
npm start
```

### Option 2: Docker Deployment

```bash
# Build Docker image
docker build -t chitraharshatech-platform .

# Run container
docker run -p 3000:3000 chitraharshatech-platform
```

### Option 3: Docker Compose

```bash
# Start all services
docker-compose up -d

# Scale services
docker-compose up -d --scale api=3
```

## Cloud Deployment

### AWS ECS

```bash
# Configure AWS CLI
aws configure

# Deploy to ECS
npm run deploy:aws
```

### Kubernetes

```bash
# Apply configurations
kubectl apply -f k8s/

# Check deployment status
kubectl get pods
```

### Heroku

```bash
# Login to Heroku
heroku login

# Create app
heroku create chitraharshatech-platform

# Deploy
git push heroku main
```

## Environment Variables

Required environment variables:

```env
NODE_ENV=production
PORT=3000
MONGODB_URI=mongodb://localhost:27017/chitraharshatech
REDIS_URL=redis://localhost:6379
JWT_SECRET=your-jwt-secret
```

## Database Setup

### MongoDB
```bash
# Start MongoDB
mongod --dbpath /data/db

# Create database
mongo chitraharshatech
```

### Redis
```bash
# Start Redis
redis-server

# Test connection
redis-cli ping
```

## SSL/HTTPS Setup

### Using Let's Encrypt
```bash
# Install Certbot
sudo apt install certbot

# Generate certificate
sudo certbot certonly --standalone -d yourdomain.com

# Configure Nginx
sudo nano /etc/nginx/sites-available/chitraharshatech
```

## Monitoring

### Health Checks
```bash
curl http://localhost:3000/api/health
```

### Logs
```bash
# View application logs
tail -f logs/app.log

# Docker logs
docker logs chitraharshatech-platform
```

## Backup Strategy

### Database Backup
```bash
# MongoDB backup
mongodump --db chitraharshatech --out /backup/

# Restore
mongorestore /backup/chitraharshatech/
```

### File Backup
```bash
# Create backup
tar -czf backup-$(date +%Y%m%d).tar.gz uploads/ logs/

# Automated backup script
0 2 * * * /path/to/backup-script.sh
```

## Performance Optimization

### Nginx Configuration
```nginx
server {
    listen 80;
    server_name yourdomain.com;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### PM2 Process Manager
```bash
# Install PM2
npm install -g pm2

# Start application
pm2 start server/index.js --name "chitraharshatech"

# Monitor
pm2 monit
```

## Troubleshooting

### Common Issues

1. **Port already in use**
   ```bash
   lsof -ti:3000 | xargs kill -9
   ```

2. **Database connection failed**
   ```bash
   # Check MongoDB status
   systemctl status mongod
   ```

3. **Memory issues**
   ```bash
   # Increase Node.js memory
   node --max-old-space-size=4096 server/index.js
   ```

## Security Checklist

- [ ] HTTPS enabled
- [ ] Environment variables secured
- [ ] Database access restricted
- [ ] Regular security updates
- [ ] Firewall configured
- [ ] Backup strategy implemented

## Support

For deployment issues:
- Email: devops@chitraharshatech.com
- Documentation: https://docs.chitraharshatech.com
- Status Page: https://status.chitraharshatech.com