# ChitraHarshaTech Enterprise Platform - Production Dockerfile
# Multi-stage build for optimized production deployment

# =============================================================================
# Stage 1: Build Stage
# =============================================================================
FROM node:18-alpine AS builder

# Set working directory
WORKDIR /app

# Install build dependencies
RUN apk add --no-cache \
    python3 \
    make \
    g++ \
    cairo-dev \
    jpeg-dev \
    pango-dev \
    musl-dev \
    giflib-dev \
    pixman-dev \
    pangomm-dev \
    libjpeg-turbo-dev \
    freetype-dev

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production && npm cache clean --force

# Copy source code
COPY . .

# Build application (if using build process)
RUN npm run build || echo "No build script found"

# =============================================================================
# Stage 2: Production Stage
# =============================================================================
FROM node:18-alpine AS production

# Set environment variables
ENV NODE_ENV=production
ENV PORT=3000
ENV USER=chitraharshatech

# Install runtime dependencies
RUN apk add --no-cache \
    dumb-init \
    curl \
    ca-certificates \
    tzdata \
    && update-ca-certificates

# Create non-root user for security
RUN addgroup -g 1001 -S $USER && \
    adduser -S $USER -u 1001 -G $USER

# Set working directory
WORKDIR /app

# Copy built application from builder stage
COPY --from=builder --chown=$USER:$USER /app/node_modules ./node_modules
COPY --from=builder --chown=$USER:$USER /app/package*.json ./
COPY --from=builder --chown=$USER:$USER /app/server ./server
COPY --from=builder --chown=$USER:$USER /app/public ./public
COPY --from=builder --chown=$USER:$USER /app/index.html ./

# Create necessary directories
RUN mkdir -p /app/logs /app/uploads /app/temp && \
    chown -R $USER:$USER /app

# Switch to non-root user
USER $USER

# Expose port
EXPOSE $PORT

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:$PORT/api/health || exit 1

# Use dumb-init to handle signals properly
ENTRYPOINT ["dumb-init", "--"]

# Start application
CMD ["node", "server/index.js"]

# =============================================================================
# Metadata
# =============================================================================
LABEL maintainer="ChitraHarshaTech Innovations Pvt Ltd <devops@chitraharshatech.com>"
LABEL version="2.0.0"
LABEL description="ChitraHarshaTech Enterprise Platform - Next-Generation Innovation Engine"
LABEL vendor="ChitraHarshaTech Innovations Pvt Ltd"
LABEL license="Proprietary"

# Build arguments for CI/CD
ARG BUILD_DATE
ARG VCS_REF
ARG VERSION

LABEL org.label-schema.build-date=$BUILD_DATE \
      org.label-schema.name="ChitraHarshaTech Enterprise Platform" \
      org.label-schema.description="AI-powered innovation engine with quantum security" \
      org.label-schema.url="https://chitraharshatech.com" \
      org.label-schema.vcs-ref=$VCS_REF \
      org.label-schema.vcs-url="https://github.com/chitraharshatech/enterprise-platform" \
      org.label-schema.vendor="ChitraHarshaTech Innovations Pvt Ltd" \
      org.label-schema.version=$VERSION \
      org.label-schema.schema-version="1.0"