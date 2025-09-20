package com.posthaus.api.model;

import com.fasterxml.jackson.annotation.JsonProperty;

public class CredentialRequest {
    
    @JsonProperty("x-api-key")
    private String xApiKey;
    
    public CredentialRequest() {
    }
    
    public CredentialRequest(String xApiKey) {
        this.xApiKey = xApiKey;
    }
    
    public String getXApiKey() {
        return xApiKey;
    }
    
    public void setXApiKey(String xApiKey) {
        this.xApiKey = xApiKey;
    }
    
    @Override
    public String toString() {
        return "CredentialRequest{" +
                "xApiKey='" + xApiKey + '\'' +
                '}';
    }
}