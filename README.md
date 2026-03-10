# Global Student Portal Dependency Graph

This project creates a **component dependency graph** for the Global Student Portal and calculates **stability metrics** using Neo4j.

## Components
- AuthService
- StudentService
- CourseService
- EnrollmentService
- NotificationService
- ReportingService

## Stability Metrics
- **Fan-in:** incoming dependencies
- **Fan-out:** outgoing dependencies
- **I (Instability):** I = Fan-out / (Fan-in + Fan-out)

## Setup
1. Start Neo4j using Docker Compose:
   ```bash
   docker-compose up -d