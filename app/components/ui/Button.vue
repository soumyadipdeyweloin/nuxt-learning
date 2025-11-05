<script setup>
const props = defineProps(['title'])
</script>
<template>
    <UButton type="submit" :label="props.title" :ui="{
        base: 'inline-flex items-center justify-center bg-blue-600 hover:bg-blue-700 py-3 px-4 w-full text-white rounded-lg text-sm shadow font-semibold'
    }" />
</template>