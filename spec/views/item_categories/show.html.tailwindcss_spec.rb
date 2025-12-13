require 'rails_helper'

RSpec.describe "item_categories/show", type: :view do
  before(:each) do
    assign(:item_category, ItemCategory.create!(
      name: "Name",
      note: "MyText",
      order_num: 2
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/2/)
  end
end
