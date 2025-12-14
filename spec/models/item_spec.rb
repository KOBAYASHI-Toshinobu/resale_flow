require 'rails_helper'

RSpec.describe Item, type: :model do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }
  let(:category) { create(:item_category, name: 'カテゴリ', order_num: 1) }
  let(:kind) { create(:item_kind, name: '種別', item_category: category, order_num: 1) }

  describe 'associations' do
    it 'belongs to item_kind' do
      assoc = described_class.reflect_on_association(:item_kind)
      expect(assoc.macro).to eq(:belongs_to)
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      item = described_class.new(item_kind: kind, item_no: 'ITEM001', name: 'テスト商品')
      expect(item).to be_valid
    end

    it 'can be saved with valid attributes' do
      item = described_class.new(item_kind: kind, item_no: 'ITEM002', name: 'テスト商品2')
      expect(item.save).to be true
    end
  end
end
