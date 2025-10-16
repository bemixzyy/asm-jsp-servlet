package com.example.demo3.entity;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
@AllArgsConstructor

public class LoginInformation {
    private String username;
    private String password;

    public LoginInformation() {
        this.username = "";
        this.password = "";
    }
}
