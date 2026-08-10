package com.expensetracker.expense_tracker_api.dto;

import com.expensetracker.expense_tracker_api.model.Category;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ExpenseResponse {
    private Long id;
    private String title;
    private double amount;
    private Category category;
    private String customCategoryLabel;
    private LocalDate date;
}