package com.hihonor.android.widget.card;
import android.content.res.Resources; import android.util.AttributeSet; import org.xmlpull.v1.XmlPullParser;
/** Honor card background: shows androidhnext:hnBackground as-is. */
public class HnCardDrawable extends android.graphics.drawable.InsetDrawable {
  public HnCardDrawable() { super(null, 0); }
  @Override public void inflate(Resources r, XmlPullParser p, AttributeSet a, Resources.Theme t) {
    for (int i = 0; i < a.getAttributeCount(); i++)
      if ("hnBackground".equals(a.getAttributeName(i))) {
        int id = a.getAttributeResourceValue(i, 0);
        try { if (id != 0) setDrawable(r.getDrawable(id, t)); } catch (RuntimeException ignored) { }
      }
    if (getDrawable() == null) setDrawable(new android.graphics.drawable.ColorDrawable(0));
  }
}
