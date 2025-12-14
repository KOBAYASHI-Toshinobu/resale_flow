import { Controller } from "@hotwired/stimulus";

// 商品属性定義のフォーム用のコントローラー
export default class ItemAttributeDefinitionsFormController extends Controller {
  static targets = ["template"];

  connect() {
    console.log("ItemAttributeDefinitionsFormController connected");
  }

  disconnect() {
    console.log("ItemAttributeDefinitionsFormController disconnected");
  }

  // 項目を追加ボタンのクリックをハンドルして、テンプレートから新しいプロパティーフィールドを追加する
  handleAddTemplate(event: Event) {
    event.preventDefault();
    if (!this.hasTemplateTarget) {
      console.error("Template target not found");
      return;
    }
    const templateContent = this.templateTarget.content.cloneNode(true);
    this.element
      .querySelector("#properties-container")?.appendChild(templateContent);
  }

  declare readonly templateTarget: HTMLTemplateElement;
  declare readonly hasTemplateTarget: boolean;
}
