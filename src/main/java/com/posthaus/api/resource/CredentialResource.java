package com.posthaus.api.resource;

import com.posthaus.api.model.CredentialRequest;
import com.posthaus.api.model.CredentialResponse;

import jakarta.enterprise.context.RequestScoped;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

@Path("/credential")
@RequestScoped
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class CredentialResource {
    
    private static final String VALID_KEY = "posthaus-credential";
    private static final String SUCCESS_MESSAGE = "Acesso Permitido";
    private static final String ERROR_MESSAGE = "Acesso Negado";
    
    @POST
    @Path("/validate")
    public Response validateCredential(CredentialRequest request) {
        try {
            System.out.println("Requisição recebida: " + request);
            
            if (request != null && VALID_KEY.equals(request.getXApiKey())) {
                CredentialResponse response = new CredentialResponse(SUCCESS_MESSAGE, true);
                return Response.ok(response).build();
            } else {
                CredentialResponse response = new CredentialResponse(ERROR_MESSAGE, false);
                return Response.status(Response.Status.UNAUTHORIZED).entity(response).build();
            }
            
        } catch (Exception e) {
            System.err.println("Erro ao processar requisição: " + e.getMessage());
            System.err.println("Stack trace: " + e);
            
            CredentialResponse errorResponse = new CredentialResponse("Erro interno do servidor", false);
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR).entity(errorResponse).build();
        }
    }
    
    @GET
    @Path("/status")
    public Response getStatus() {
        CredentialResponse response = new CredentialResponse("Serviço funcionando", true);
        return Response.ok(response).build();
    }
}