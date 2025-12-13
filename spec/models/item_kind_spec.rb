require 'rails_helper'

RSpec.describe ItemKind, type: :model do
  let(:category) { ItemCategory.create!(name: 'テストカテゴリ', order_num: 1) }

  describe 'associations' do
    it 'belongs to item_category' do
      assoc = described_class.reflect_on_association(:item_category)
      expect(assoc.macro).to eq(:belongs_to)
    end
  end

  describe 'validations' do
    it 'is invalid without a name' do
      kind = described_class.new(item_category: category, order_num: 1)
      expect(kind).not_to be_valid
      expect(kind.errors[:name]).to be_present
    end

    it 'is invalid with a duplicate name' do
      described_class.create!(name: '重複', item_category: category, order_num: 1)
      dup = described_class.new(name: '重複', item_category: category, order_num: 2)
      expect(dup).not_to be_valid
      expect(dup.errors[:name]).to be_present
    end

    it 'requires order_num to be integer' do
      k = described_class.new(name: '数値テスト', item_category: category, order_num: 'not_int')
      expect(k).not_to be_valid
      expect(k.errors[:order_num]).to be_present
    end
  end

  describe 'scopes' do
    it 'active returns only records without deleted_at' do
      active = described_class.create!(name: 'a', item_category: category, order_num: 1)
      inactive = described_class.create!(name: 'b', item_category: category, order_num: 2, deleted_at: Time.current)
      expect(described_class.active).to include(active)
      expect(described_class.active).not_to include(inactive)
    end
  end

  describe '#soft_delete' do
    it 'sets deleted_at timestamp' do
      kind = described_class.create!(name: 'soft', item_category: category, order_num: 1)
      expect(kind.deleted_at).to be_nil
      kind.soft_delete
      expect(kind.deleted_at).not_to be_nil
    end
  end
end
require 'rails_helper'

RSpec.describe ItemKind, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
