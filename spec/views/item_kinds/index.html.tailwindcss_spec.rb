require 'rails_helper'

RSpec.describe "item_kinds/index", type: :view do
  before(:each) do
    assign(:item_kinds, [
      ItemKind.create!(
        item_category: nil,
        name: "Name",
        note: "MyText",
        order_num: 2
      ),
      ItemKind.create!(
        item_category: nil,
        name: "Name",
        note: "MyText",
        order_num: 2
      )
    ])
  end

  it "renders a list of item_kinds" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
  end
end
