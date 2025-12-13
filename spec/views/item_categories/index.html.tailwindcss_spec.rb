require 'rails_helper'

RSpec.describe "item_categories/index", type: :view do
  before(:each) do
    assign(:item_categories, [
      ItemCategory.create!(
        name: "Name",
        note: "MyText",
        order_num: 2
      ),
      ItemCategory.create!(
        name: "Name",
        note: "MyText",
        order_num: 2
      )
    ])
  end

  it "renders a list of item_categories" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
  end
end
