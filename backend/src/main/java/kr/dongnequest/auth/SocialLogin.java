package kr.dongnequest.auth;

/**
 * Resolves a social provider token into a stable provider user id.
 * The MVP ships a stub later. This unit only reserves the hook.
 */
public interface SocialLogin {

    SocialIdentity resolve(String provider, String token);

    record SocialIdentity(String provider, String providerUserId) {
    }
}
