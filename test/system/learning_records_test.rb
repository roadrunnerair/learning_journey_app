require "application_system_test_case"

class LearningRecordsTest < ApplicationSystemTestCase
  setup do
    @learning_record = learning_records(:one)
  end

  test "visiting the index" do
    visit learning_records_url
    assert_selector "h1", text: "Learning records"
  end

  test "should create learning record" do
    visit learning_records_url
    click_on "New learning record"

    fill_in "Content", with: @learning_record.content
    fill_in "Learning time", with: @learning_record.learning_time
    fill_in "Title", with: @learning_record.title
    click_on "Create Learning record"

    assert_text "Learning record was successfully created"
    click_on "Back"
  end

  test "should update Learning record" do
    visit learning_record_url(@learning_record)
    click_on "Edit this learning record", match: :first

    fill_in "Content", with: @learning_record.content
    fill_in "Learning time", with: @learning_record.learning_time
    fill_in "Title", with: @learning_record.title
    click_on "Update Learning record"

    assert_text "Learning record was successfully updated"
    click_on "Back"
  end

  test "should destroy Learning record" do
    visit learning_record_url(@learning_record)
    click_on "Destroy this learning record", match: :first

    assert_text "Learning record was successfully destroyed"
  end
end
