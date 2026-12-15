# ASP Studio: keep rules for the release build's code shrinker (R8).
#
# 14 Dec 2026, app-001 crash at launch on every phone (Android vitals):
# "Failed to create an instance of androidx.work.impl.WorkDatabase".
# The ads library brings in WorkManager, which starts automatically and
# opens its Room database. Room creates the database class by reflection,
# and R8 had removed its constructor. These rules keep it.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
