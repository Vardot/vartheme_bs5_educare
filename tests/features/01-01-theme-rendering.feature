Feature: Educare theme - The site renders through the theme without errors
      As a site visitor
      I want every public page rendered by the Educare theme to load cleanly
      So that a theme regression (a broken hook, template or library) is caught in CI.

  # The CI job installs the site from the Educare site template recipe, which
  # sets this theme as the default. Every scenario runs against pages the
  # recipe ships, so a template or preprocess error that breaks a page fails
  # its own named row.

  @check @theme
  Scenario: The front page renders with the theme's landmarks
    Given I am an anonymous user
     When I go to "/"
      And I wait until the page is loaded
     Then I should not see "The website encountered an unexpected error"
      And "header[role='banner']" should be visible
      And "footer" should be visible

  @check @theme
  Scenario: The main navigation renders as a Bootstrap navbar
    Given I am an anonymous user
     When I go to "/"
      And I wait until the page is loaded
     Then ".navbar" should be visible
      And ".navbar-nav" should be attached
      And ".navbar-nav .nav-link" should be visible

  @check @theme
  Scenario: An interior page renders through the same theme
    Given I am an anonymous user
     When I go to "/about"
      And I wait until the page is loaded
     Then I should not see "The website encountered an unexpected error"
      And "header[role='banner']" should be visible
      And ".navbar" should be visible

  # The login route renders through a minimal layout without the site footer,
  # so only the form itself is asserted here.
  @check @theme
  Scenario: The login page renders through the theme
    Given I am an anonymous user
     When I go to "/user/login"
      And I wait until the page is loaded
     Then "#edit-name" should be visible
      And "#edit-pass" should be visible

  # An icon font glyph is a character: a screen reader reads it out as part of
  # the name of a button or a link unless the icon is hidden from it.
  @check @theme
  Scenario: Every icon is hidden from screen readers
    Given I am an anonymous user
     When I go to "/"
      And I wait until the page is loaded
     Then "i.bi" should be attached
      And "i.bi:not([aria-hidden='true'], [aria-hidden='true'] *)" should have a count of 0
      And "a.bi" should be attached
      And "a.bi:not([aria-label])" should have a count of 0

  @check @theme
  Scenario: The figures keep their unit after they have counted up
    Given I am an anonymous user
     When I go to "/"
      And I wait until the page is loaded
      And I scroll to the element "[data-count-target='20k']"
      And I wait for 3 seconds
     Then "[data-count-target='20k']" should have text "20k"

  @check @theme
  Scenario: The large menu opens with the first click, and Escape gives the focus back
    Given I am an anonymous user
     When I go to "/research"
      And I wait until the page is loaded
      And I click on the element ".nav-link.is-active[data-mega-menu-toggle]"
     Then ".nav-link.is-active[aria-expanded='true']" should be visible
     When I press the key "Tab"
     Then the focused element should match ".mega-menu__card"
     When I press the key "Escape"
     Then the focused element should match ".nav-link.is-active[aria-expanded='false']"

  @check @theme
  Scenario: A question closes when another one opens
    Given I am an anonymous user
     When I go to "/admissions"
      And I wait until the page is loaded
      And I click the "What programs do you offer?" button
     Then ".accordion-collapse.show" should have a count of 1 within 5 seconds
     When I click the "What are the admission requirements?" button
     Then ".accordion-button[aria-expanded='true']" should have a count of 1
      And ".accordion-button[aria-expanded='true']" should contain text "What are the admission requirements?"
