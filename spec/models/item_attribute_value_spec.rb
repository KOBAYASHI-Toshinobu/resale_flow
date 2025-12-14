require 'rails_helper'

RSpec.describe ItemAttributeValue, type: :model do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }
  let(:category) { create(:item_category, name: 'カテゴリ', order_num: 1) }
  let(:kind) { create(:item_kind, name: '種別', item_category: category, order_num: 1) }
  let(:definition) { kind.item_attribute_definition.tap { |definition| definition.update!(properties: [{ name: '色', type: 'string' }]) } }
  let(:item) { create(:item, item_kind: kind, item_no: 'TEST001', name: 'テスト商品') }

  describe 'associations' do
    it 'belongs to item_attribute_definition' do
      assoc = described_class.reflect_on_association(:item_attribute_definition)
      expect(assoc.macro).to eq(:belongs_to)
    end

    it 'belongs to item' do
      assoc = described_class.reflect_on_association(:item)
      expect(assoc.macro).to eq(:belongs_to)
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      value = described_class.new(
        item_attribute_definition: definition,
        item: item,
        properties: { '色' => '赤' }
      )
      expect(value).to be_valid
    end
  end
end
