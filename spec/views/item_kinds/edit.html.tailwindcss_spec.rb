require 'rails_helper'

RSpec.describe "item_kinds/edit", type: :view do
  let(:item_kind) {
    ItemKind.create!(
      item_category: nil,
      name: "MyString",
      note: "MyText",
      order_num: 1
    )
  }

  before(:each) do
    assign(:item_kind, item_kind)
  end

  it "renders the edit item_kind form" do
    render

    assert_select "form[action=?][method=?]", item_kind_path(item_kind), "post" do

      assert_select "input[name=?]", "item_kind[item_category_id]"

      assert_select "input[name=?]", "item_kind[name]"

      assert_select "textarea[name=?]", "item_kind[note]"

      assert_select "input[name=?]", "item_kind[order_num]"
    end
  end
end
