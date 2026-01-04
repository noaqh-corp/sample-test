import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

async function hashPassword(password: string): Promise<string> {
	return await Bun.password.hash(password, {
		algorithm: "argon2id",
		memoryCost: 19456,
		timeCost: 2,
	});
}

async function main() {
	console.log("Adding sample data...");

	// テスト用ユーザーを作成
	const testUser = await prisma.user.upsert({
		where: { email: "test@example.com" },
		update: {},
		create: {
			email: "test@example.com",
			name: "Test User",
			emailVerified: true,
		},
	});

	// パスワードアカウントを作成
	const hashedPassword = await hashPassword("password123");
	await prisma.account.upsert({
		where: {
			providerId_accountId: {
				providerId: "credential",
				accountId: testUser.id,
			},
		},
		update: {},
		create: {
			userId: testUser.id,
			accountId: testUser.id,
			providerId: "credential",
			password: hashedPassword,
		},
	});

	console.log("Sample data added:");
	console.log("  - Test User: test@example.com / password123");
}

main()
	.catch((e) => {
		console.error(e);
		process.exit(1);
	})
	.finally(async () => {
		await prisma.$disconnect();
	});
