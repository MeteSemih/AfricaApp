//
//  VideoListItem.swift
//  Africa
//
//  Created by Mete Semih Özlek on 8.11.2025.
//

import SwiftUI

struct VideListItemView: View {
    // MARK: - PROPERTIES
    
    let video : Video
    
    // MARK: - BODY
    var body: some View {
        HStack(spacing:10) {
            ZStack {
                Image(video.thumbnail)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                
                Image(systemName: "play.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 32)
                    .shadow(radius: 4)
            }// :ZStack
            
            VStack(alignment: .leading, spacing: 10) {
                Text(video.name)
                    .font(.title2)
                    .fontWeight(.heavy)
                    .foregroundStyle(.accent)
                
                Text(video.headline)
                    .font(.footnote)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
            }// : VStack
        }// : HStack
    }
}

#Preview (traits: .sizeThatFitsLayout){
    
    let videos : [Video] = Bundle.main.decode("videos.json")
    
    VideListItemView(video: videos[1])
        .padding()
}
