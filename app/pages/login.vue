<script setup lang="ts">
const formData = ref({
    email: "",
    password: ""
});

const handleFormSubmit = async () => {
    if ([formData.value.email, formData.value.password].some(i => i === "")) {
        window.alert("all fields are required!");
        return;
    }
    try {
        window.alert("Login is done!");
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
                <h2 class="text-2xl font-bold text-center text-gray-200">Welcome Back</h2>
                <p class="text-gray-600">Don't have an account yet? <NuxtLink to="/signup" class="text-gray-200"> Sign
                        up </NuxtLink>
                </p>

            </div>
            <div class="flex flex-col gap-4">
                <UiInput type="email" placeholder="Email" v-model="formData.email" class="shadow-[inset_2px_8px_8px_rgba(0,0,0,0.25)]" />
                <UiInput type="password" placeholder="Password" v-model="formData.password" />
            </div>
            <div class="w-full">
                <UiButton title="Login" />
            </div>
            <div class="flex gap-2 items-center w-full">

                <UiSocialIcon url="https://upload.wikimedia.org/wikipedia/commons/2/2f/Google_2015_logo.svg"
                    alt="google" />
                <UiSocialIcon url="https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg"
                    alt="apple" />
                <UiSocialIcon url="https://logoeps.com/wp-content/uploads/2025/02/Twitter-X-logo.png" alt="x" />

            </div>
        </form>
    </div>
</template>