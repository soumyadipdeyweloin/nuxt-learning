<script setup lang="ts">
const emits = defineEmits(['signUp'])

const formData = ref({
  firstName: "",
  lastName: "",
  email: "",
  password: ""
});

const handleFormSubmit = () => {
  if ([formData.value.firstName, formData.value.lastName, formData.value.email, formData.value.password].some((i) => i === "")) {
    window.alert("all fields are reqired!");
    return;
  }
  emits('signUp', formData.value);
  try {
    window.alert("signup is done!");

  } catch (error) {
    window.alert(error);
  }
}
</script>

<template>
  <div class="flex bg-black w-screen h-screen justify-center items-center">
    <form @submit.prevent="handleFormSubmit"
      class="w-[500px] mx-auto flex flex-col gap-6 p-6 bg-stone-950 rounded-xl border-t-2 border-t-stone-800 text-center shadow-lg">
      <div class="flex flex-col gap-2">
        <UiLogo />
        <h2 class="text-2xl font-bold text-center text-gray-200">Welcome</h2>
        <p class="text-gray-600">Already have an account? <NuxtLink to="/login" class="text-gray-200"> Login </NuxtLink>
        </p>

      </div>
      <div class="flex flex-col gap-4">
        <div class="flex gap-2 items-center w-full">
          <UiInput v-model="formData.firstName" type="text" placeholder="Firstname" class="flex-1 shadow-[inset_2px_8px_8px_rgba(0,0,0,0.25)]"/>
          <UiInput type="text" v-model="formData.lastName" placeholder="Lastname" class="flex-1 shadow-[inset_2px_8px_8px_rgba(0,0,0,0.25)]" />
        </div>
        <UiInput type="email" v-model="formData.email" placeholder="Email" />
        <UiInput type="password" v-model="formData.password" placeholder="Password" />
      </div>
      <div class="w-full">
        <UiButton title="Signup" />
      </div>
      <div class="flex gap-2 items-center w-full">

        <UiSocialIcon url="https://upload.wikimedia.org/wikipedia/commons/2/2f/Google_2015_logo.svg" alt="google" />
        <UiSocialIcon url="https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg" alt="apple" />
        <UiSocialIcon url="https://logoeps.com/wp-content/uploads/2025/02/Twitter-X-logo.png" alt="x" />

      </div>
    </form>
  </div>
</template>