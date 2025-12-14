require 'rails_helper'

RSpec.describe ItemCategory, type: :model do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }

  describe 'associations' do
    it 'has many item_kinds' do
      assoc = described_class.reflect_on_association(:item_kinds)
      expect(assoc.macro).to eq(:has_many)
    end
  end

  describe 'validations' do
    it 'is invalid without a name' do
      category = described_class.new(order_num: 1)
      expect(category).not_to be_valid
      expect(category.errors[:name]).to be_present
    end

    it 'is invalid with a duplicate name' do
      described_class.create!(name: '重複', order_num: 1)
      dup = described_class.new(name: '重複', order_num: 2)
      expect(dup).not_to be_valid
      expect(dup.errors[:name]).to be_present
    end

    it 'requires order_num to be integer' do
      cat = described_class.new(name: '数値テスト', order_num: 'not_int')
      expect(cat).not_to be_valid
      expect(cat.errors[:order_num]).to be_present
    end
  end

  describe 'scopes' do
    it 'active returns only records without deleted_at' do
      active = described_class.create!(name: 'a', order_num: 1)
      inactive = described_class.create!(name: 'b', order_num: 2, deleted_at: Time.current)
      expect(described_class.active).to include(active)
      expect(described_class.active).not_to include(inactive)
    end
  end

  describe '#soft_delete' do
    it 'sets deleted_at timestamp' do
      category = described_class.create!(name: 'soft', order_num: 1)
      expect(category.deleted_at).to be_nil
      category.soft_delete
      expect(category.deleted_at).not_to be_nil
    end
  end
end
