<template>
  <div
    class="flex-1 h-[40px] bg-stone-900 rounded-lg shadow-xl border-t-2 border-t-stone-800 flex items-center justify-center">
    <img :src="props.url" :alt="props.alt" class="h-6">
  </div>
</template>

<script  setup>
  const props = defineProps(['url', 'alt'])
</script>