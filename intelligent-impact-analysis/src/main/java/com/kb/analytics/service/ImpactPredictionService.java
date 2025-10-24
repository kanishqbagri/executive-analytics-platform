package com.kb.analytics.service;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.HashMap;

@Service
public class ImpactPredictionService {
    
    public Map<String, Object> predictImpact(Map<String, Object> prData) {
        // AI/ML impact prediction logic
        Map<String, Object> prediction = new HashMap<>();
        
        // Extract features from PR data
        int linesChanged = (Integer) prData.getOrDefault("linesChanged", 0);
        int filesChanged = (Integer) prData.getOrDefault("filesChanged", 0);
        String serviceName = (String) prData.getOrDefault("serviceName", "unknown");
        
        // Calculate impact score (simplified algorithm)
        double impactScore = calculateImpactScore(linesChanged, filesChanged, serviceName);
        
        prediction.put("impactScore", impactScore);
        prediction.put("riskLevel", determineRiskLevel(impactScore));
        prediction.put("affectedServices", getAffectedServices(serviceName));
        prediction.put("confidence", 0.85);
        prediction.put("recommendations", generateRecommendations(impactScore));
        
        return prediction;
    }
    
    private double calculateImpactScore(int linesChanged, int filesChanged, String serviceName) {
        // Simplified impact calculation
        double baseScore = (linesChanged * 0.1) + (filesChanged * 0.5);
        
        // Adjust based on service criticality
        if (serviceName.contains("gateway") || serviceName.contains("user")) {
            baseScore *= 1.5; // Higher impact for critical services
        }
        
        return Math.min(baseScore, 10.0); // Cap at 10
    }
    
    private String determineRiskLevel(double impactScore) {
        if (impactScore >= 7.0) return "HIGH";
        if (impactScore >= 4.0) return "MEDIUM";
        return "LOW";
    }
    
    private String[] getAffectedServices(String serviceName) {
        // Simplified service dependency mapping
        if (serviceName.contains("user")) {
            return new String[]{"user-service", "order-service", "notification-service"};
        } else if (serviceName.contains("product")) {
            return new String[]{"product-service", "order-service"};
        }
        return new String[]{serviceName};
    }
    
    private String[] generateRecommendations(double impactScore) {
        if (impactScore >= 7.0) {
            return new String[]{
                "Run comprehensive integration tests",
                "Perform staging environment validation",
                "Schedule maintenance window for deployment"
            };
        } else if (impactScore >= 4.0) {
            return new String[]{
                "Run API contract tests",
                "Validate service dependencies"
            };
        }
        return new String[]{"Standard testing procedures"};
    }
}
