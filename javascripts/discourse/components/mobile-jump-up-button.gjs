import Component from "@glimmer/component";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { getOwner } from "@ember/owner";
import dIcon from "discourse/ui-kit/helpers/d-icon";

export default class MobileJumpUpButton extends Component {
  @action
  jumpTop(event) {
    const topicController = getOwner(this).lookup("controller:topic");
    topicController?.send("jumpTop", event);
  }

  <template>
    <button
      class="btn btn-default popup-menu-button no-text btn-icon discourse-mobile-jump-up-button"
      type="button"
      {{on "click" this.jumpTop}}
    >
      {{dIcon "arrow-up"}}
    </button>
  </template>
}
