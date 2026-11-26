package com.hoopstracker.backend.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.relational.core.mapping.Table;

@Table("workout_entries")
public class WorkoutEntry {
  
  @Id
  private Long id;
  private String drillName;
  private Integer shotsAttempted;
  private Integer shotsMade;
  private int durationMinutes;
  private int sortOrder;

  private WorkoutEntry(
      Long id, 
      String drillName, 
      Integer shotsAttempted, 
      Integer shotsMade, 
      int durationMinutes, 
      int sortOrder
    ) {
    this.id = id;
    this.drillName = drillName;
    this.shotsAttempted = shotsAttempted;
    this.shotsMade = shotsMade;
    this.durationMinutes = durationMinutes;
    this.sortOrder = sortOrder;
  }

  public Long getId() {
      return id;
  }

  public String getDrillName() {
      return drillName;
  }

  public Integer getShotsAttempted() {
      return shotsAttempted;
  }

  public Integer getShotsMade() {
      return shotsMade;
  }

  public int getDurationMinutes() {
      return durationMinutes;
  }

  public int getSortOrder() {
      return sortOrder;
  }
}
