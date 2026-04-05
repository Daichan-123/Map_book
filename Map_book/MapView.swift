//
//  MapView.swift
//  Map_book
//
//  Created by 清水大喜 on 2026/04/05.
//

import SwiftUI
import MapKit

struct MapView: View {
    let searchKey: String
    @State var targetCoordinate = CLLocationCoordinate2D()
    
    @State var cameraPosition: MapCameraPosition = .automatic
    
    var body: some View {
        //マップを表示
        Map(position:$cameraPosition){
            Marker(searchKey,coordinate: targetCoordinate)
        }
        .onChange(of: searchKey, initial: true) { oldvalue, newvalue in
            print("検索キーワード:\(newvalue)")
            
            let request = MKLocalSearch.Request()
            request.naturalLanguageQuery = newvalue
            let search = MKLocalSearch(request: request)
            search.start { responce, error in
                if let mapItems = responce?.mapItems,
                   let mapItem = mapItems.first {
                    //位置情報から緯度経度を取得
                    targetCoordinate = mapItem.location.coordinate
                    
                    //緯度経度をデバックエリアに
                    print("緯度経度:\(targetCoordinate)")
                    cameraPosition = .region(MKCoordinateRegion(
                        center: targetCoordinate,
                        latitudinalMeters: 500.0,
                        longitudinalMeters: 500.0,
                    ))
                    
                }
            }
        }
    }
}

#Preview {
    MapView(searchKey: "馬橋小学校")
}
