# 🎯 Synthetic Data Generator for AI/ML Model Training

A comprehensive test container-based synthetic data generator designed to create realistic datasets for training AI/ML models in microservice environments.

## 🏗️ Architecture Overview

```
synthetic-data-generator/
├── src/main/java/com/kb/synthetic/
│   ├── model/                    # Data models for synthetic entities
│   │   ├── PullRequest.java     # PR data with performance impact
│   │   ├── SystemRun.java       # System run metrics and results
│   │   ├── ServiceMetrics.java  # Service-level performance metrics
│   │   ├── EcommerceFlow.java   # E-commerce user journey flows
│   │   ├── FlowStep.java        # Individual flow steps
│   │   └── enums/               # Supporting enumerations
│   ├── repository/              # JPA repositories for data access
│   ├── service/                 # Core business logic
│   │   ├── SyntheticDataGeneratorService.java
│   │   └── MLDatasetExporterService.java
│   ├── config/                  # Configuration classes
│   └── SyntheticDataGeneratorApplication.java
├── src/test/java/               # TestContainers-based tests
└── src/main/resources/          # Configuration files
```

## 🚀 Quick Start

### Prerequisites
- **Java 17+**
- **Maven 3.8+**
- **PostgreSQL 15+** (for production)
- **Docker** (for TestContainers)

### Installation

1. **Clone and Build**
   ```bash
   cd synthetic-data-generator
   mvn clean install
   ```

2. **Run with Default Settings**
   ```bash
   mvn spring-boot:run -Dspring-boot.run.arguments="generate 1000 5 ./ml-datasets"
   ```

3. **Run Tests**
   ```bash
   mvn test
   ```

## 📊 Generated Data Overview

### 1. Pull Request Data (~50k records)
- **PR Metadata**: Author, title, description, labels
- **Code Changes**: Lines added/deleted, files changed
- **Performance Impact**: Response time changes, throughput impact
- **Quality Metrics**: Test coverage, code complexity
- **Temporal Patterns**: Creation time, merge time, review cycles

### 2. System Run Data (~50k records)
- **Execution Metrics**: Duration, success rate, resource usage
- **Service Health**: CPU, memory, disk, network utilization
- **Test Results**: Pass/fail rates, performance benchmarks
- **Environment Data**: Staging, production, test environment metrics

### 3. E-commerce Flow Data (~50k records)
- **User Journeys**: Complete user interaction flows
- **Business Metrics**: Conversion rates, cart abandonment
- **Performance Data**: Page load times, API response times
- **Error Patterns**: Failed transactions, timeout scenarios

## 🤖 ML Model Training

### Generated Models
- **Anomaly Detection**: Identify unusual patterns in system behavior
- **PR Impact Prediction**: Predict the impact of code changes
- **Service Health Monitoring**: Predict service failures
- **E-commerce Conversion**: Predict user conversion likelihood
- **System Performance**: Predict performance degradation

### Model Features
- **Temporal Features**: Time-based patterns and seasonality
- **Statistical Features**: Mean, median, standard deviation
- **Categorical Features**: Service types, environments, user segments
- **Derived Features**: Ratios, percentages, trend indicators

## 🔧 Configuration

### Application Properties
```yaml
synthetic:
  data-generation:
    enabled: true
    batch-size: 1000
    output-directory: ./ml-datasets
  
  models:
    pr-impact:
      enabled: true
      features: 15
    anomaly-detection:
      enabled: true
      threshold: 0.8
    service-health:
      enabled: true
      monitoring-interval: 300
```

## 📈 Performance

### Resource Requirements
- **Memory**: ~2GB for 50k records
- **CPU**: ~4 cores recommended
- **Storage**: ~500MB for generated datasets
- **Database**: PostgreSQL with 1GB+ storage

### Scalability
- **Batch Processing**: Configurable batch sizes
- **Parallel Generation**: Multi-threaded data generation
- **Memory Management**: Efficient memory usage for large datasets
- **Database Optimization**: Indexed queries and connection pooling

## 🧪 Testing

### TestContainers Integration
```java
@Testcontainers
class SyntheticDataGeneratorTest {
    
    @Container
    static PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>("postgres:15")
            .withDatabaseName("test_db")
            .withUsername("test_user")
            .withPassword("test_password");
    
    @Test
    void shouldGenerateSyntheticData() {
        // Test implementation
    }
}
```

## 📚 Documentation

- [Architecture Guide](docs/architecture.md)
- [API Documentation](docs/api.md)
- [ML Model Guide](docs/ml-models.md)
- [Deployment Guide](docs/deployment.md)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
