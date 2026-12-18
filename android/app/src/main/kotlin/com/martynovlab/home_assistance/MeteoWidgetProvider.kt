package com.martynovlab.home_assistance

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import es.antonborri.home_widget.HomeWidgetPlugin
import es.antonborri.home_widget.HomeWidgetProvider

/** Home screen widget with the latest station readings. */
class MeteoWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        // Re-arms background refresh after app updates and reboots.
        MeteoRefreshWorker.schedule(context)
        val views = MeteoWidgetViews.build(context, widgetData)
        appWidgetIds.forEach { appWidgetManager.updateAppWidget(it, views) }
    }

    override fun onEnabled(context: Context) {
        super.onEnabled(context)
        MeteoRefreshWorker.schedule(context)
        MeteoRefreshWorker.refreshNow(context)
    }

    override fun onDisabled(context: Context) {
        super.onDisabled(context)
        MeteoRefreshWorker.cancel(context)
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == ACTION_REFRESH) MeteoRefreshWorker.refreshNow(context)
    }

    companion object {
        const val ACTION_REFRESH = "com.martynovlab.home_assistance.action.REFRESH_WIDGET"

        /** Redraws every placed widget from the stored readings. */
        fun updateAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(ComponentName(context, MeteoWidgetProvider::class.java))
            if (ids.isEmpty()) return
            val views = MeteoWidgetViews.build(context, HomeWidgetPlugin.getData(context))
            ids.forEach { manager.updateAppWidget(it, views) }
        }
    }
}
