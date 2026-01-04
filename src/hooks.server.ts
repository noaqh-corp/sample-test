import { dev } from "$app/environment";
import { redirect, type Handle } from "@sveltejs/kit";
import { sequence } from "@sveltejs/kit/hooks";
import { auth } from "$lib/server/auth";
import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();
const DEBUG_LOGIN_COOKIE = "debug_login_email";

async function findUserByEmail(email: string) {
	return prisma.user.findFirst({ where: { email } });
}

const betterAuthHandle: Handle = async ({ event, resolve }) => {
	const session = await auth.api.getSession({
		headers: event.request.headers,
	});

	event.locals.auth = async () => session;

	return resolve(event);
};

const handleDebugLogin: Handle = async ({ event, resolve }) => {
	if (!dev) {
		return resolve(event);
	}

	const url = new URL(event.request.url);

	if (url.pathname === "/debug/logout") {
		event.cookies.delete(DEBUG_LOGIN_COOKIE, { path: "/" });
		throw redirect(302, "/");
	}

	if (url.pathname === "/debug/login" && url.searchParams.has("email")) {
		const email = url.searchParams.get("email")!;
		const user = await findUserByEmail(email);

		if (user) {
			event.cookies.set(DEBUG_LOGIN_COOKIE, email, {
				path: "/",
				httpOnly: true,
				secure: false,
				sameSite: "lax",
				maxAge: 60 * 60 * 24 * 7,
			});
			const redirectTo = url.searchParams.get("redirectTo") ?? "/";
			throw redirect(302, redirectTo);
		}
		throw redirect(302, "/?debug_error=user_not_found");
	}

	const debugEmail = event.cookies.get(DEBUG_LOGIN_COOKIE);
	if (debugEmail) {
		const user = await findUserByEmail(debugEmail);

		if (user) {
			event.locals.auth = async () => ({
				user: {
					id: user.id,
					email: user.email,
					name: user.name ?? "",
					image: user.image,
					createdAt: user.createdAt,
					updatedAt: user.updatedAt,
					emailVerified: user.emailVerified,
				},
				session: {
					id: `debug-session-${user.id}`,
					token: `debug-token-${user.id}`,
					userId: user.id,
					expiresAt: new Date(Date.now() + 7 * 24 * 60 * 60 * 1000),
					createdAt: new Date(),
					updatedAt: new Date(),
					ipAddress: null,
					userAgent: null,
				},
			});
		} else {
			event.cookies.delete(DEBUG_LOGIN_COOKIE, { path: "/" });
		}
	}

	return resolve(event);
};

export const handle = sequence(betterAuthHandle, handleDebugLogin);
