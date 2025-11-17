//
//  CustomCalendarView.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 11/11/25.
//


import SwiftUI

// MARK: - Public API: CustomCalendarView

struct CustomCalendarView: View {
    @ObservedObject var model: CalendarViewModel

    var body: some View {
        VStack(spacing: 12) {
            header
            weekdayHeader
            monthGrid
        }
        .padding()
        .background(.regularMaterial)
        .cornerRadius(12)
        .shadow(radius: 6, y: 3)
    }

    private var header: some View {
        HStack {
            Button {
                model.moveMonth(by: -1)
            } label: {
                Image(systemName: "chevron.left")
                    .padding(8)
            }

            Spacer()

            VStack {
                Text(model.displayMonthYear)
                    .font(.headline)
                if let range = model.currentMonthDateRange {
                    Text(range)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            Button {
                model.moveMonth(by: 1)
            } label: {
                Image(systemName: "chevron.right")
                    .padding(8)
            }
        }
    }

    private var weekdayHeader: some View {
        let symbols = model.weekdaySymbols
        return HStack(spacing: 0) {
            ForEach(symbols, id: \.self) { day in
                Text(day)
                    .font(.caption)
                    .frame(maxWidth: .infinity)
            }
        }
    }

    private var monthGrid: some View {
        let rows = model.generateMonthGrid()
        return VStack(spacing: 8) {
            ForEach(rows.indices, id: \.self) { rowIdx in
                HStack(spacing: 0) {
                    ForEach(rows[rowIdx], id: \.id) { cell in
                        DayCell(
                            cell: cell,
                            isSelected: model.isSelected(cell.date),
                            hasEvent: model.hasEvent(on: cell.date),
                            action: { date in model.select(date: date) }
                        )
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
    }
}

// MARK: - DayCell

struct DayCell: View {
    let cell: CalendarCell
    let isSelected: Bool
    let hasEvent: Bool
    let action: (Date) -> Void

    var body: some View {
        Button {
            action(cell.date)
        } label: {
            VStack(spacing: 6) {
                Text(cell.isWithinMonth ? "\(cell.day)" : "")
                    .font(.callout)
                    .fontWeight(cell.isToday ? .bold : .regular)
                    .foregroundColor(cell.isWithinMonth ? (cell.isPast ? .secondary : .primary) : .clear)

                if hasEvent {
                    Circle()
                        .frame(width: 6, height: 6)
                        .foregroundColor(.accentColor)
                } else {
                    Spacer().frame(height: 6)
                }
            }
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
            .background(
                Group {
                    if isSelected {
                        Circle()
                            .fill(Color.accentColor.opacity(0.2))
                            .padding(6)
                    } else if cell.isToday {
                        Circle()
                            .strokeBorder(Color.accentColor, lineWidth: 1)
                            .padding(6)
                    } else {
                        Color.clear
                    }
                }
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - CalendarCell

struct CalendarCell: Identifiable {
    let id = UUID()
    let date: Date
    let day: Int
    let isWithinMonth: Bool
    let isToday: Bool
    let isPast: Bool
}

// MARK: - ViewModel

final class CalendarViewModel: ObservableObject {
    @Published private(set) var referenceDate: Date // any date inside the shown month
    @Published var selectedDate: Date?
    let calendar: Calendar
    var events: [String: [String]] // keyed by simple "yyyy-MM-dd" string for demo

    init(referenceDate: Date = Date(), calendar: Calendar = Calendar.current, events: [String: [String]] = [:]) {
        self.referenceDate = referenceDate.startOfMonth(using: calendar)
        self.calendar = calendar
        self.events = events
    }

    // MARK: - Public helpers

    var displayMonthYear: String {
        let fmt = DateFormatter()
        fmt.locale = calendar.locale
        fmt.dateFormat = "LLLL yyyy"
        return fmt.string(from: referenceDate)
    }

    var currentMonthDateRange: String? {
        let start = referenceDate.startOfMonth(using: calendar)
        let end = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: start) ?? Date()
        let df = DateFormatter(); df.dateStyle = .medium
        return "\(df.string(from: start)) — \(df.string(from: end))"
    }

    var weekdaySymbols: [String] {
        var symbols = calendar.shortStandaloneWeekdaySymbols // Sun Mon ...
        // Reorder so that Monday can be first if calendar.firstWeekday != 1
        let firstIndex = calendar.firstWeekday - 1
        if firstIndex > 0 {
            symbols = Array(symbols[firstIndex...] + symbols[..<firstIndex])
        }
        return symbols
    }

    func moveMonth(by months: Int) {
        if let next = calendar.date(byAdding: .month, value: months, to: referenceDate) {
            referenceDate = next.startOfMonth(using: calendar)
        }
    }

    func select(date: Date) {
        guard calendar.isDate(date, equalTo: referenceDate, toGranularity: .month) else {
            // if user taps a day outside the month, jump to that month
            return referenceDate = date.startOfMonth(using: calendar)
        }
        selectedDate = date
    }

    func isSelected(_ date: Date) -> Bool {
        guard let selected = selectedDate else { return false }
        return calendar.isDate(selected, inSameDayAs: date)
    }

    func hasEvent(on date: Date) -> Bool {
        events[date.simpleKey(using: calendar)] != nil
    }

    // Generates a 2D grid (rows x 7 columns) of CalendarCell
    func generateMonthGrid() -> [[CalendarCell]] {
        let firstOfMonth = referenceDate.startOfMonth(using: calendar)
        let daysInMonth = calendar.range(of: .day, in: .month, for: firstOfMonth)!.count

        // weekdayIndex where 1 = sunday..7 = saturday by default. We want column depending on calendar.firstWeekday.
        let firstWeekdayOfMonth = calendar.component(.weekday, from: firstOfMonth) // 1..7
        let leadingEmpty = (firstWeekdayOfMonth - calendar.firstWeekday + 7) % 7

        // create leading days from previous month (empty visuals)
        var cells: [CalendarCell] = []

        // previous month fill (optional: we leave them blank but still show correct date for selection navigation)
        if leadingEmpty > 0 {
            let prevMonthStart = calendar.date(byAdding: .month, value: -1, to: firstOfMonth)!
            let prevDays = calendar.range(of: .day, in: .month, for: prevMonthStart)!.count
            for i in 0..<leadingEmpty {
                let day = prevDays - leadingEmpty + 1 + i
                if let date = calendar.date(bySetting: .day, value: day, of: prevMonthStart) {
                    cells.append(createCell(for: date, isWithinMonth: false))
                }
            }
        }

        // current month
        for day in 1...daysInMonth {
            if let date = calendar.date(bySetting: .day, value: day, of: firstOfMonth) {
                cells.append(createCell(for: date, isWithinMonth: true))
            }
        }

        // trailing blanks to complete weeks
        while cells.count % 7 != 0 {
            let addIndex = cells.count - (leadingEmpty + daysInMonth) + 1
            if let date = calendar.date(byAdding: .day, value: addIndex, to: calendar.date(byAdding: .month, value: 1, to: firstOfMonth)!) {
                cells.append(createCell(for: date, isWithinMonth: false))
            }
        }

        // chunk into rows
        var rows: [[CalendarCell]] = []
        for i in stride(from: 0, to: cells.count, by: 7) {
            let row = Array(cells[i..<min(i+7, cells.count)])
            rows.append(row)
        }
        return rows
    }

    private func createCell(for date: Date, isWithinMonth: Bool) -> CalendarCell {
        let day = calendar.component(.day, from: date)
        let isToday = calendar.isDateInToday(date)
        let isPast = date < Date()
        return CalendarCell(date: date, day: day, isWithinMonth: isWithinMonth, isToday: isToday, isPast: isPast)
    }
}

// MARK: - Date helpers

extension Date {
    func startOfMonth(using calendar: Calendar = Calendar.current) -> Date {
        let comps = calendar.dateComponents([.year, .month], from: self)
        return calendar.date(from: comps)!
    }

    // Simple key like "2025-11-11"
    func simpleKey(using calendar: Calendar = Calendar.current) -> String {
        let df = DateFormatter()
        df.calendar = calendar
        df.dateFormat = "yyyy-MM-dd"
        return df.string(from: self)
    }
}

// MARK: - Preview & Example usage

struct CustomCalendarView_Previews: PreviewProvider {
    static var previews: some View {
        let c = CalendarViewModel()
        // add a few demo events
        var events: [String: [String]] = [:]
        events[Date().simpleKey(using: c.calendar)] = ["Today: meeting"]
        let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
        events[tomorrow.simpleKey(using: c.calendar)] = ["Tomorrow: demo"]
        c.events = events
        c.selectedDate = Date()

        return VStack {
            CustomCalendarView(model: c)
                .padding()
            Spacer()
        }
        .previewLayout(.sizeThatFits)
    }
}
