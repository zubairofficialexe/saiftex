package com.saiftextiles.model;

import java.time.LocalDateTime;

public class Inquiry {
    private final long id;
    private final String clientName;
    private final String company;
    private final String email;
    private final String phone;
    private final String yarnType;
    private final String monthlyVolume;
    private final String duration;
    private final String message;
    private final boolean longTerm;
    private final LocalDateTime submittedAt;

    public Inquiry(long id, String clientName, String company, String email, String phone,
                   String yarnType, String monthlyVolume, String duration, String message,
                   boolean longTerm, LocalDateTime submittedAt) {
        this.id = id;
        this.clientName = clientName;
        this.company = company;
        this.email = email;
        this.phone = phone;
        this.yarnType = yarnType;
        this.monthlyVolume = monthlyVolume;
        this.duration = duration;
        this.message = message;
        this.longTerm = longTerm;
        this.submittedAt = submittedAt;
    }

    public long getId() { return id; }
    public String getClientName() { return clientName; }
    public String getCompany() { return company; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getYarnType() { return yarnType; }
    public String getMonthlyVolume() { return monthlyVolume; }
    public String getDuration() { return duration; }
    public String getMessage() { return message; }
    public boolean isLongTerm() { return longTerm; }
    public LocalDateTime getSubmittedAt() { return submittedAt; }
}
