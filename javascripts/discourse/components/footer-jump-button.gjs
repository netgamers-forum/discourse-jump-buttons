import Component from "@glimmer/component";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { getOwner } from "@ember/owner";
import dIcon from "discourse/ui-kit/helpers/d-icon";

export default class FooterJumpButton extends Component {
  @action
  jumpTop(event) {
    const topicController = getOwner(this).lookup("controller:topic");
    topicController?.send("jumpTop", event);
  }

  <template>
    <button
      class="btn btn-icon-text btn-default topic-footer-button discourse-jump-button"
      title={{settings.jump_button_title}}
      aria-label={{settings.jump_button_label}}
      type="button"
      {{on "click" this.jumpTop}}
    >
      {{dIcon "arrow-up"}}
      <span class="d-button-label">{{settings.jump_button_label}}</span>
    </button>
  </template>
}
