<template>
    <div class="flex flex-col bg-white h-screen w-screen">
        <nav class="flex gap-2 justify-between items-center px-10 py-2">
            <ui-findpay-logo/>
            <ul class="flex items-center justify-between gap-10">
                <li class="text-slate-500 text-2xl font-semibold cursor-pointer">Customers</li>
                <li class="text-slate-500 text-2xl font-semibold cursor-pointer">Products</li>
                <li class="text-slate-500 text-2xl font-semibold cursor-pointer">Pricing</li>
                <li class="text-slate-500 text-2xl font-semibold cursor-pointer">Learn</li>
            </ul>
            <div class="flex items-center gap-4">
                <ui-custom-button title="Login" class="bg-transparent border-2 border-gray-300 text-slate-800 hover:bg-gray-100"/>
                <ui-custom-button title="Signup" class="bg-cyan-600 hover:bg-cyan-700 text-white"/>
            </div>
        </nav>
    </div>
</template>