require 'rails_helper'

RSpec.describe "item_kinds/show", type: :view do
  before(:each) do
    category = ItemCategory.create!(name: 'カテゴリ', order_num: 1)
    assign(:item_kind, ItemKind.create!(
      item_category: category,
      name: "Name",
      note: "MyText",
      order_num: 2
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/2/)
  end
end
