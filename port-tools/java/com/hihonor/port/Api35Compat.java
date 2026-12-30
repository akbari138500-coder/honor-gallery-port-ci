package com.hihonor.port;
import android.os.Build;
import java.util.HashMap;
/** API 35 Java/Android methods for API 31-34; call sites rewritten by api35fix.py. */
public final class Api35Compat {
    private static final boolean V = Build.VERSION.SDK_INT >= 35;
    public static <K, V2> HashMap<K, V2> newHashMap(int n) { return new HashMap<>((int) Math.ceil(n / 0.75)); }
    public static int clamp(long v, int lo, int hi) { if (lo > hi) throw new IllegalArgumentException(lo + " > " + hi); return (int) Math.min(hi, Math.max(v, lo)); }
    public static float clamp(float v, float lo, float hi) { if (lo > hi) throw new IllegalArgumentException(lo + " > " + hi); return Math.min(hi, Math.max(v, lo)); }
    public static int ceilDiv(int x, int y) { int q = x / y; if ((x ^ y) >= 0 && q * y != x) q++; return q; }
    public static boolean isEmpty(CharSequence cs) { return cs.length() == 0; }
    public static void getFontMetricsForLocale(android.graphics.Paint p, android.graphics.Paint.FontMetrics fm) {
        if (V) p.getFontMetricsForLocale(fm); else p.getFontMetrics(fm);
    }
    public static android.graphics.Gainmap newGainmap(android.graphics.Gainmap g, android.graphics.Bitmap b) {
        if (V) return new android.graphics.Gainmap(g, b);
        android.graphics.Gainmap n = new android.graphics.Gainmap(b);
        float[] f = g.getRatioMin(); n.setRatioMin(f[0], f[1], f[2]);
        f = g.getRatioMax(); n.setRatioMax(f[0], f[1], f[2]);
        f = g.getGamma(); n.setGamma(f[0], f[1], f[2]);
        f = g.getEpsilonSdr(); n.setEpsilonSdr(f[0], f[1], f[2]);
        f = g.getEpsilonHdr(); n.setEpsilonHdr(f[0], f[1], f[2]);
        n.setDisplayRatioForFullHdr(g.getDisplayRatioForFullHdr());
        n.setMinDisplayRatioForHdrTransition(g.getMinDisplayRatioForHdrTransition());
        return n;
    }
    public static long getLastInsertRowId(android.database.sqlite.SQLiteDatabase db) {
        if (V) return db.getLastInsertRowId();
        try (android.database.Cursor c = db.rawQuery("SELECT last_insert_rowid()", null)) { return c.moveToFirst() ? c.getLong(0) : -1; }
    }
}
