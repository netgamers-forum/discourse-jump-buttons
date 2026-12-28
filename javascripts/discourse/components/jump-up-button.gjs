import Component from "@glimmer/component";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { getOwner } from "@ember/owner";
import dIcon from "discourse/ui-kit/helpers/d-icon";

export default class JumpUpButton extends Component {
  @action
  jumpTop(event) {
    const topicController = getOwner(this).lookup("controller:topic");
    topicController?.send("jumpTop", event);
  }

  <template>
    <button
      class="btn btn-default discourse-jump-up-button no-text btn-icon"
      type="button"
      {{on "click" this.jumpTop}}
    >
      {{dIcon "arrow-up"}}
    </button>
  </template>
}
