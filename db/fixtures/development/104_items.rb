tenant = Tenant.find_by(subdomain: "demo1")

Item.seed(:item_no,
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "デスクトップPC"),
    item_no: "DTPC-001",
    name: "デスクトップPCモデルA"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "ノートPC"),
    item_no: "LAPPC-001",
    name: "ノートPCモデルB"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "タブレット"),
    item_no: "TAB-001",
    name: "タブレットモデルC"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "サーバー"),
    item_no: "SRV-001",
    name: "サーバーモデルD"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "キーボード"),
    item_no: "KB-001",
    name: "ワイヤレスキーボード"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "マウス"),
    item_no: "MS-001",
    name: "ゲーミングマウス"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "モニター"),
    item_no: "MON-001",
    name: "27インチ4Kモニター"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "オペレーティングシステム"),
    item_no: "OS-001",
    name: "Windows 11 Pro"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "アプリケーションソフト"),
    item_no: "APP-001",
    name: "オフィススイート2024"
  },
  {
    tenant: tenant,
    item_kind: ItemKind.find_by(name: "ケーブル"),
    item_no: "CBL-001",
    name: "HDMIケーブル2m"
  }
)
