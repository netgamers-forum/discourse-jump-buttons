import MobileJumpDownButton from "../../components/mobile-jump-down-button";
import MobileJumpUpButton from "../../components/mobile-jump-up-button";

<template>
  {{#if settings.mobile_buttons_enabled}}
    <div class="mobile-jump-buttons">
      <MobileJumpUpButton />
      <MobileJumpDownButton />
    </div>
  {{/if}}
</template>
