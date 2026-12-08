@report @report_rubricgrading
Feature: View the rubric grading report
  In order to review rubric marking
  As a teacher
  I need to see each student's criterion scores and remarks

  Background:
    Given the following "users" exist:
      | username | firstname | lastname | email                |
      | teacher1 | Teacher   | 1        | teacher1@example.com |
      | student1 | Student   | 1        | student1@example.com |
    And the following "courses" exist:
      | fullname | shortname |
      | Course 1 | C1        |
    And the following "course enrolments" exist:
      | user     | course | role           |
      | teacher1 | C1     | editingteacher |
      | student1 | C1     | student        |
    And the following "activity" exists:
      | activity                          | assign          |
      | course                            | C1              |
      | name                              | Test assignment |
      | assignfeedback_comments_enabled   | 1               |
      | advancedgradingmethod_submissions | rubric          |
    And I log in as "teacher1"
    And I am on "Course 1" course homepage
    And I go to "Test assignment" advanced grading definition page
    And I set the following fields to these values:
      | Name | Test rubric |
    And I define the following rubric:
      | Spelling | Poor spelling | 1 | Good spelling | 2 |
      | Pictures | No pictures   | 1 | Some pictures | 2 |
    And I press "Save rubric and make it ready"

  @javascript
  Scenario: Report renders for a student graded without overall feedback
    Given I go to "Student 1" "Test assignment" activity advanced grading page
    And I grade by filling the rubric with:
      | Spelling | 2 | Several spelling mistakes. |
      | Pictures | 1 |                            |
    And I save the advanced grading form
    When I am on the "Test assignment" "assign activity" page
    And I navigate to "Rubric grading report" in current page administration
    Then I should see "Student 1"
    And I should see "Several spelling mistakes."
