import ballerina/constraint;

public type consultAlerts_body record {
    # Identifica los tipos y números de identificación
    consultAlerts_identifier[] identifier;
    # Objeto que contiene los datos del contrato.
    consultAlerts_coverage coverage?;
    # Aplica cuando se quiere consultar para consulta de alerta especifica
    "T"|"P"|"C"|"M" alerType;
    # fecha de consulta sobre las marcas medicas
    string date?;
    # Filtar por MARCAS MEDICAS vigentes
    string validMedicalBrands?;
    # 'Estados de la Marca Medica:
    # 1 : CONFIRMADA
    # 2 : POR CONFIRMAR
    # 3 : DESCARTADO
    # 4 : FINALIZADO
    # 5 : REMISION
    # 6 : TRASLADO'
    consultAlerts_clinicalStatus[] clinicalStatus?;
};

public type createBasicData_body record {
    string resourceType?;
    # Identifica los tipos y números de identificación. 
    # Para las llaves se deben usar las parametricas de llaves 'Patient'. 
    # Para los valores en la llave 'TIPO_IDENTIFICACION' responde el codigo legal de la parametrica de BH 'TipoIdentificacion'
    createBasicData_identifier[] identifier?;
    # Contiene los nombres de la persona
    createBasicData_name[] name?;
    # gender of the patient  male | female | other | unknown
    string gender?;
    # birthDate of the patient; use YYYY-MM-DD
    string birthDate?;
    # Contiene el estado civil de la persona
    record {} maritalStatus?;
    createBasicData_telecom[] telecom?;
    createBasicData_address[] address?;
    # The registered place of birth of the patient. A sytem may use the address.text if they don't store the birthPlace address in discrete elements.
    record {} extension?;
};

public type updateBasicData_resource_part record {
    string name?;
    string valueCode?;
    string valueString?;
    record {}[] valueCodeableConcept?;
};

public type updateContactInformation_resource_valueContactPoint record {
    # Codigo de identificador de la dirección
    @constraint:String {maxLength: 15}
    string code?;
    # Tipo del telefono, los valores de dominion estan referenciados en el archivo de llaves en la pestaña 'Telecom' 
    @constraint:String {maxLength: 500}
    string system?;
    # Numero del telefono
    @constraint:String {maxLength: 15}
    string value?;
    # Tipo del dirección, ver parametrica BH  TipoDireccion 
    @constraint:String {maxLength: 500}
    string use?;
    @constraint:String {maxLength: 255}
    string text?;
    updateContactInformation_resource_city city?;
    updateContactInformation_resource_state state?;
    updateContactInformation_resource_country country?;
};

# Objeto identificador de una entidad
public type consultAlerts_identifier record {
    # Elemento que define el valor
    @constraint:String {maxLength: 200}
    string 'type;
    # El valor del identificador
    @constraint:String {maxLength: 60}
    string value;
};

public type updateContactInformation_resource_state record {
    # Código del estado donde pertenece la dirección, en Colombia, representa los departamentos
    @constraint:String {maxLength: 9}
    string code?;
    # Nombre del estado donde pertenece la dirección, en Colombia, representa los departamentos
    @constraint:String {maxLength: 100}
    string name?;
};

public type updateBasicData_entry record {
    # URL hacia el id paciente.
    string fullURL?;
    updateBasicData_resource 'resource?;
    # datos para la ejecución del request.
    updateBasicData_request request?;
};

# datos para la ejecución del request.
public type updateBasicData_request record {
    string method?;
    # url al recurso a actualizar.
    string url?;
};

public type updateContactInformation_resource_country record {
    # Código del país donde pertenece la dirección
    @constraint:String {maxLength: 10}
    string code?;
    # Nombre del país de la dirección
    @constraint:String {maxLength: 50}
    string name?;
};

public type updateBasicData_resource_parameter record {
    string name?;
    updateBasicData_resource_part_1[] part?;
};

public type updateBasicData_resource record {
    # Paremeters
    string resourceType?;
    updateBasicData_resource_parameter[] 'parameter?;
};

public type updateContactInformation_body record {
    # tipo del recurso FHIR.
    string resourceType?;
    # tipo del bundle.
    string 'type?;
    updateContactInformation_entry[] entry?;
};

public type createBasicData_type record {
    createBasicData_type_coding[] coding?;
};

# Objeto identificador de una entidad
public type createBasicData_identifier record {
    createBasicData_type 'type;
    string system?;
    string value;
};

# Datos de la aseguradora. Para las llaves se deben usar las parametricas de llaves 'InsurancePlan' (CODIGO_PRODUCTO). 
# Para los valores estan dados por la parametrica 'Producto'
public type consultAlerts_coverage_insurancePlan record {
    # Elemento que define el valor
    @constraint:String {maxLength: 200}
    string 'type?;
    # El valor del identificador
    @constraint:String {maxLength: 60}
    string value?;
};

public type updateContactInformation_resource_part record {
    # nombre del parametro en este caso type
    string name?;
    # describe el tipo de patchFHIR a ejecutar
    string valueCode?;
    # describe el tipo de patchFHIR a ejecutar
    string valueString?;
    # describe el tipo de patchFHIR a ejecutar
    updateContactInformation_resource_valueContactPoint[] valueContactPoint?;
};

public type updateContactInformation_resource_parameter record {
    string name?;
    updateContactInformation_resource_part[] part?;
};

public type updateBasicData_resource_part_1 record {
    string name?;
    updateBasicData_resource_part[] part?;
};

public type createBasicData_telecom record {
    # Codigo de identificador del telefono
    @constraint:String {maxLength: 15}
    string code?;
    # Tipo del telefono, los valores de dominion estan referenciados en el archivo de llaves en la pestaña 'Telecom' 
    @constraint:String {maxLength: 500}
    string system;
    # Numero del telefono
    @constraint:String {maxLength: 15}
    string value;
    # Tipo del dirección, ver parametrica BH  TipoDireccion 
    string use?;
};

# Objeto que contiene los datos del contrato.
public type consultAlerts_coverage record {
    # Datos de la aseguradora. Para las llaves se deben usar las parametricas de llaves 'InsurancePlan' (CODIGO_PRODUCTO). 
    # Para los valores estan dados por la parametrica 'Producto'
    consultAlerts_coverage_insurancePlan insurancePlan?;
    # Codigos que identifica el contrato. Para las llaves se deben usar las parametricas de llaves 'Contract' en donde los valores la llave 'PLAN' esta dada por la parametrica 'Plan'.
    consultAlerts_identifier[] contract?;
};

public type updateContactInformation_resource_city record {
    @constraint:String {maxLength: 9}
    string code?;
    # Nombre de la ciudad donde pertenece la dirección
    @constraint:String {maxLength: 254}
    string name?;
};

public type updateBasicData_body record {
    # tipo del recurso FHIR.
    string resourceType?;
    # tipo del bundle.
    string 'type?;
    updateBasicData_entry[] entry?;
};

public type createBasicData_name record {
    # Nombre completo
    string text?;
    # first surname
    string family;
    createBasicData_extension[] extension?;
    string[] given;
};

# Objeto que contiene los objetos parametricas
public type consultAlerts_clinicalStatus record {
    # Codigo del objeto
    string code?;
    # Nombre del objeto
    string value?;
    # Descripción del objeto
    string description?;
    # Nombre del objeto
    string name?;
};

public type updateContactInformation_entry record {
    # URL hacia el id paciente.
    string fullURL?;
    updateContactInformation_resource 'resource?;
    # datos para la ejecución del request.
    updateContactInformation_request request?;
};

public type CreateContactInformation_body record {
    # tipo del recurso FHIR.
    string resourceType?;
    # tipo del bundle.
    string 'type?;
    updateContactInformation_entry[] entry?;
};

public type createBasicData_address record {
    # Street name, number, direction & P.O. Box etc.
    string line?;
    # use one of following   home | work | temp | old | billing
    string use?;
    # city of the address. use a parametric value.
    string city?;
    # country can be ISO 3166 or other parametric value
    string country?;
};

public type updateContactInformation_resource record {
    # Paremeters
    string resourceType?;
    updateContactInformation_resource_parameter[] 'parameter?;
};

# datos para la ejecución del request.
public type updateContactInformation_request record {
    string method?;
    string url?;
};

public type createBasicData_extension record {
    string url?;
    string valueString?;
};

public type createBasicData_type_coding record {
    string system?;
    string code?;
    string display?;
};

# Objeto que contiene los datos de identificación del paciente 
# Para las llaves se deben usar las parametricas de llaves 'Patient'. 
# Para los valores en la llave 'TIPO_IDENTIFICACION' responde el codigo legal de la parametrica de BH 'TipoIdentificacion'
public type coverageRequest_patient record {
    # Identifica los tipos y números de identificación
    coverageHeader_patient_identifier[] identifier?;
};

# Contiene la información de la forma de atención a la prestación
public type coverageRequest_encounter record {
    # Tipo de atencion
    coverageRequest_encounter_class 'class?;
};

# Prestaciones a validar el estado habilitado
public type coverageRequest_procedure record {
    # Identifica codigos de la prestacion,  Para las llaves se deben usar las parametricas de llaves 'Procedure':
    coverageHeader_patient_identifier[] identifier;
    # Contiene la información de la forma de atención a la prestación
    coverageRequest_encounter encounter?;
    # Cantidad de la prestación, no es obligatorio, por defecto es 1
    decimal quantity?;
};

# Datos de la aseguradora. Para las llaves se deben usar las parametricas de llaves 'InsurancePlan' (CODIGO_PRODUCTO). 
# Para los valores estan dados por la parametrica 'Producto'
public type coverageHeader_coverage_insurancePlan record {
    # Elemento que define el valor
    @constraint:String {maxLength: 200}
    string 'type?;
    # El valor del identificador
    @constraint:String {maxLength: 60}
    string value?;
};

# Filtro de pacientes
public type coverageHeader_patient record {
    # Identifica los tipos y números de identificación
    coverageHeader_patient_identifier[] identifier?;
    # Edad minima de la persona en años, solo aplica cuando el swFamily se encuentra en true
    decimal minAge?;
    # Edad maxima de la persona en años, solo aplica cuando el swFamily se encuentra en true
    decimal maxAge?;
    # Codigo del parentesco de la persona, los valores de domino estan dado por la parametrica 'Parentesco' (codigoLegal), solo aplica cuando el swFamily se encuentra en true 
    decimal relationship?;
};

public type coverageRequest_body record {
    # Objeto que contiene los datos de identificación del paciente 
    # Para las llaves se deben usar las parametricas de llaves 'Patient'. 
    # Para los valores en la llave 'TIPO_IDENTIFICACION' responde el codigo legal de la parametrica de BH 'TipoIdentificacion'
    coverageRequest_patient patient;
    # Objeto que contiene los datos del contrato.
    coverageHeader_coverage coverage;
    # Datos de las prestaciones a consultar
    coverageRequest_procedure[] procedure;
    # Datos de los prestadores
    @constraint:Array {maxLength: 2, minLength: 1}
    coverageRequest_practitioner[] practitioner?;
    # Fecha de la cual se va a consultar el estado habilitado del usuario, si se desea
    string date?;
};

# Tipo de atencion
public type coverageRequest_encounter_class record {
    # Codigo del tipo de atención
    decimal code?;
};

public type coverageHeader_body record {
    # Filtro de pacientes
    coverageHeader_patient patient?;
    # Objeto que contiene los datos del contrato.
    coverageHeader_coverage coverage?;
    # Indica si en los campos de respuesta debe traer los pacientes del contrato
    boolean swFamily?;
    # Indica si debe traer solamente el ultimo o ultimos contratos vigentes a la fecha de la consulta por producto plan
    boolean lastValid?;
    # Fecha de prestación del servicio
    string date?;
};

# Prestadores remitentes y practicantes
public type coverageRequest_practitioner record {
    # Identifica los tipos y números de identificación y codigo de sucursal de los prestadores. 
    # Para las llaves se deben usar las parametricas de llaves 'Practitioner'. 
    # Para los valores en la llave 'TIPO_IDENTIFICACION' responde el codigo legal de la parametrica de BH 'TipoIdentificacion'
    coverageHeader_patient_identifier[] identifier?;
    # Rol del prestador en la atencion, como minimo siempre debe estar el rol PRACTICANTE
    "REMITENTE"|"PRACTICANTE" role?;
};

# Objeto identificador de una entidad
public type coverageHeader_patient_identifier record {
    # Elemento que define el valor
    @constraint:String {maxLength: 200}
    string 'type;
    # El valor del identificador
    @constraint:String {maxLength: 60}
    string value;
};

# Objeto que contiene los datos del contrato.
public type coverageHeader_coverage record {
    # Datos de la aseguradora. Para las llaves se deben usar las parametricas de llaves 'InsurancePlan' (CODIGO_PRODUCTO). 
    # Para los valores estan dados por la parametrica 'Producto'
    coverageHeader_coverage_insurancePlan insurancePlan?;
    # Identifica codigos que identifica el contrato. Para las llaves se deben usar las parametricas de llaves 'Contract' en donde los valores la llave 'PLAN' esta dada por la parametrica 'Plan'.
    coverageHeader_patient_identifier[] contract?;
};

