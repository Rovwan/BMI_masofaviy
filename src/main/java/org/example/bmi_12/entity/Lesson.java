package org.example.bmi_12.entity;



import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "lessons")
@Data
public class Lesson {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String title;

    @Column(columnDefinition = "TEXT")
    private String content;

    private String videoUrl;
    private String attachmentUrl;
    private Integer duration; // daqiqalarda

    @Column(nullable = false)
    private Integer orderNumber;

    @Column(nullable = false)
    private LocalDateTime createdAt;

    // Relationships
    @ManyToOne
    @JoinColumn(name = "course_id", nullable = false)
    private Course course;

    @OneToMany(mappedBy = "lesson")
    private List<LessonProgress> progresses;

    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
    }
}
