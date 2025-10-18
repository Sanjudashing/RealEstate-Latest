# Video Background Instructions

## Current Solution: Animated Background Images
The website now uses animated background images instead of videos to avoid access issues with external video sources.

## To Add Your Own Video (Optional):

### Method 1: Local Video File
1. Save your property video file as `Content/property-video.mp4`
2. Update `Default.aspx` to include:
```html
<video autoplay muted loop playsinline preload="auto">
    <source src="Content/property-video.mp4" type="video/mp4">
</video>
```

### Method 2: Reliable External Video
Use videos from these reliable sources:
- Google Drive (make public)
- Your own web server
- CDN services like Cloudflare

## Recommended Video Specifications:
- Format: MP4 (H.264 codec)
- Resolution: 1920x1080 or higher
- Duration: 10-30 seconds
- File size: Under 10MB
- Content: Property exteriors, drone shots, house tours

## Current Background Features:
✅ 3 beautiful property images that rotate every 5 seconds
✅ Smooth transitions between images
✅ No external dependencies
✅ Always loads reliably
✅ Professional appearance

The animated background provides a dynamic, professional look without the reliability issues of external video sources.
