//  🏔️ MTECH Code Challenge ST02: "Profile Page"
//  Concept: Practice using SwiftUI view modifiers to style a view

//  Instructions:
    //  Below is a very basic structure for a profile view. You can view
    //  Using SwiftUI's built in view modifiers, improve the appearance of the profile page.
    //  No specific requirements for what it should look like are set so that you can flex your creativity, but you may want to try to use:
        //  .background, .font, .foregroundStyle, .padding, .border

//  Notes:
    //  Run the playground to see a preview. If you cannot see the preview, make sure Live View is enabled (Press Option + Command + Enter or, in the menu, click Editor -> Live View). Make sure "PlaygroundPage.current.setLiveView(ContentView())" is at the bottom of your code as well.

//  ⌺ Black Diamond Challenge:
    //  In addition to styling the existing Text objects, create other new objects befitting a social media profile page, such as Image, Button, or other views.

import SwiftUI
import PlaygroundSupport

struct ContentView: View {
    var body: some View {
        VStack {
            Spacer()
            HStack {
                
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 50, height: 50)
                    .padding()
                Text("My Profile")
                    .font(Font.title.bold())
                Spacer()
              
                
            }
            .frame(width: 370, height: 100)
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
            Text("Hi! My name is Ethan")
                .frame(width: 370, height: 50)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                .font(Font.title)
                
                
            Spacer()
            VStack {
                Text("Interests:")
                    .font(.title)
               
            }
            .frame(width: 370, height: 70)
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
            .font(Font.title)
            
            Spacer()
            
            Text("I really dislike...")
                .frame(width: 370, height: 70)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                .font(Font.title)
            
            Spacer()
        }
        .frame(width: 400, height: 700)
        .background(Color.blue)
    }
}

PlaygroundPage.current.setLiveView(ContentView())

