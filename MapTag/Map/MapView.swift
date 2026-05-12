import SwiftUI
import MapKit

struct MapView: View {
    @Binding var cameraPosition: MapCameraPosition
    @Binding var selectedResult: MKMapItem?
    
    let placemarks: [MTPlacemark]
    let externalSearchResults: [MKMapItem]
    let displayName: String
    let showFloatingButton: Bool
    
    let onMapCameraChange: (MapCameraUpdateContext) -> Void
    let onSelectTag: (MTPlacemark) -> Void
    let onShowTagCreation: () -> Void
    let onShowApiView: () -> Void
    let onMapTap: () -> Void

    var body: some View {
        ZStack {
            mapContent
            
            if showFloatingButton {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: onShowTagCreation) {
                            Image(systemName: "plus")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundStyle(.purple)
                                .frame(width: 60, height: 60)
                                .glassEffect()
                        }
                        .padding(.trailing, 20)
                        .padding(.bottom, 10)
                    }
                }
            }
            
            Button(action: onShowApiView) {
                Image(systemName: "sparkles")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(.purple)
                    .frame(width: 44, height: 44)
                    .glassEffect()
            }
            .position(x: 36, y: 36)
        }
        .mapControls {
            MapUserLocationButton()
        }
        .onMapCameraChange(frequency: .continuous, onMapCameraChange)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }
    
    private var mapContent: some View {
        MapReader { _ in
            Map(position: $cameraPosition, selection: $selectedResult) {
                UserAnnotation()
                
                ForEach(externalSearchResults, id: \.self) { result in
                    Marker(item: result)
                }
                
                ForEach(placemarks) { placemark in
                    Annotation("", coordinate: placemark.coordinate) {
                        Button(action: { onSelectTag(placemark) }) {
                            if let friendName = placemark.friendName, let friendProfileImage = placemark.friendProfileImage {
                                VStack(spacing: 2) {
                                    Image(friendProfileImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 40, height: 40)
                                        .clipShape(Circle())
                                        .overlay(Circle().stroke(Color.purple, lineWidth: 3))
                                        .shadow(radius: 3)
                                    
                                    Text(friendName)
                                        .font(.caption2)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 6)
                                        .padding(.vertical, 2)
                                        .background(Color.purple.opacity(0.8))
                                        .cornerRadius(8)
                                }
                            } else {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundStyle(.purple)
                                    .font(.system(size: 30, weight: .bold))
                                    .glassEffect()
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
            .simultaneousGesture(TapGesture().onEnded(onMapTap))
        }
    }
}
