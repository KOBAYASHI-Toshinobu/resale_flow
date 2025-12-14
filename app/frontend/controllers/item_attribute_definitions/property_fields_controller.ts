import { Controller } from "@hotwired/stimulus";

// 商品属性定義のプロパティーフィールド用のコントローラー
// １行ごとにコントローラーをアタッチする想定
export default class ItemAttributeDefinitionsPropertyFieldsController extends Controller {
  static targets = ["optionsField"];

  connect() {
    console.log("ItemAttributeDefinitionsPropertyFieldsController connected");
  }

  disconnect() {
    console.log("ItemAttributeDefinitionsPropertyFieldsController disconnected");
  }

  // データ型の変更をハンドルして、選択肢オプションの表示切り替えを行う
  handleTypeChange(event: Event) {
    const selectElement = event.target as HTMLSelectElement;
    const selectedType = selectElement.value;
    if (["select", "multiple"].includes(selectedType)) {
      this.optionsFieldTarget.classList.remove("hidden");
    } else {
      this.optionsFieldTarget.classList.add("hidden");
    }
  }

  // プロパティー行の削除をハンドルする
  removePropertyRow(_event: Event) {
    window.confirm("本当にこの属性項目を削除しますか？") && this.element.remove();
  }

  declare readonly optionsFieldTarget: HTMLElement;
}
