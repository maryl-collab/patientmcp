import ballerina/http;
import ballerina/log;
import ballerina/mcp.v2 as mcpv2;

final http:Client apiClient = check new ("https://virtserver.swaggerhub.com/Keralty1/patient-api/1.0.0");
listener mcpv2:StreamableHttpListener mcpListener = check new (9090);

@mcpv2:StreamableHttpServiceConfig {
    info: {
        name: "\"Patient_API\"",
        version: "\"1.0.0\""
    }
}
service mcpv2:StreamableHttpService /patient_api on mcpListener {

    # actualizarDatosBasicos
    #
    # + payload -
    # + return - The API response, or an error if the request fails
    isolated remote function actualizarDatosBasicos(updateBasicData_body payload) returns json|error {
        log:printInfo("Proxying request to: " + string `/updateBasicData`);
        json response = check apiClient->post(string `/updateBasicData`, payload);
        return response;
    }

    # actualizarDatosContacto
    #
    # + payload -
    # + return - The API response, or an error if the request fails
    isolated remote function actualizarDatosContacto(updateContactInformation_body payload) returns json|error {
        log:printInfo("Proxying request to: " + string `/updateContactInformation`);
        json response = check apiClient->post(string `/updateContactInformation`, payload);
        return response;
    }

    # consultarAlertasPacientes
    #
    # + payload -
    # + return - The API response, or an error if the request fails
    isolated remote function consultarAlertasPacientes(consultAlerts_body payload) returns json|error {
        log:printInfo("Proxying request to: " + string `/consultAlerts`);
        json response = check apiClient->post(string `/consultAlerts`, payload);
        return response;
    }

    # consultarDatosBasicos
    #
    # + identificationNumber - Número de identificación de la persona a buscar
    # + identificationType - Código del tipo de identificación de la persona a buscar, possibles valores ver parametrica TipoIdentificacion
    # + firstName - primer nombre de la persona a buscar
    # + secondName - Segundo nombre de la persona a buscar
    # + firstFamily - Primer apellido de la persona a buscar
    # + secondFamily - Segundo apellido de la persona a buscar
    # + birthDate - fecha de nacimiento de la persona a buscar formato YYYYMMDD
    # + return - The API response, or an error if the request fails
    isolated remote function consultarDatosBasicos(string identificationNumber, string identificationType, string firstName, string secondName, string firstFamily, string secondFamily, string birthDate) returns json|error {
        log:printInfo("Proxying request to: " + string `/basicData?identificationNumber=${identificationNumber}&identificationType=${identificationType}&firstName=${firstName}&secondName=${secondName}&firstFamily=${firstFamily}&secondFamily=${secondFamily}&birthDate=${birthDate}`);
        json response = check apiClient->get(string `/basicData?identificationNumber=${identificationNumber}&identificationType=${identificationType}&firstName=${firstName}&secondName=${secondName}&firstFamily=${firstFamily}&secondFamily=${secondFamily}&birthDate=${birthDate}`);
        return response;
    }

    # consultarDatosContacto
    #
    # + identificationNumber - Número de identificación de la persona a buscar
    # + identificationType - Código del tipo de identificación de la persona a buscar, possibles valores ver parametrica TipoIdentificacion
    # + return - The API response, or an error if the request fails
    isolated remote function consultarDatosContacto(string identificationNumber, string identificationType) returns json|error {
        log:printInfo("Proxying request to: " + string `/contactInformation?identificationNumber=${identificationNumber}&identificationType=${identificationType}`);
        json response = check apiClient->get(string `/contactInformation?identificationNumber=${identificationNumber}&identificationType=${identificationType}`);
        return response;
    }

    # crearDatosContacto
    #
    # + payload -
    # + return - The API response, or an error if the request fails
    isolated remote function crearDatosContacto(CreateContactInformation_body payload) returns json|error {
        log:printInfo("Proxying request to: " + string `/CreateContactInformation`);
        json response = check apiClient->post(string `/CreateContactInformation`, payload);
        return response;
    }

    # post_createBasicData
    #
    # + payload -
    # + return - The API response, or an error if the request fails
    isolated remote function postCreateBasicData(createBasicData_body payload) returns json|error {
        log:printInfo("Proxying request to: " + string `/createBasicData`);
        json response = check apiClient->post(string `/createBasicData`, payload);
        return response;
    }

}
