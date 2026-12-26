# WorkManager는 앱 시작 때 WorkDatabase_Impl의 기본 생성자를 리플렉션으로 부른다.
# Room 2.2.5의 규칙은 클래스만 보존하고, AGP 9의 R8은 생성자를 따로 적지 않으면 지워서 앱이 켜지자마자 죽는다.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
