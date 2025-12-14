require 'rails_helper'

RSpec.describe "item_kinds/edit", type: :view do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }
  let(:item_kind) {
    category = create(:item_category, name: 'カテゴリ', order_num: 1)
    create(:item_kind,
      item_category: category,
      name: "MyString",
      note: "MyText",
      order_num: 1
    )
  }

  before(:each) do
    assign(:item_kind, item_kind)
    assign(:item_category, item_kind.item_category)
  end

  it "renders the edit item_kind form" do
    render

    assert_select "form[action=?][method=?]", item_category_item_kind_path(item_kind.item_category, item_kind), "post" do

      assert_select "input[name=?]", "item_kind[name]"

      assert_select "textarea[name=?]", "item_kind[note]"

      assert_select "input[name=?]", "item_kind[order_num]"
    end
  end
end
