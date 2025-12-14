tenant = Tenant.find_by(subdomain: "demo1")

ItemKind.seed(:name,
  {
    tenant: tenant,
    name: "デスクトップPC",
    item_category: ItemCategory.find_by(name: "コンピューター"),
    note: "据え置き型のパソコン",
    order_num: 10
  },
  {
    tenant: tenant,
    name: "ノートPC",
    item_category: ItemCategory.find_by(name: "コンピューター"),
    note: "持ち運び可能なパソコン",
    order_num: 20
  },
  {
    tenant: tenant,
    name: "タブレット",
    item_category: ItemCategory.find_by(name: "コンピューター"),
    note: "タッチスクリーン搭載の携帯型デバイス",
    order_num: 30
  },
  {
    tenant: tenant,
    name: "サーバー",
    item_category: ItemCategory.find_by(name: "コンピューター"),
    note: "ネットワーク上でサービスを提供するコンピューター",
    order_num: 40
  },
  {
    tenant: tenant,
    name: "キーボード",
    item_category: ItemCategory.find_by(name: "周辺機器"),
    note: "入力用の周辺機器",
    order_num: 10
  },
  {
    tenant: tenant,
    name: "マウス",
    item_category: ItemCategory.find_by(name: "周辺機器"),
    note: "ポインティングデバイス",
    order_num: 20
  },
  {
    tenant: tenant,
    name: "モニター",
    item_category: ItemCategory.find_by(name: "周辺機器"),
    note: "表示用の周辺機器",
    order_num: 30
  },
  {
    tenant: tenant,
    name: "オペレーティングシステム",
    item_category: ItemCategory.find_by(name: "ソフトウェア"),
    note: "コンピュータの基本ソフトウェア",
    order_num: 10
  },
  {
    tenant: tenant,
    name: "アプリケーションソフト",
    item_category: ItemCategory.find_by(name: "ソフトウェア"),
    note: "特定のタスクを実行するためのソフトウェア",
    order_num: 20
  },
  {
    tenant: tenant,
    name: "ケーブル",
    item_category: ItemCategory.find_by(name: "アクセサリ"),
    note: "接続用のアクセサリ",
    order_num: 10
  },
  {
    tenant: tenant,
    name: "バッグ",
    item_category: ItemCategory.find_by(name: "アクセサリ"),
    note: "持ち運び用のアクセサリ",
    order_num: 20
  },
  {
    tenant: tenant,
    name: "スタンド",
    item_category: ItemCategory.find_by(name: "アクセサリ"),
    note: "デバイス用のスタンドアクセサリ",
    order_num: 30
  },
  {
    tenant: tenant,
    name: "その他周辺機器",
    item_category: ItemCategory.find_by(name: "その他"),
    note: "その他の関連周辺機器",
    order_num: 10
  },
  {
    tenant: tenant,
    name: "その他ソフトウェア",
    item_category: ItemCategory.find_by(name: "その他"),
    note: "その他の関連ソフトウェア",
    order_num: 20
  }
)
