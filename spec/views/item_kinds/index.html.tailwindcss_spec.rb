require 'rails_helper'

RSpec.describe "item_kinds/index", type: :view do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }
  before(:each) do
    category = create(:item_category, name: 'カテゴリ', order_num: 1)
    assign(:item_kinds, [
      create(:item_kind,
        item_category: category,
        name: "Name1",
        note: "MyText",
        order_num: 2
      ),
      create(:item_kind,
        item_category: category,
        name: "Name2",
        note: "MyText",
        order_num: 3
      )
    ])
  end

  it "renders a list of item_kinds" do
    render
    assert_select "div", text: Regexp.new("Name1")
    assert_select "div", text: Regexp.new("Name2")
    assert_select "div", text: Regexp.new("MyText")
    assert_select "div", text: Regexp.new(2.to_s)
    assert_select "div", text: Regexp.new(3.to_s)
  end
end
