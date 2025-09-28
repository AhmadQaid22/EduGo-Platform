// DaoBridge.kt
package com.edugo.app.data.database

import android.content.Context
import androidx.room.Room
import com.edugo.app.data.AppDatabase // افترض أن لديك كلاس AppDatabase

class DaoBridge(context: Context) {
    private val db = Room.databaseBuilder(
        context.applicationContext,
        AppDatabase::class.java, "syrian-curriculum-db"
    ).build()

    // دالة لاستدعاء getAllSubjects
    suspend fun getAllSyrianSubjects(): List<SyrianSubject> {
        return db.syrianSubjectDao().getAllSubjects() // قم باستدعاء الدالة من الـ DAO
            .asFlow().collect { list -> return list }
    }
}