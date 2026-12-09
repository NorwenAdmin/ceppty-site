<script setup>
// Slots for the official App Store and Google Play badges: the owner adds
// the badge files once the app is in the stores (US-112).
defineProps({ t: Object })
</script>

<template>
  <div class="badges">
    <div class="badge-slot" role="img" :aria-label="t.storeSoon + ' App Store'">
      <span class="badge-label">{{ t.storeBadge.apple }}</span>
    </div>
    <div class="badge-slot" role="img" :aria-label="t.storeSoon + ' Google Play'">
      <span class="badge-label">{{ t.storeBadge.google }}</span>
    </div>
  </div>
</template>
