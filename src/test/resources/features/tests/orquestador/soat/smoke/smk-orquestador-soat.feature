@smoke @soat @svc_orquestador
Feature: Cotizacion soat
  Background:
    * url baseUrl
    * configure headers = commonHeaders

  Scenario: Cotizacion soat1
    * def payloadcotizacion = read('classpath:payloads/orquestador/soat/cotizacion.json')

    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadcotizacion
    When method post
    Then status 200

  Scenario: Cotizacion soat2
    * def payloadcotizacion = read('classpath:payloads/orquestador/soat/cotizacion.json')

    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadcotizacion
    When method post
    Then status 201


  Scenario: Cotizacion soat3
    * def payloadcotizacion = read('classpath:payloads/orquestador/soat/cotizacion.json')

    Given path 'internal', 'comun', 'orquestador', 'api', 'soat', 'cotizacion'
    And request payloadcotizacion
    When method post
    Then status 200
