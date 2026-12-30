package androidx.legacy.app;
import android.app.Fragment; import android.app.FragmentManager; import android.app.FragmentTransaction;
import android.os.Parcelable; import android.view.View; import android.view.ViewGroup;
import androidx.viewpager.widget.PagerAdapter;
/** androidx.legacy.app.FragmentPagerAdapter (legacy-support-v13), absent from the APK; AOSP implementation. */
@SuppressWarnings("deprecation")
public abstract class FragmentPagerAdapter extends PagerAdapter {
  private final FragmentManager mFragmentManager; private FragmentTransaction mCurTransaction; private Fragment mCurrentPrimaryItem;
  public FragmentPagerAdapter(FragmentManager fm) { mFragmentManager = fm; }
  public abstract Fragment getItem(int position);
  @Override public void startUpdate(ViewGroup container) {
    if (container.getId() == View.NO_ID) throw new IllegalStateException("ViewPager with adapter " + this + " requires a view id"); }
  @Override public Object instantiateItem(ViewGroup container, int position) {
    if (mCurTransaction == null) mCurTransaction = mFragmentManager.beginTransaction();
    long itemId = getItemId(position); String name = makeFragmentName(container.getId(), itemId);
    Fragment f = mFragmentManager.findFragmentByTag(name);
    if (f != null) mCurTransaction.attach(f); else { f = getItem(position); mCurTransaction.add(container.getId(), f, name); }
    if (f != mCurrentPrimaryItem) { f.setMenuVisibility(false); f.setUserVisibleHint(false); }
    return f; }
  @Override public void destroyItem(ViewGroup container, int position, Object object) {
    if (mCurTransaction == null) mCurTransaction = mFragmentManager.beginTransaction();
    mCurTransaction.detach((Fragment) object); }
  @Override public void setPrimaryItem(ViewGroup container, int position, Object object) {
    Fragment f = (Fragment) object;
    if (f != mCurrentPrimaryItem) {
      if (mCurrentPrimaryItem != null) { mCurrentPrimaryItem.setMenuVisibility(false); mCurrentPrimaryItem.setUserVisibleHint(false); }
      if (f != null) { f.setMenuVisibility(true); f.setUserVisibleHint(true); }
      mCurrentPrimaryItem = f; } }
  @Override public void finishUpdate(ViewGroup container) {
    if (mCurTransaction != null) { mCurTransaction.commitNowAllowingStateLoss(); mCurTransaction = null; } }
  @Override public boolean isViewFromObject(View view, Object object) { return ((Fragment) object).getView() == view; }
  @Override public Parcelable saveState() { return null; }
  @Override public void restoreState(Parcelable state, ClassLoader loader) {}
  public long getItemId(int position) { return position; }
  private static String makeFragmentName(int viewId, long id) { return "android:switcher:" + viewId + ":" + id; }
}
