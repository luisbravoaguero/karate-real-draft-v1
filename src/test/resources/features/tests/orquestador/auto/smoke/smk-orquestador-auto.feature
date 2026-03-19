@smoke @auto @svc_orquestador
Feature: Cotización Auto (QA)

  Background:
    * url baseUrl
    * configure headers = commonHeaders

  Scenario: Cotizar auto exitosamente
    Given def body = read('classpath:payloads/orquestador/auto/cotizacion.json')
    When path 'internal','comun','orquestador','api','autos','cotizacion'
    And request body
    When method post

    Then assert responseStatus == 200 || responseStatus == 201
    And match response.codError == '0'
    And match response.cotizacion.numCotizacion == '#string'
    And match response.cotizacion.conceptosDesglose.impPrimaTotal == '#number'
    #mvn clean test -Dtest=runners.ParallelTest -Dkarate.tags=@auto -Dkarate.env=qa
