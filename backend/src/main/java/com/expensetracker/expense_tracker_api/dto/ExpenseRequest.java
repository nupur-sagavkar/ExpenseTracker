package com.expensetracker.expense_tracker_api.dto;

import com.expensetracker.expense_tracker_api.model.Category;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.Data;

import java.time.LocalDate;

@Data
public class ExpenseRequest {

    @NotBlank(message = "Title is required")
    private String title;

    @Positive(message = "Amount must be greater than zero")
    private double amount;

    @NotNull(message = "Category is required")
    private Category category;

    private String customCategoryLabel;

    @NotNull(message = "Date is required")
    private LocalDate date;
}