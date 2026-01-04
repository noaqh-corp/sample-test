<script lang="ts">
	import { authClient } from "$lib/auth-client";

	let name = $state("");
	let email = $state("");
	let password = $state("");
	let confirmPassword = $state("");
	let error = $state("");
	let isLoading = $state(false);

	async function handleSubmit(e: Event) {
		e.preventDefault();
		error = "";

		if (password !== confirmPassword) {
			error = "パスワードが一致しません";
			return;
		}

		if (password.length < 8) {
			error = "パスワードは8文字以上で入力してください";
			return;
		}

		isLoading = true;

		try {
			const result = await authClient.signUp.email({
				email,
				password,
				name,
			});

			if (result.error) {
				error = result.error.message || "サインアップに失敗しました";
			} else {
				window.location.href = "/";
			}
		} catch (err) {
			error = "サインアップに失敗しました";
		} finally {
			isLoading = false;
		}
	}
</script>

<div class="min-h-screen bg-gray-100 flex flex-col items-center justify-center p-4">
	<div class="bg-white rounded-lg shadow-md p-8 max-w-md w-full">
		<h1 class="text-2xl font-bold text-center mb-6">サインアップ</h1>

		{#if error}
			<div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
				{error}
			</div>
		{/if}

		<form onsubmit={handleSubmit} class="space-y-4">
			<div>
				<label for="name" class="block text-sm font-medium text-gray-700 mb-1"> 名前 </label>
				<input
					type="text"
					id="name"
					bind:value={name}
					class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500"
					placeholder="山田 太郎"
				/>
			</div>

			<div>
				<label for="email" class="block text-sm font-medium text-gray-700 mb-1">
					メールアドレス
				</label>
				<input
					type="email"
					id="email"
					bind:value={email}
					required
					class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500"
					placeholder="example@email.com"
				/>
			</div>

			<div>
				<label for="password" class="block text-sm font-medium text-gray-700 mb-1">
					パスワード（8文字以上）
				</label>
				<input
					type="password"
					id="password"
					bind:value={password}
					required
					minlength="8"
					class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500"
					placeholder="********"
				/>
			</div>

			<div>
				<label for="confirmPassword" class="block text-sm font-medium text-gray-700 mb-1">
					パスワード（確認）
				</label>
				<input
					type="password"
					id="confirmPassword"
					bind:value={confirmPassword}
					required
					minlength="8"
					class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500"
					placeholder="********"
				/>
			</div>

			<button
				type="submit"
				disabled={isLoading}
				class="w-full bg-green-500 hover:bg-green-600 disabled:bg-green-300 text-white font-bold py-2 px-4 rounded transition-colors"
			>
				{isLoading ? "登録中..." : "サインアップ"}
			</button>
		</form>

		<p class="text-center mt-4 text-gray-600">
			すでにアカウントをお持ちの方は
			<a href="/login" class="text-blue-500 hover:underline">ログイン</a>
		</p>

		<p class="text-center mt-2">
			<a href="/" class="text-gray-500 hover:underline">← トップに戻る</a>
		</p>
	</div>
</div>
