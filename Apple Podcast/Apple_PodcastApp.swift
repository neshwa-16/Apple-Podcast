//
//  Apple_PodcastApp.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 07/11/25.
//

import SwiftUI

@main
struct Apple_PodcastApp: App {
    @StateObject private var calendarVM = CalendarViewModel()
    var body: some Scene {
        WindowGroup {
            CustomCalendarView(model: calendarVM)
        }
    }
}
