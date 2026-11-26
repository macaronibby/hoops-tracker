package com.hoopstracker.backend.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.relational.core.mapping.MappedCollection;
import org.springframework.data.relational.core.mapping.Table;
import java.time.LocalDate;
import java.util.List;
import java.util.ArrayList;
@Table("sessions")
public class Session {

  @Id 
  private Long id;
  private Long userId;
  private LocalDate sessionDate;
  private String focusArea;
  private String notes;
  
  @MappedCollection(idColumn = "session_id", keyColumn = "sort_order")
  private List<WorkoutEntry> workouts = new ArrayList<WorkoutEntry>();

  public Session(
    Long id,
    Long userId,
    LocalDate sessionDate,
    String focusArea,
    String notes,
    List<WorkoutEntry> workouts
  ) {
    this.id = id;
    this.userId = userId;
    this.sessionDate = sessionDate;
    this.focusArea = focusArea;
    this.notes = notes;
    this.workouts = workouts;
  }

  public Long getId() {
      return id;
  }

  public Long getUserId() {
      return userId;
  }

  public LocalDate getSessionDate() {
      return sessionDate;
  }

  public String getFocusArea() {
      return focusArea;
  }

  public String getNotes() {
      return notes;
  }

  public List<WorkoutEntry> getWorkouts() {
      return workouts;
  }
}
