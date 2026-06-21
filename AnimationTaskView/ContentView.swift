//
//  ContentView.swift
//  AnimationTaskView
//
//  Created by Praveen V on 21/06/26.
//

import SwiftUI

struct FAQItem: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
}

struct FAQRow: View {
    let item: FAQItem
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Text(item.question)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .rotationEffect(.degrees(isExpanded ? 180 : 0))
                }
                .padding(.vertical, 14)
                .padding(.horizontal, 16)
            }
            .buttonStyle(.plain)

            if isExpanded {
                Text(item.answer)
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .move(edge: .top)),
                        removal: .opacity
                    ))
            }
        }
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

struct FAQListView: View {
    let faqs = [
        FAQItem(question: "How do I reset my password?",
                answer: "Go to Settings → Account → Security, and tap Reset Password. You'll get an email with a link valid for 30 minutes."),
        FAQItem(question: "Can I use this on multiple devices?",
                answer: "Yes. Your account syncs automatically across up to 5 devices. Sign in with the same email on each one."),
        FAQItem(question: "What's your refund policy?",
                answer: "Full refunds are available within 14 days of purchase, no questions asked."),
        FAQItem(question: "How do I cancel my subscription?",
                answer: "Open Settings → Billing, and tap Cancel Subscription. You'll keep access until the end of the current billing period."),
        FAQItem(question: "Is my data backed up?",
                answer: "Yes, automatically every 24 hours. You can also trigger a manual backup any time from Settings → Data.")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                ForEach(faqs) { item in
                    FAQRow(item: item)
                }
            }
            .padding()
        }
        .navigationTitle("FAQ")
        .background(Color(.systemBackground))
    }
}

#Preview {
    FAQListView()
}
