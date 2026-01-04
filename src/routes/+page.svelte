<script lang="ts">
	import { authClient } from "$lib/auth-client";

	let { data } = $props();
	let user = $derived(data.user);

	async function handleLogout() {
		await authClient.signOut();
		window.location.href = "/";
	}
</script>

<div class="min-h-screen bg-gray-100 flex flex-col items-center justify-center p-4">
	<div class="bg-white rounded-lg shadow-md p-8 max-w-md w-full">
		<h1 class="text-2xl font-bold text-center mb-6">Sample Test App</h1>

		{#if user}
			<div class="text-center">
				<p class="text-gray-600 mb-4">
					ログイン中: <span class="font-semibold">{user.email}</span>
				</p>
				{#if user.name}
					<p class="text-gray-600 mb-4">名前: {user.name}</p>
				{/if}
				<button
					onclick={handleLogout}
					class="w-full bg-red-500 hover:bg-red-600 text-white font-bold py-2 px-4 rounded transition-colors"
				>
					ログアウト
				</button>
			</div>
		{:else}
			<div class="space-y-4">
				<a
					href="/login"
					class="block w-full bg-blue-500 hover:bg-blue-600 text-white font-bold py-2 px-4 rounded text-center transition-colors"
				>
					ログイン
				</a>
				<a
					href="/signup"
					class="block w-full bg-green-500 hover:bg-green-600 text-white font-bold py-2 px-4 rounded text-center transition-colors"
				>
					サインアップ
				</a>
			</div>
		{/if}
	</div>
</div>
