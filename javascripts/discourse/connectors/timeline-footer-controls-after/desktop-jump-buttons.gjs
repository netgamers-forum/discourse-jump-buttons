import JumpDownButton from "../../components/jump-down-button";
import JumpUpButton from "../../components/jump-up-button";

<template>
  {{#if settings.timeline_buttons_enabled}}
    <div class="timeline-buttons-desktop">
      <JumpUpButton />
      <JumpDownButton />
    </div>
  {{/if}}
</template>
