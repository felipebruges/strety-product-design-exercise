import Sortable from "@stimulus-components/sortable"
import { patch } from "@rails/request.js"

export default class extends Sortable {
  async onUpdate() {
    const items = Array.from(this.element.children)

    const promises = items.map((item, index) => {
      if (!item.dataset.sortableUpdateUrl) return Promise.resolve()

      const param = this.resourceNameValue
        ? `${this.resourceNameValue}[${this.paramNameValue}]`
        : this.paramNameValue

      const data = new FormData()
      data.append(param, index)

      return patch(item.dataset.sortableUpdateUrl, {
        body: data,
        responseKind: this.responseKindValue
      })
    })

    await Promise.all(promises)
  }
}
