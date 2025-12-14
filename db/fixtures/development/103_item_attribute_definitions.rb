# ItemAttributeDefinition.seed(:item_kind_id,
#   # デスクトップPC
#   {
#     item_kind: ItemKind.find_by(name: "デスクトップPC"),
#     properties: [
#       { name: "CPU", type: "string", required: true, label: "CPU" },
#       { name: "メモリ", type: "string", required: true, label: "メモリ容量" },
#       { name: "ストレージ", type: "string", required: true, label: "ストレージ容量" },
#       { name: "GPU", type: "string", required: false, label: "グラフィックボード" },
#       { name: "OS", type: "select", required: true, label: "オペレーティングシステム", options: ["Windows", "macOS", "Linux", "その他"] }
#     ]
#   },

#   # ノートPC
#   {
#     item_kind: ItemKind.find_by(name: "ノートPC"),
#     properties: [
#       { name: "CPU", type: "string", required: true, label: "CPU" },
#       { name: "メモリ", type: "string", required: true, label: "メモリ容量" },
#       { name: "画面サイズ", type: "string", required: true, label: "画面サイズ(インチ)" },
#       { name: "重量", type: "string", required: false, label: "重量(kg)" },
#       { name: "OS", type: "select", required: true, label: "オペレーティングシステム", options: ["Windows", "macOS", "Linux", "その他"] }
#     ]
#   },

#   # キーボード
#   {
#     item_kind: ItemKind.find_by(name: "キーボード"),
#     properties: [
#       { name: "ブランド", type: "string", required: true, label: "ブランド名" },
#       { name: "インターフェース", type: "multiple", required: false, label: "インターフェース", options: ["USB", "Bluetooth", "ドングル"] },
#       { name: "色", type: "string", required: false, label: "色" }
#     ]
#   },

#   # バッグ
#   {
#     item_kind: ItemKind.find_by(name: "バッグ"),
#     properties: [
#       { name: "ブランド", type: "string", required: true, label: "ブランド名" },
#       { name: "素材", type: "string", required: false, label: "素材" },
#       { name: "色", type: "string", required: false, label: "色" }
#     ]
#   }
# )

ItemKind.all.each do |kind|
  case kind.name
  when "デスクトップPC"
    kind.item_attribute_definition.properties = [
      { name: "CPU", type: "string", required: true, label: "CPU" },
      { name: "メモリ", type: "string", required: true, label: "メモリ容量" },
      { name: "ストレージ", type: "string", required: true, label: "ストレージ容量" },
      { name: "GPU", type: "string", required: false, label: "グラフィックボード" },
      { name: "OS", type: "select", required: true, label: "オペレーティングシステム", options: ["Windows", "macOS", "Linux", "その他"] }
    ]
  when "ノートPC"
    kind.item_attribute_definition.properties = [
      { name: "CPU", type: "string", required: true, label: "CPU" },
      { name: "メモリ", type: "string", required: true, label: "メモリ容量" },
      { name: "画面サイズ", type: "string", required: true, label: "画面サイズ(インチ)" },
      { name: "重量", type: "string", required: false, label: "重量(kg)" },
      { name: "OS", type: "select", required: true, label: "オペレーティングシステム", options: ["Windows", "macOS", "Linux", "その他"] }
    ]
  when "キーボード"
    kind.item_attribute_definition.properties = [
      { name: "ブランド", type: "string", required: true, label: "ブランド名" },
      { name: "インターフェース", type: "multiple", required: false, label: "インターフェース", options: ["USB", "Bluetooth", "ドングル"] },
      { name: "色", type: "string", required: false, label: "色" }
    ]
  when "バッグ"
    kind.item_attribute_definition.properties = [
      { name: "ブランド", type: "string", required: true, label: "ブランド名" },
      { name: "素材", type: "string", required: false, label: "素材" },
      { name: "色", type: "string", required: false, label: "色" }
    ]
  end
  kind.item_attribute_definition.save!
end
