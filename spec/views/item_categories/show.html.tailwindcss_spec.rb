require 'rails_helper'

RSpec.describe "item_categories/show", type: :view do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }

  before(:each) do
    assign(:item_category, create(:item_category,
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
