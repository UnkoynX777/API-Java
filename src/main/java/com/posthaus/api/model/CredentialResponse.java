package com.posthaus.api.model;

public class CredentialResponse {
    
    private String message;
    private boolean success;
    
    public CredentialResponse() {
    }
    
    public CredentialResponse(String message, boolean success) {
        this.message = message;
        this.success = success;
    }
    
    public String getMessage() {
        return message;
    }
    
    public void setMessage(String message) {
        this.message = message;
    }
    
    public boolean isSuccess() {
        return success;
    }
    
    public void setSuccess(boolean success) {
        this.success = success;
    }
    
    @Override
    public String toString() {
        return "CredentialResponse{" +
                "message='" + message + '\'' +
                ", success=" + success +
                '}';
    }
}