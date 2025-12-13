require 'rails_helper'

RSpec.describe "item_categories/index", type: :view do
  before(:each) do
    assign(:item_categories, [
      ItemCategory.create!(
        name: "Name1",
        note: "MyText",
        order_num: 2
      ),
      ItemCategory.create!(
        name: "Name2",
        note: "MyText",
        order_num: 3
      )
    ])
  end

  it "renders a list of item_categories" do
    render
    assert_select "div", text: Regexp.new("Name1")
    assert_select "div", text: Regexp.new("Name2")
    assert_select "div", text: Regexp.new("MyText")
    assert_select "div", text: Regexp.new(2.to_s)
    assert_select "div", text: Regexp.new(3.to_s)
  end
end
