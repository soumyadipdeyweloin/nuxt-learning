<script setup>
    const props = defineProps(['title'])
</script>
<template>
    <button type="submit" class="bg-blue-600 hover:bg-blue-700 py-3 px-4 w-full text-center text-white rounded-lg text-sm shadow font-semibold" :class="$attrs.class">
        {{ title }}
    </button>
</template>