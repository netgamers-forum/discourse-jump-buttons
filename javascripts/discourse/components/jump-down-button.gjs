import Component from "@glimmer/component";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { getOwner } from "@ember/owner";
import dIcon from "discourse/ui-kit/helpers/d-icon";

export default class JumpDownButton extends Component {
  @action
  jumpEnd(event) {
    const topicController = getOwner(this).lookup("controller:topic");
    topicController?.send("jumpEnd", event);
  }

  <template>
    <button
      class="btn btn-default discourse-jump-down-button no-text btn-icon"
      type="button"
      {{on "click" this.jumpEnd}}
    >
      {{dIcon "arrow-down"}}
    </button>
  </template>
}
