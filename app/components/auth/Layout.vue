<script setup>
    const login = async () => {

    }

    const signUp = async (formData) => {
        console.log(formData);
    }
</script>

<template>
    <div class="flex bg-black w-screen h-screen justify-center items-center">
        <AuthSignUpForm @sign-up="(val) => signUp(val)" />
    </div>
</template>