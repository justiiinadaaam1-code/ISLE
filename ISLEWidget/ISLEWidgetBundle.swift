//
//  ISLEWidgetBundle.swift
//  ISLEWidget
//
//  Created by justin adam on 21/11/26.
//

import WidgetKit
import SwiftUI

@main
struct ISLEWidgetBundle: WidgetBundle {
    var body: some Widget {
        ISLEWidget()
        ISLEWidgetControl()
        ISLEWidgetLiveActivity()
    }
}
