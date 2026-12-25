package com.android.internal.util.custom.faceunlock;

/** OD103 does not ship Motorola's enrollment app or its biometric service. */
public final class FaceUnlockUtils {
    private FaceUnlockUtils() {}
    public static boolean hasMotoFaceUnlock() {
        return false;
    }
}
