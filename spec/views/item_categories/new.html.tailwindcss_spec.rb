require 'rails_helper'

RSpec.describe "item_categories/new", type: :view do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }

  before(:each) do
    assign(:item_category, ItemCategory.new(
      name: "MyString",
      note: "MyText",
      order_num: 1
    ))
  end

  it "renders new item_category form" do
    render

    assert_select "form[action=?][method=?]", item_categories_path, "post" do

      assert_select "input[name=?]", "item_category[name]"

      assert_select "textarea[name=?]", "item_category[note]"

      assert_select "input[name=?]", "item_category[order_num]"
    end
  end
end
