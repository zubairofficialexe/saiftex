package com.saiftextiles.repository;

import com.saiftextiles.model.Inquiry;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ConcurrentLinkedDeque;
import java.util.stream.Collectors;

public class InquiryRepository {
    private final ConcurrentLinkedDeque<Inquiry> inquiries = new ConcurrentLinkedDeque<>();

    public InquiryRepository() {
        seedDemoData();
    }

    public void add(Inquiry inquiry) {
        inquiries.addFirst(inquiry);
    }

    public List<Inquiry> findAll() {
        return new ArrayList<>(inquiries);
    }

    public List<Inquiry> findFiltered(String filter, String query) {
        String normalizedFilter = filter == null ? "all" : filter.trim().toLowerCase(Locale.ROOT);
        String q = query == null ? "" : query.trim().toLowerCase(Locale.ROOT);

        return inquiries.stream()
                .filter(i -> switch (normalizedFilter) {
                    case "longterm" -> i.isLongTerm();
                    case "shortterm" -> !i.isLongTerm();
                    default -> true;
                })
                .filter(i -> q.isBlank()
                        || contains(i.getClientName(), q)
                        || contains(i.getCompany(), q)
                        || contains(i.getEmail(), q)
                        || contains(i.getYarnType(), q))
                .collect(Collectors.toList());
    }

    public long countAll() {
        return inquiries.size();
    }

    public long countLongTerm() {
        return inquiries.stream().filter(Inquiry::isLongTerm).count();
    }

    public long countThisMonth() {
        LocalDate now = LocalDate.now();
        return inquiries.stream()
                .filter(i -> i.getSubmittedAt() != null)
                .filter(i -> i.getSubmittedAt().toLocalDate().getMonth() == now.getMonth()
                        && i.getSubmittedAt().toLocalDate().getYear() == now.getYear())
                .count();
    }

    private boolean contains(String value, String q) {
        return value != null && value.toLowerCase(Locale.ROOT).contains(q);
    }

    private void seedDemoData() {
        LocalDateTime now = LocalDateTime.now();
        inquiries.add(new Inquiry(
                1001L, "Rajesh Kumar", "Kumar Fabrics Ltd.", "rajesh@kumarfabrics.com", "+91 98001 12345",
                "Polyester", "300000", "12 Months", "Grey cloth supply", true, now.minusDays(3)
        ));
        inquiries.add(new Inquiry(
                1002L, "Priya Mehta", "Mehta Exports", "priya@mehtaexports.in", "+91 97002 55678",
                "PC Blend (Polyester-Cotton)", "500000", "24 Months", "Long-term contract enquiry", true, now.minusDays(1)
        ));
        inquiries.add(new Inquiry(
                1003L, "Anil Sharma", "", "anil.sharma@gmail.com", "",
                "Cotton", "50000", "3 Months", "Sample run", false, now.minusDays(5)
        ));
    }
}
