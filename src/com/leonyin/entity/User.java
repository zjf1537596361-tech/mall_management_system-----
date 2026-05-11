package com.leonyin.entity;

import java.util.Date;

public class User {
    private String id;
    private String username;
    private String password;
    private String email;
    private String phone;
    private int status;       // 0: 禁用, 1: 正常, 2: 审核中, 3:请求拒绝
    private int type;         // 0: 普通用户, 1: 管理员, 2:销售人员
    private long registerTime;
    private int idDelete;     // 0: 未删除, 1: 已删除

    // Getters and Setters

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public int getType() {
        return type;
    }

    public void setType(int type) {
        this.type = type;
    }

    public long getRegisterTime() {
        return registerTime;
    }

    public void setRegisterTime(long registerTime) {
        this.registerTime = registerTime;
    }

    public int getIdDelete() {
        return idDelete;
    }

    public void setIdDelete(int idDelete) {
        this.idDelete = idDelete;
    }


    //--------------------------//

    public Date getRegisterDate(){
        return new Date(this.registerTime);
    }
}
