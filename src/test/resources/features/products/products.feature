Feature: EcoHaven Boots - Products API

  Background:
    * url baseUrl

  Scenario: GET /products returns 200 with a list of products
    Given path '/products'
    When method get
    Then status 200
    And match response == '#array'
    And assert response.length > 0

  Scenario: Each product has the expected schema
    Given path '/products'
    When method get
    Then status 200
    And match each response ==
    """
    {
      id: '#string',
      name: '#string',
      slug: '#string',
      description: '#string',
      price: '#number',
      images: '#string',
      video: '##string',
      sizes: '#string',
      colors: '#string',
      stock: '#number',
      category: '#string',
      featured: '#boolean',
      createdAt: '#string',
      updatedAt: '#string'
    }
    """

  Scenario: All prices are positive
    Given path '/products'
    When method get
    Then status 200
    And match each response contains { price: '#? _ > 0' }

  Scenario: All stock values are non-negative
    Given path '/products'
    When method get
    Then status 200
    And match each response contains { stock: '#? _ >= 0' }

  Scenario: Known product exists - Classic Brown Leather Boots
    Given path '/products'
    When method get
    Then status 200
    * def classic = karate.filter(response, function(p){ return p.id == 'prod-1' })
    And assert classic.length == 1
    And match classic[0].name == 'Classic Brown Leather Boots'
    And match classic[0].price == 49.99
    And match classic[0].category == 'boots'
    And match classic[0].featured == true

  Scenario: Featured products exist in the response
    Given path '/products'
    When method get
    Then status 200
    * def featured = karate.filter(response, function(p){ return p.featured == true })
    And assert featured.length > 0

  Scenario: Category field only contains known values
    Given path '/products'
    When method get
    Then status 200
    * def categories = karate.map(response, function(p){ return p.category })
    And match each categories == '#? _ == "boots" || _ == "moccasins"'

  Scenario: Product slugs are URL-friendly
    Given path '/products'
    When method get
    Then status 200
    And match each response contains { slug: '#regex [a-z0-9]+(-[a-z0-9]+)*' }
