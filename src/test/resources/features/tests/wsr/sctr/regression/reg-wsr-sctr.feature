@regression @wsrsctr @svc_wsrsctr
Feature: Cotizacion wsrsctr
  Background:
    * url baseUrl
    * configure headers = commonHeaders
    * def payloadcotizacion = read('classpath:payloads/wsr/sctr/cotizacion.json')

  Scenario: Cotizacion wsrsctr1
    Given path 'internal', 'rrtt', 'wsrSCTR', 'sctr', 'cotizar'
    And request payloadcotizacion
    When method post
    Then status 200


  Scenario: Cotizacion wsrsctr2
    Given path 'internal', 'rrtt', 'wsrSCTR', 'sctr', 'cotizar'
    And request payloadcotizacion
    When method post
    Then status 200


  Scenario: Cotizacion wsrsctr3
    Given path 'internal', 'rrtt', 'wsrSCTR', 'sctr', 'cotizar'
    And request payloadcotizacion
    When method post
    Then status 200


  Scenario: Cotizacion wsrsctr4
    Given path 'internal', 'rrtt', 'wsrSCTR', 'sctr', 'cotizar'
    And request payloadcotizacion
    When method post
    Then status 200