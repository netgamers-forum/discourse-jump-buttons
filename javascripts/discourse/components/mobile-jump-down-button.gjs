import Component from "@glimmer/component";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { getOwner } from "@ember/owner";
import dIcon from "discourse/ui-kit/helpers/d-icon";

export default class MobileJumpDownButton extends Component {
  @action
  jumpEnd(event) {
    const topicController = getOwner(this).lookup("controller:topic");
    topicController?.send("jumpEnd", event);
  }

  <template>
    <button
      class="btn btn-default popup-menu-button no-text btn-icon discourse-mobile-jump-down-button"
      type="button"
      {{on "click" this.jumpEnd}}
    >
      {{dIcon "arrow-down"}}
    </button>
  </template>
}
