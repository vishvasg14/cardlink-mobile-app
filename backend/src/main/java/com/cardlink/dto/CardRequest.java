package com.cardlink.dto;

import lombok.Data;
import java.util.List;

@Data
public class CardRequest {
    private String fullName;
    private String jobTitle;
    private String company;
    private String email;
    private String phone;
    private String website;
    private String address;
    private String imageUrl;
    private List<String> tags;
    private String categoryId;
}
