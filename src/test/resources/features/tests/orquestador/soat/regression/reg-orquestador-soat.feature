@regression @svc_orquestador @soat
Feature: Flujos de cotizacion emision declaracion e inclusion soat
  Background:
    * url baseUrl
    * configure headers = commonHeaders
    * def payloadCotizacion = read('classpath:payloads/orquestador/soat/cotizacion.json')

  @cotizacion @cotizacion_casuistica_A
  Scenario: Validar-la-cotizacion-emision-de-SOAT
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 200

  @cotizacion @cotizacion_casuistica_B
  Scenario: Cotizacion casuistica B
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 200


  @emision @emision_casuistica_A
  Scenario: Emision casuistica A
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 201

  @declaracion @emision_casuistica_B
  Scenario: Emision casuistica B
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 200

  @inclusion @inclusion_casuistica_A
  Scenario: Inclusion casuistica A
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 200

  @inclusion @inclusion_casuistica_B
  Scenario: Inclusion casuistica B
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 200

  @declaracion @declaracion_casuistica_A
  Scenario: Declaracion casuistica A
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 201

  @declaracion @declaracion_casuistica_A
  Scenario: Declaracion casuistica B
    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadCotizacion
    When method post
    Then status 200
