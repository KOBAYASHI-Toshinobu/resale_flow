tenant = Tenant.find_by(subdomain: "demo1")

ItemAttributeValue.seed(:item_id, :item_attribute_definition_id,
  {
    tenant: tenant,
    item: Item.find_by(item_no: "LAPPC-001"),
    item_attribute_definition: Item.find_by(item_no: "LAPPC-001").item_kind.item_attribute_definition,
    properties: [
      { name: "CPU", value: "Intel Core i7-1165G7" },
      { name: "メモリ", value: "16GB" },
      { name: "画面サイズ", value: "15.6インチ" },
      { name: "重量", value: "1.8kg" },
      { name: "OS", value: "Windows" }
    ]
  },
  {
    tenant: tenant,
    item: Item.find_by(item_no: "DTPC-001"),
    item_attribute_definition: Item.find_by(item_no: "DTPC-001").item_kind.item_attribute_definition,
    properties: [
      { name: "CPU", value: "Intel Core i5-10400" },
      { name: "メモリ", value: "8GB" },
      { name: "ストレージ", value: "512GB SSD" },
      { name: "GPU", value: "NVIDIA GeForce GTX 1660" },
      { name: "OS", value: "Windows" }
    ]
  },
  {
    tenant: tenant,
    item: Item.find_by(item_no: "KB-001"),
    item_attribute_definition: Item.find_by(item_no: "KB-001").item_kind.item_attribute_definition,
    properties: [
      { name: "ブランド", value: "Logitech" },
      { name: "インターフェース", value: "Bluetooth,ドングル" },
      { name: "色", value: "ブラック" }
    ]
  }
)
