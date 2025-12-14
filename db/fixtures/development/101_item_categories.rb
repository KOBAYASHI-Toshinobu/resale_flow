tenant = Tenant.find_by(subdomain: "demo1")

ItemCategory.seed(:name,
  {
    tenant: tenant,
    name: "コンピューター",
    note: "コンピューター本体",
    order_num: 10
  },
  {
    tenant: tenant,
    name: "周辺機器",
    note: "キーボード、マウス、モニターなど",
    order_num: 20
  },
  {
    tenant: tenant,
    name: "ソフトウェア",
    note: "OS、アプリケーションソフトなど",
    order_num: 30
  },
  {
    tenant: tenant,
    name: "アクセサリ",
    note: "ケーブル、バッグ、スタンドなど",
    order_num: 40
  },
  {
    tenant: tenant,
    name: "その他",
    note: "上記以外の関連商品",
    order_num: 50
  }
)
