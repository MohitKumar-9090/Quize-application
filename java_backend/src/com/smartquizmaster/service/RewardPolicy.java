package com.smartquizmaster.service;

import com.smartquizmaster.model.PerformanceReport;

public interface RewardPolicy {
    int calculateXp(PerformanceReport report);
}
