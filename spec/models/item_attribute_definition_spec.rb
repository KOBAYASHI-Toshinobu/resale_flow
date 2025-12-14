require 'rails_helper'

RSpec.describe ItemAttributeDefinition, type: :model do
  let!(:tenant) { create(:tenant).tap { |t| Current.tenant = t } }
  let(:category) { create(:item_category, name: 'テストカテゴリ', order_num: 1) }
  let(:kind) { create(:item_kind, name: 'テスト種別', item_category: category, order_num: 1) }

  describe 'associations' do
    it 'belongs to item_kind' do
      assoc = described_class.reflect_on_association(:item_kind)
      expect(assoc.macro).to eq(:belongs_to)
    end
  end

  describe 'validations' do
    it 'is invalid without item_kind' do
      record = described_class.new(properties: [{ name: 'bar', type: 'string' }])

      expect(record).not_to be_valid
      expect(record.errors[:item_kind]).to be_present
    end
  end

  describe 'properties validation' do
    it 'is valid with a proper properties array' do
      record = kind.item_attribute_definition
      record.properties = [{ name: 'CPU', type: 'string', required: true }]
      expect(record).to be_valid
    end

    it 'is invalid when properties is not an array' do
      # record = described_class.new(item_kind: kind, properties: { name: 'CPU' })
      record = kind.item_attribute_definition
      record.properties = { name: 'CPU' }
      expect(record).not_to be_valid
      expect(record.errors[:properties]).to include('must be an array')
    end

    it 'is invalid when a property is missing name' do
      record = described_class.new(item_kind: kind, properties: [{ type: 'string' }])
      expect(record).not_to be_valid
      expect(record.errors[:properties].any? { |e| e =~ /missing or invalid name/ }).to be true
    end

    it 'is invalid when property type is unknown' do
      record = described_class.new(item_kind: kind, properties: [{ name: 'X', type: 'unknown' }])
      expect(record).not_to be_valid
      expect(record.errors[:properties].any? { |e| e =~ /invalid type/ }).to be true
    end

    it 'requires options array for select type' do
      record = described_class.new(item_kind: kind, properties: [{ name: 'OS', type: 'select' }])
      expect(record).not_to be_valid
      expect(record.errors[:properties].any? { |e| e =~ /select type requires options/ }).to be true
    end
  end
end
