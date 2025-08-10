# Custom Sticker Pack

A demo of creating a  Sticker Pack with custom layout for Messages, FaceTime, Camera.

For more details, please refer to my blog: [SwiftUI: Sticker Pack With Custom Layout!]()

![](./demo.gif)



### Little Note
By default, the the `MSMessagesAppPresentationContext` for an iMessage extension is automatically set to `MSMessagesAppPresentationContext.messages`, ie: the app appears in the list of iMessage apps that appears when you press the plus button.

This demo sets the context to `MSMessagesAppPresentationContext.media` instead so that it can appear in the Stickers app throughout iOS, and in effect in FaceTime and the Messages camera.

If this behavior is undesired, delete the `MSSupportedPresentationContexts` key in the `info.plist` of the extension or set the value to `MSMessagesAppPresentationContextMessages` instead.

```
<key>MSSupportedPresentationContexts</key>
<array>
    <string>MSMessagesAppPresentationContextMessages</string>
</array>

```
