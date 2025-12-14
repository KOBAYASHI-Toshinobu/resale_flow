require 'rails_helper'

RSpec.describe "item_categories/edit", type: :view do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }
  let(:item_category) {
    create(:item_category,
      name: "MyString",
      note: "MyText",
      order_num: 1
    )
  }

  before(:each) do
    assign(:item_category, item_category)
  end

  it "renders the edit item_category form" do
    render

    assert_select "form[action=?][method=?]", item_category_path(item_category), "post" do

      assert_select "input[name=?]", "item_category[name]"

      assert_select "textarea[name=?]", "item_category[note]"

      assert_select "input[name=?]", "item_category[order_num]"
    end
  end
end
