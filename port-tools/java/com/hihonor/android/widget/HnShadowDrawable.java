package com.hihonor.android.widget;
/** Honor elevation-shadow drawable; drawn as nothing on AOSP (popups/toolbars keep their own background and elevation). */
public class HnShadowDrawable extends android.graphics.drawable.ColorDrawable {
  public HnShadowDrawable() { super(0); }
  @Override public void inflate(android.content.res.Resources r, org.xmlpull.v1.XmlPullParser p, android.util.AttributeSet a,
      android.content.res.Resources.Theme t) { }
}
