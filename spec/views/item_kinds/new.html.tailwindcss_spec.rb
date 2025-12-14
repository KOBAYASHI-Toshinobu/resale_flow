require 'rails_helper'

RSpec.describe "item_kinds/new", type: :view do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }
  let(:category) { create(:item_category, name: 'カテゴリ', order_num: 1) }

  before(:each) do
    assign(:item_category, category)
    assign(:item_kind, ItemKind.new(
      item_category: category,
      name: "MyString",
      note: "MyText",
      order_num: 1
    ))
  end

  it "renders new item_kind form" do
    render

    assert_select "form[action=?][method=?]", item_category_item_kinds_path(category), "post" do

      assert_select "input[name=?]", "item_kind[name]"

      assert_select "textarea[name=?]", "item_kind[note]"

      assert_select "input[name=?]", "item_kind[order_num]"
    end
  end
end
