# API Documentation

## Base URL
```
Production: https://api.chitraharshatech.com/v2
Development: http://localhost:3000/api
```

## Authentication
All API requests require authentication via JWT tokens.

```bash
Authorization: Bearer <jwt-token>
```

## Endpoints

### Authentication

#### Register User
```http
POST /auth/register
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123",
  "profile": {
    "name": "John Doe",
    "department": "Engineering",
    "role": "Senior Engineer"
  }
}
```

**Response:**
```json
{
  "message": "User registered successfully",
  "token": "jwt-token-here",
  "user": {
    "id": "user-id",
    "email": "user@example.com",
    "profile": {...}
  }
}
```

#### Login User
```http
POST /auth/login
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123"
}
```

### Innovation Analysis

#### Analyze Innovation
```http
POST /innovation/analyze
```

**Request Body:**
```json
{
  "title": "AI-Powered Smart Elevator System",
  "description": "Revolutionary elevator system using AI for predictive maintenance",
  "category": "technology"
}
```

**Response:**
```json
{
  "projectId": "project-id",
  "analysis": {
    "noveltyScore": 87,
    "globalImpactPotential": 92,
    "technicalFeasibility": 78,
    "marketViability": 85,
    "overallScore": 85.5,
    "patentPotential": true,
    "trademarkSuggestions": ["SmartLift AI", "ElevatorTech Pro"],
    "recommendations": [...]
  }
}
```

### Scholar Search

#### Advanced Search
```http
POST /scholar/search
```

**Request Body:**
```json
{
  "query": "artificial intelligence elevator systems",
  "filters": {
    "yearFrom": 2020,
    "yearTo": 2024,
    "sortBy": "relevance",
    "includePatents": true
  }
}
```

### Content Generation

#### Generate SEO Blog
```http
POST /content/generate-blog
```

**Request Body:**
```json
{
  "topic": "Future of Smart Building Technology",
  "keywords": ["smart buildings", "IoT", "automation"],
  "targetLength": 1500,
  "includeImages": true
}
```

## Error Responses

```json
{
  "error": "Error message",
  "details": "Detailed error information",
  "code": "ERROR_CODE"
}
```

## Rate Limits
- Free tier: 100 requests/hour
- Premium tier: 1000 requests/hour
- Enterprise tier: Unlimited

## Status Codes
- `200` - Success
- `201` - Created
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `429` - Rate Limited
- `500` - Server Error