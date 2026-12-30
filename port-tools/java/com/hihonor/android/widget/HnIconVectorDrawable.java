package com.hihonor.android.widget;
import android.content.res.ColorStateList; import android.content.res.Resources; import android.content.res.XmlResourceParser;
import android.graphics.drawable.VectorDrawable; import android.util.AttributeSet; import android.util.TypedValue; import android.util.Xml;
import org.xmlpull.v1.XmlPullParser; import org.xmlpull.v1.XmlPullParserException; import java.io.IOException;
/** Honor icon drawable: either a plain vector (group/path children) or a reference to another icon via androidhnext:iconSrc,
 *  tinted with androidhnext:tint. Rebuilt on AOSP VectorDrawable. */
public class HnIconVectorDrawable extends VectorDrawable {
  public HnIconVectorDrawable() { super(); }
  @Override public void inflate(Resources r, XmlPullParser parser, AttributeSet attrs, Resources.Theme theme)
      throws XmlPullParserException, IOException {
    int src = 0; String tint = null; int tintRes = 0; boolean mirrored = false;
    for (int i = 0; i < attrs.getAttributeCount(); i++) {
      String n = attrs.getAttributeName(i);
      if ("iconSrc".equals(n)) src = attrs.getAttributeResourceValue(i, 0);
      else if ("tint".equals(n) && attrs.getAttributeNameResource(i) >>> 24 != 1) { tint = attrs.getAttributeValue(i); tintRes = attrs.getAttributeResourceValue(i, 0); }
      else if ("autoMirrored".equals(n)) mirrored = attrs.getAttributeBooleanValue(i, false);
    }
    if (src == 0) { super.inflate(r, parser, attrs, theme); return; }
    XmlResourceParser xp = r.getXml(src);
    try {
      int t; while ((t = xp.next()) != XmlPullParser.START_TAG && t != XmlPullParser.END_DOCUMENT) {}
      super.inflate(r, xp, Xml.asAttributeSet(xp), theme);
    } finally { xp.close(); }
    try {
      ColorStateList csl = null;
      if (tint != null && tint.startsWith("?") && theme != null) {
        TypedValue tv = new TypedValue();
        if (theme.resolveAttribute(Integer.parseInt(tint.substring(1)), tv, true))
          csl = tv.type >= TypedValue.TYPE_FIRST_COLOR_INT && tv.type <= TypedValue.TYPE_LAST_COLOR_INT ? ColorStateList.valueOf(tv.data)
              : r.getColorStateList(tv.resourceId, theme);
      } else if (tintRes != 0) csl = r.getColorStateList(tintRes, theme);
      else if (tint != null && tint.startsWith("#")) csl = ColorStateList.valueOf(android.graphics.Color.parseColor(tint));
      if (csl != null) setTintList(csl);
    } catch (RuntimeException ignored) { }
    if (mirrored) setAutoMirrored(true);
  }
}
