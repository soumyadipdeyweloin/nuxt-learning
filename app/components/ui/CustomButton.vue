<!-- <template>
  <button class="rounded-2xl px-8 py-4 text-2xl cursor-pointer">
    {{ props.title }}
  </button>
</template> -->

<template>
  <UModal :ui="{content: 'bg-stone-950 rounded-xl border-t-2 border-t-stone-600'}">
    <UButton :label="props.title" class="rounded-2xl px-8 py-4 text-2xl cursor-pointer" />

    <template #content>
      <form v-if="screen === 'Login'" @submit.prevent="handleLogin"
        class="w-full mx-auto flex flex-col gap-6 p-6 bg-transparent text-center">
        <div class="flex flex-col gap-2">
          <UiLogo />
          <h2 class="text-2xl font-bold text-center text-gray-200">Welcome Back</h2>
          <p class="text-gray-600">Don't have an account yet? <span @click="screen = 'Signup'" class="text-gray-200 cursor-pointer"> Sign
              up </span>
          </p>

        </div>
        <div class="flex flex-col gap-4">
          <UiInput type="email" placeholder="Email" v-model="loginForm.email"
            class="shadow-[inset_2px_8px_8px_rgba(0,0,0,0.25)]" />
          <UiInput type="password" placeholder="Password" v-model="loginForm.password" />
        </div>
        <div class="w-full">
          <UiButton title="Login" />
        </div>
        <div class="flex gap-2 items-center w-full">

          <UiSocialIcon url="https://upload.wikimedia.org/wikipedia/commons/2/2f/Google_2015_logo.svg" alt="google" />
          <UiSocialIcon url="https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg" alt="apple" />
          <UiSocialIcon url="https://logoeps.com/wp-content/uploads/2025/02/Twitter-X-logo.png" alt="x" />

        </div>
      </form>
      <form v-else @submit.prevent="handleSignup"
        class="w-full mx-auto flex flex-col gap-6 p-6 bg-transparent text-center">
        <div class="flex flex-col gap-2">
          <UiLogo />
          <h2 class="text-2xl font-bold text-center text-gray-200">Welcome</h2>
          <p class="text-gray-600">Already have an account? <span @click="screen = 'Login'" class="text-gray-200 cursor-pointer"> Login
            </span>
          </p>

        </div>
        <div class="flex flex-col gap-4">
          <div class="flex gap-2 items-center w-full">
            <UiInput v-model="signupForm.firstName" type="text" placeholder="Firstname"
              class="flex-1 shadow-[inset_2px_8px_8px_rgba(0,0,0,0.25)]" />
            <UiInput type="text" v-model="signupForm.lastName" placeholder="Lastname"
              class="flex-1 shadow-[inset_2px_8px_8px_rgba(0,0,0,0.25)]" />
          </div>
          <UiInput type="email" v-model="signupForm.email" placeholder="Email" />
          <UiInput type="password" v-model="signupForm.password" placeholder="Password" />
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
    </template>
  </UModal>
</template>


<script lang="ts" setup>
const props = defineProps<{ title: string }>();
const isOpen = defineModel<boolean>({ default: false });
const screen = ref<string>(props.title);
type loginFormType = {
  email: string,
  password: string
}
const loginForm = reactive<loginFormType>({
  email: "",
  password: ""
});
type singupFormType = {
  firstName: string,
  lastName: string,
  email: string,
  password: string
}
const signupForm = reactive<singupFormType>({
  firstName: "",
  lastName: "",
  email: "",
  password: ""
});
const handleLogin = (): void => {
  if ([loginForm.email, loginForm.password].some(i => i === "")) {
    window.alert("all fields are required!");
    return;
  }
  window.alert("login done!");
}
const handleSignup = (): void => {
  if ([signupForm.firstName, signupForm.lastName, signupForm.email, signupForm.password].some(i => i === "")) {
    window.alert("all fields are required!");
    return;
  }
  window.alert("signup is done!");
}
</script>