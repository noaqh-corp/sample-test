declare global {
	namespace App {
		interface Locals {
			auth: () => Promise<{
				user: {
					id: string;
					email: string;
					name: string;
					image?: string | null;
					createdAt: Date;
					updatedAt: Date;
					emailVerified: boolean;
				};
				session: {
					id: string;
					token: string;
					userId: string;
					expiresAt: Date;
					createdAt: Date;
					updatedAt: Date;
					ipAddress?: string | null;
					userAgent?: string | null;
				};
			} | null>;
		}
	}
}

export {};
