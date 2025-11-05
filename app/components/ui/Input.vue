<script setup lang="ts">
const model = defineModel<any>({
    default: '',
})

const props = withDefaults(defineProps<{ type?: string, placeholder: string }>(), {
    type: 'text'
});

</script>

<template>
    <!-- <input v-model="model" :type="props.type" :placeholder="props.placeholder"
        class="w-full p-3 bg-neutral-900 rounded-lg outline-none focus:ring-1 border border-gray-800 placeholder:text-gray-600 text-gray-600"> -->
    <u-input :placeholder="props.placeholder" :type="props.type" v-model="model"
         :ui="{base: 'w-full p-3 bg-neutral-900 rounded-lg outline-none focus:ring-1 border border-gray-800 placeholder:text-gray-600 text-gray-600'}" />
</template>