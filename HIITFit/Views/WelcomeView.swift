

import SwiftUI

struct WelcomeView: View {
  @State private var showHistory = false
  @State private var showReports = false
  @Binding var selectedTab: Int

  var body: some View {
    VStack {
      HeaderView(
        selectedTab: $selectedTab,
        titleText: "Welcome")
      .containerRelativeFrame(.vertical) { length, _ in
        length * 0.2
      }
      ContainerView {
        ViewThatFits {
          VStack {
            WelcomeView.images
            WelcomeView.welcomeText
            getStartedButton
            Spacer()
            buttonHStack
          }
          VStack {
            WelcomeView.welcomeText
            getStartedButton
            Spacer()
            buttonHStack
          }
        }
      }
      .containerRelativeFrame(.vertical) { length, _ in
        length * 0.8
      }
    }
    .sheet(isPresented: $showHistory) {
      HistoryView(showHistory: $showHistory)
    }
    .sheet(isPresented: $showReports) {
      BarChartWeekView()
    }
  }

  var getStartedButton: some View {
    RaisedButton(buttonText: "Get Started") {
      withAnimation {
        selectedTab = 0
      }
    }
    .padding()
  }

  var buttonHStack: some View {
    HStack(spacing: 40) {
      historyButton
      reportsButton
    }
    .padding(15)
  }

  var historyButton: some View {
    Button(
      action: {
        showHistory = true
      }, label: {
        Text("History")
          .fontWeight(.bold)
          .padding([.leading, .trailing], 5)
      })
      .buttonStyle(EmbossedButtonStyle())
  }

  var reportsButton: some View {
    Button(
      action: {
        showReports = true
      }, label: {
        Text("Reports")
          .fontWeight(.bold)
      })
      .buttonStyle(EmbossedButtonStyle())
  }
}

#Preview {
  WelcomeView(selectedTab: .constant(9))
    .environmentObject(HistoryStore(preview: true))
}
