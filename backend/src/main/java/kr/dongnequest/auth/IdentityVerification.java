package kr.dongnequest.auth;

/**
 * PASS identity verification. Not implemented in the MVP.
 */
public interface IdentityVerification {

    boolean verify(String token);
}
