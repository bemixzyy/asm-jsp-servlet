package com.example.demo3.entity;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString

public class RegisterInformation {
    private String username;
    private String email;
    private String password;
    private String confirmPassword;

    public RegisterInformation() {
        this.username = "";
        this.email = "";
        this.password = "";
        this.confirmPassword = "";
    }

    public RegisterInformation(String username, String email, String password, String confirmPassword) {
        this.username = username;
        this.email = email;
        this.password = password;
        this.confirmPassword = confirmPassword;
    }
}
