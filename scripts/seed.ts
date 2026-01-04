import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

async function main() {
	console.log("Running seed script...");

	// デプロイ環境でも実行されるべき初期データをここに追加
	// 例: 管理者ユーザー、初期設定など

	console.log("Seed completed.");
}

main()
	.catch((e) => {
		console.error(e);
		process.exit(1);
	})
	.finally(async () => {
		await prisma.$disconnect();
	});
