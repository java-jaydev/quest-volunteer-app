package kr.dongnequest.storage;

/**
 * Photo bytes. A local filesystem implementation and an S3-compatible one come later.
 */
public interface ObjectStorage {

    String store(String key, byte[] body);

    byte[] load(String key);
}
