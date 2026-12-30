import com.reandroid.arsc.chunk.*; import com.reandroid.arsc.value.*; import java.util.*; import java.io.*; import java.nio.file.*;
// Merge <hnext.arsc> as package 0x02 into <app.arsc>; remap private android ids (remap file "old new" hex); prefix file paths res/ -> <prefix>
public class HnextMerge { public static void main(String[] a) throws Exception {
  TableBlock app = TableBlock.load(new File(a[0])), hn = TableBlock.load(new File(a[1]));
  Map<Integer,Integer> rm = new HashMap<>();
  Set<Integer> keyDrop = new HashSet<>();
  for (String l : Files.readAllLines(Paths.get(a[2]))) { String[] p=l.trim().split(" "); if(p.length!=3) continue; int k=(int)Long.parseLong(p[0],16);
    rm.put(k,(int)Long.parseLong(p[2],16)); if(p[1].equals("D")) keyDrop.add(k); }
  String prefix=a[4]; int dummy=0; Set<ResTableMapEntry> bags=new HashSet<>(); int nv=0, nn=0, np=0, nf=0;
  List<ValueItem> items=new ArrayList<>(); hn.allValues().forEachRemaining(items::add);
  for (ValueItem v : items) {
    if (v instanceof ResValueMap) { ResValueMap m=(ResValueMap)v; if(keyDrop.contains(m.getNameId())||(rm.containsKey(m.getNameId())&&rm.get(m.getNameId())==0)){ m.setNameId(0x0201f000+(dummy++%0xfff)); bags.add(m.getParentMapEntry()); nn++;} else { Integer r=rm.get(m.getNameId()); if(r!=null){m.setNameId(r);nn++;} } }
    ValueType t=v.getValueType();
    if (t==ValueType.REFERENCE||t==ValueType.ATTRIBUTE) { Integer r=rm.get(v.getData()); if(r!=null){ if(r==0) {v.setValueType(ValueType.REFERENCE); v.setData(0);} else v.setData(r); nv++;} }
    else if (t==ValueType.STRING) { String s=v.getValueAsString(); if(s!=null&&s.startsWith("res/")){ v.setValueAsString(prefix+s.substring(4)); nf++; } }
  }

  for (ValueItem v : items) if (v instanceof ResValueMap) { ResTableMapEntry me=((ResValueMap)v).getParentMapEntry(); Integer r=rm.get(me.getParentId()); if(r!=null){me.setParentId(r);np++;} }
  for (ResTableMapEntry b: bags) b.getValue().sort();
  System.out.printf("bags=%d ",bags.size());
  System.out.printf("remapped values=%d names=%d parents=%d files=%d%n",nv,nn,np,nf);
  app.merge(hn);
  // the app package must declare androidhnext as a library (build-time id 0x02), otherwise AssetManager2's
  // DynamicRefTable(0x7f) has no mapping for 0x02 and every 0x7f -> 0x02 reference fails to resolve.
  PackageBlock appPkg = app.getPackageBlockById(0x7f); LibraryInfo li = new LibraryInfo(); li.setId(0x02); li.setName("androidhnext"); appPkg.addLibraryInfo(li);
  app.refresh(); app.writeBytes(new File(a[3]));
  Iterator<PackageBlock> it=app.getPackages(); while(it.hasNext()){PackageBlock p=it.next(); System.out.printf("pkg 0x%02x %s%n",p.getId(),p.getName());}
} }
