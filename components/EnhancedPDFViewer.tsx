// Enhanced PDF Viewer Component
// Priority 3: Better PDF viewing experience with controls

import { useState } from 'react';
import { ZoomIn, ZoomOut, Maximize2, Minimize2, Download, ExternalLink } from 'lucide-react';

interface EnhancedPDFViewerProps {
  url: string;
  title?: string;
  showControls?: boolean;
}

export default function EnhancedPDFViewer({ url, title = 'Document', showControls = true }: EnhancedPDFViewerProps) {
  const [isFullscreen, setIsFullscreen] = useState(false);
  const [zoom, setZoom] = useState(100);

  const handleZoomIn = () => {
    setZoom(prev => Math.min(prev + 25, 200));
  };

  const handleZoomOut = () => {
    setZoom(prev => Math.max(prev - 25, 50));
  };

  const toggleFullscreen = () => {
    setIsFullscreen(!isFullscreen);
  };

  const handleDownload = () => {
    window.open(url, '_blank');
  };

  const handleOpenNew = () => {
    window.open(url, '_blank', 'noopener,noreferrer');
  };

  return (
    <div className={`enhanced-pdf-viewer ${isFullscreen ? 'fullscreen' : ''}`}>
      {showControls && (
        <div className="pdf-controls">
          <div className="pdf-title">{title}</div>
          <div className="pdf-controls-buttons">
            <button 
              className="control-btn" 
              onClick={handleZoomOut}
              disabled={zoom <= 50}
              title="Zoom Out"
            >
              <ZoomOut size={18} />
            </button>
            <span className="zoom-level">{zoom}%</span>
            <button 
              className="control-btn" 
              onClick={handleZoomIn}
              disabled={zoom >= 200}
              title="Zoom In"
            >
              <ZoomIn size={18} />
            </button>
            <div className="control-divider"></div>
            <button 
              className="control-btn" 
              onClick={toggleFullscreen}
              title={isFullscreen ? 'Exit Fullscreen' : 'Fullscreen'}
            >
              {isFullscreen ? <Minimize2 size={18} /> : <Maximize2 size={18} />}
            </button>
            <button 
              className="control-btn" 
              onClick={handleOpenNew}
              title="Open in New Tab"
            >
              <ExternalLink size={18} />
            </button>
            <button 
              className="control-btn download-btn" 
              onClick={handleDownload}
              title="Download"
            >
              <Download size={18} />
            </button>
          </div>
        </div>
      )}
      
      <div className="pdf-container" style={{ zoom: `${zoom}%` }}>
        <iframe
          src={url}
          title={title}
          className="pdf-iframe"
        />
      </div>

      <style>{`
        .enhanced-pdf-viewer {
          width: 100%;
          height: 100%;
          background: white;
          border-radius: 12px;
          overflow: hidden;
          display: flex;
          flex-direction: column;
          box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .enhanced-pdf-viewer.fullscreen {
          position: fixed;
          top: 0;
          left: 0;
          right: 0;
          bottom: 0;
          z-index: 9999;
          border-radius: 0;
          height: 100vh;
        }

        .pdf-controls {
          display: flex;
          justify-content: space-between;
          align-items: center;
          padding: 12px 16px;
          background: linear-gradient(135deg, #4fb6e1 0%, #4870aa 100%);
          border-bottom: 2px solid rgba(255, 255, 255, 0.2);
        }

        .pdf-title {
          color: white;
          font-family: 'Pixelify Sans', Helvetica;
          font-size: 14px;
          font-weight: 600;
          flex: 1;
        }

        .pdf-controls-buttons {
          display: flex;
          gap: 8px;
          align-items: center;
        }

        .control-btn {
          background: rgba(255, 255, 255, 0.2);
          border: 1px solid rgba(255, 255, 255, 0.3);
          border-radius: 8px;
          padding: 6px 10px;
          color: white;
          cursor: pointer;
          transition: all 0.2s ease;
          display: flex;
          align-items: center;
          justify-content: center;
          font-family: 'Work Sans', Helvetica;
          font-size: 12px;
        }

        .control-btn:hover:not(:disabled) {
          background: rgba(255, 255, 255, 0.3);
          transform: translateY(-2px);
        }

        .control-btn:disabled {
          opacity: 0.5;
          cursor: not-allowed;
        }

        .control-btn.download-btn {
          background: rgba(0, 204, 136, 0.8);
          border-color: rgba(0, 204, 136, 1);
        }

        .control-btn.download-btn:hover {
          background: rgba(0, 204, 136, 1);
        }

        .zoom-level {
          color: white;
          font-family: 'Pixelify Sans', Helvetica;
          font-size: 12px;
          font-weight: 600;
          min-width: 45px;
          text-align: center;
        }

        .control-divider {
          width: 1px;
          height: 24px;
          background: rgba(255, 255, 255, 0.3);
          margin: 0 4px;
        }

        .pdf-container {
          flex: 1;
          overflow: auto;
          background: #f5f5f5;
          display: flex;
          align-items: center;
          justify-content: center;
          transition: zoom 0.3s ease;
        }

        .pdf-iframe {
          width: 100%;
          height: 100%;
          border: none;
        }

        /* Scrollbar styling */
        .pdf-container::-webkit-scrollbar {
          width: 12px;
          height: 12px;
        }

        .pdf-container::-webkit-scrollbar-track {
          background: #e0e0e0;
        }

        .pdf-container::-webkit-scrollbar-thumb {
          background: #4fb6e1;
          border-radius: 6px;
        }

        .pdf-container::-webkit-scrollbar-thumb:hover {
          background: #439bbf;
        }

        /* Responsive */
        @media (max-width: 768px) {
          .pdf-controls {
            flex-direction: column;
            gap: 12px;
            padding: 12px;
          }

          .pdf-title {
            width: 100%;
            text-align: center;
          }

          .pdf-controls-buttons {
            width: 100%;
            justify-content: center;
            flex-wrap: wrap;
          }
        }
      `}</style>
    </div>
  );
}
